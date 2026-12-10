import { expect, test, type Page } from "@playwright/test";
import { keycloakActionLink, mailTo, paintedValue, signIn } from "./support.ts";
import { people } from "./stack.ts";

// The SPMP's acceptance criteria (6.4), end to end through the real web, API, database,
// Keycloak and Mailpit. Each test goes on from the state the one before left, as the people of
// a city would: an admin defines a phenomenon, a citizen follows it and reports, the index is
// recomputed and painted, the citizen is told by mail, an analyst loads past reports and the
// history is rebuilt. Names carry the run's id, so a run against a kept stack does not clash.

test.describe.configure({ mode: "serial" });

const run = Date.now().toString(36);
const phenomenonName = `Street flooding ${run}`;
const citizen = { username: `cira-${run}`, email: `cira-${run}@system-tests.phenomena-atlas.local`, password: "a-citizen-password" };
let phenomenonId: number;

const details = (page: Page) => page.getByRole("region", { name: "Details" });
const saveBar = (page: Page) => page.getByTestId("save-bar");
const message = (page: Page) => page.getByTestId("phenomenon-message");
const colours = (page: Page) => page.getByRole("region", { name: "Map colours" });
const notifications = (page: Page) => page.getByRole("region", { name: "Notifications" });
const complaint = (page: Page) => page.getByRole("region", { name: "Formal complaint" });

/** The page polls the index only every minute: a reload shows a computation that just ended. */
async function paintedAfterReload(page: Page, regionId: number) {
  await page.reload();
  await expect.poll(() => paintedValue(page, regionId)).not.toBeUndefined();
  return paintedValue(page, regionId);
}

async function chooseRegion(page: Page, search: string, name: string) {
  await page.getByTestId("region-select").getByRole("button").click();
  await page.getByRole("combobox", { name: "Search regions by name" }).fill(search);
  await page.getByRole("listbox").getByRole("option", { name: new RegExp(`^${name}`) }).first().click();
}

test("an admin defines a phenomenon, with notifications and a formal complaint, and publishes it", async ({ page }) => {
  await signIn(page, "/admin/phenomena", people.admin);
  await page.getByLabel("Name").fill(phenomenonName);
  await page.getByRole("button", { name: "Create draft" }).click();
  await expect(page).toHaveURL(/\/admin\/phenomena\/\d+$/);
  phenomenonId = Number(page.url().split("/").pop());

  await details(page).getByLabel("Description").fill("Streets under water after a storm.");
  await page.getByTestId("category-picker").getByRole("button").click();
  await page.getByRole("combobox", { name: "Search or create a category" }).fill(`Weather ${run}`);
  await page.getByRole("option", { name: `Create "Weather ${run}"` }).click();

  await page.getByTestId("add-characteristic").click();
  const depth = page.getByTestId("characteristic").nth(0);
  await depth.getByLabel("Label").fill("Depth in cm");
  await depth.getByLabel("Whole numbers only").check();
  await page.getByLabel("Fill the function").selectOption("aggregate:count");

  await colours(page).getByRole("button", { name: "Add a colour scale" }).click();
  await colours(page).getByLabel("Greenest", { exact: true }).fill("0");
  await colours(page).getByLabel("Reddest", { exact: true }).fill("3");

  await notifications(page).getByLabel("Send notifications").check();
  await notifications(page).getByLabel("Worsens by at least").fill("1");
  await notifications(page).getByLabel("Within").fill("2");
  await notifications(page).getByLabel("Window unit").selectOption("hours");

  await complaint(page).getByLabel("Message").fill("A report only feeds the map. To make a complaint, call:");
  await complaint(page).getByRole("button", { name: "Add a contact" }).click();
  const contact = complaint(page).getByTestId("complaint-contact").nth(0);
  await contact.getByLabel("Who to contact").fill("Civil protection");
  await contact.getByLabel("Phone number").fill("33 3675 3060");

  await saveBar(page).getByRole("button", { name: "Save" }).click();
  await expect(message(page)).toHaveText("Saved.");
  await page.getByRole("button", { name: "Publish" }).click();
  await expect(page.getByTestId("phenomenon-status")).toHaveText("Published");

  // Publishing computes the index at once: nobody has reported yet, so every region is 0.
  await page.goto(`/?phenomenon=${phenomenonId}`);
  await expect.poll(() => paintedAfterReload(page, 1), { timeout: 60_000, intervals: [2_000] }).toBe(0);
});

test("a citizen signs up, follows the phenomenon, then reports and is told where to make a formal complaint", async ({ page }) => {
  await page.goto(`/?phenomenon=${phenomenonId}`);
  await page.getByRole("banner").getByRole("link", { name: "Sign up" }).click();
  await page.getByLabel("Username").fill(citizen.username);
  await page.getByLabel("Email").fill(citizen.email);
  await page.getByLabel("First name").fill("Cira");
  await page.getByLabel("Last name").fill("Tester");
  await page.getByRole("button", { name: "Register" }).click();
  await expect(page.getByText("You need to verify your email address to activate your account.")).toBeVisible();
  await page.goto(keycloakActionLink(await mailTo(citizen.email, /^Verify email$/)));
  await page.getByLabel("New Password").fill(citizen.password);
  await page.getByLabel("Confirm password").fill(citizen.password);
  await page.getByRole("button", { name: "Submit" }).click();
  await expect(page.getByRole("banner").getByRole("link", { name: "Cira Tester" })).toBeVisible();
  // A new account starts in the language the person was browsing in (ADR 0025).
  await expect(page.locator("html")).toHaveAttribute("lang", "en");

  await page.goto(`/?phenomenon=${phenomenonId}`);
  const follow = page.getByTestId("follow");
  await follow.getByRole("button", { name: "Get alerts" }).click();
  await expect(page.getByRole("dialog").getByRole("radio", { name: "All regions" })).toBeChecked();
  await page.getByRole("dialog").getByRole("button", { name: "Get alerts" }).click();
  await expect(follow.getByTestId("follow-note")).toHaveText("You get alerts for every region.");

  await page.goto("/reports/new");
  await page.getByTestId("phenomenon-select").selectOption({ label: phenomenonName });
  await chooseRegion(page, "centro", "Centro");
  await page.getByLabel("Day it happened").fill(new Intl.DateTimeFormat("en-CA", { timeZone: "America/Mexico_City" }).format(new Date()));
  await page.getByLabel("Depth in cm").fill("40");
  await page.getByRole("button", { name: "File report" }).click();

  const dialog = page.getByRole("dialog", { name: "Confirm your report" });
  const notice = dialog.getByTestId("formal-complaint");
  await expect(notice.getByRole("heading")).toHaveText("This report is not a formal complaint");
  await expect(notice).toContainText("Civil protection");
  await expect(notice.getByRole("link", { name: /33 3675 3060/ })).toHaveAttribute("href", "tel:3336753060");
  await dialog.getByRole("button", { name: "Confirm and file" }).click();
  await expect(page.getByTestId("report-filed").getByRole("heading", { name: "Report filed" })).toBeVisible();

  await page.goto("/reports/mine");
  await expect(page.getByTestId("my-reports").getByTestId("report")).toHaveCount(1);
});

test("a new computation paints the report on the map and mails the citizen that Centro got worse", async ({ page }) => {
  // An edit to the definition recomputes the index now, instead of at the next refresh, an hour away.
  await signIn(page, `/admin/phenomena/${phenomenonId}`, people.admin);
  await details(page).getByLabel("Description").fill("Streets under water after a storm, reported by residents.");
  await saveBar(page).getByRole("button", { name: "Save" }).click();
  await expect(message(page)).toHaveText("Saved.");

  await page.goto(`/?phenomenon=${phenomenonId}`);
  await expect.poll(() => paintedAfterReload(page, 1), { timeout: 60_000, intervals: [2_000] }).toBe(1);
  expect(await paintedValue(page, 2)).toBe(0);

  const mail = await mailTo(citizen.email, new RegExp(`^${phenomenonName} (got worse in one region|empeoró en una región)$`));
  expect(mail.Text).toContain("Centro");
  expect(mail.Text).toMatch(/\/unsubscribe\?token=/);
});

test("an analyst loads past reports from a CSV file, and the history is rebuilt day by day", async ({ page }) => {
  await signIn(page, "/reports/load", people.analyst);
  await page.getByTestId("phenomenon-select").selectOption({ label: phenomenonName });
  const day = (daysAgo: number) =>
    new Intl.DateTimeFormat("en-CA", { timeZone: "America/Mexico_City" }).format(new Date(Date.now() - daysAgo * 86_400_000));
  const csv = ["regionId,occurredOn,description,depth_in_cm", `2,${day(3)},Water at the knees,50`, `2,${day(2)},,20`, `3,${day(2)},Flooded underpass,90`].join("\r\n");
  await page.getByTestId("load-file").setInputFiles({ name: "past-floods.csv", mimeType: "text/csv", buffer: Buffer.from(csv) });
  await page.getByTestId("load-submit").click();
  await expect(page.getByTestId("load-done")).toContainText(`3 reports were loaded into ${phenomenonName}.`);

  // The rebuild runs as a job: the map's history gains a computation for every step since the
  // first loaded day. While it runs the history is not shown; a reload asks for it again.
  await page.goto(`/?phenomenon=${phenomenonId}`);
  const slider = page.getByRole("slider", { name: "Moment shown" });
  const steps = async () => {
    await page.reload();
    return (await slider.waitFor({ timeout: 5_000 }).then(() => true, () => false)) ? Number(await slider.getAttribute("max")) : 0;
  };
  await expect.poll(steps, { timeout: 90_000, intervals: [2_000] }).toBeGreaterThanOrEqual(3 * 24);
  await expect.poll(() => paintedValue(page, 2)).toBe(2);
  await expect.poll(() => paintedValue(page, 3)).toBe(1);
});

test("a person's language is kept in their account, from one browser to the next", async ({ page, browser }) => {
  await page.goto("/account");
  await page.locator("#username").fill(citizen.username);
  await page.locator("#password").fill(citizen.password);
  await page.locator("#kc-login").click();
  await expect(page.getByRole("link", { name: "System status" })).toBeVisible();
  await page.getByTestId("language-select").selectOption("es");
  await expect(page.getByRole("link", { name: "Estado del sistema" })).toBeVisible();

  // Another browser, with no cookie and preferring English, signs in to Spanish.
  const other = await browser.newContext({ locale: "en-GB" });
  try {
    const elsewhere = await other.newPage();
    await elsewhere.goto("/account");
    await elsewhere.locator("#username").fill(citizen.username);
    await elsewhere.locator("#password").fill(citizen.password);
    await elsewhere.locator("#kc-login").click();
    await expect(elsewhere.locator("html")).toHaveAttribute("lang", "es");
    await expect(elsewhere.getByRole("link", { name: "Estado del sistema" })).toBeVisible();
  } finally {
    await other.close();
  }
});
