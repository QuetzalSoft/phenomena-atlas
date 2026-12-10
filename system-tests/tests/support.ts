import { expect, type Page } from "@playwright/test";
import { mailpitUrl, type Person } from "./stack.ts";

/** The part of the MapLibre map the web exposes as window.__atlasMap (NEXT_PUBLIC_E2E) used here. */
interface AtlasMap {
  loaded(): boolean;
  isMoving(): boolean;
  queryRenderedFeatures(options: { layers: string[] }): { properties: Record<string, unknown> }[];
}

/** Signs in through the real Keycloak from `path`, and waits to be back on it. */
export async function signIn(page: Page, path: string, person: Person): Promise<void> {
  await page.goto(path);
  if (!/\/realms\/phenomena-atlas\/protocol\/openid-connect\/auth/.test(page.url())) {
    await page.getByRole("banner").getByRole("link", { name: "Sign in" }).click();
  }
  await expect(page).toHaveURL(/\/realms\/phenomena-atlas\/protocol\/openid-connect\/auth/);
  await page.locator("#username").fill(person.username);
  await page.locator("#password").fill(person.username);
  await page.locator("#kc-login").click();
  await expect(page).toHaveURL(new RegExp(`${path.replace(/[?]/g, "\\?")}$`));
  // An account an operator created before its first sign-in starts in Spanish (ADR 0025). The
  // tests read English, so such a person chooses it, as anyone would, and the account keeps it.
  if ((await page.locator("html").getAttribute("lang")) !== "en") {
    await page.getByTestId("language-select").selectOption("en");
    await expect(page.locator("html")).toHaveAttribute("lang", "en");
  }
}

/** The value the map paints for a region, once the map is still; undefined while it is not shown. */
export async function paintedValue(page: Page, regionId: number): Promise<number | null | undefined> {
  return page.evaluate((id) => {
    const map = (window as unknown as { __atlasMap?: AtlasMap }).__atlasMap;
    if (!map || !map.loaded() || map.isMoving()) {
      return undefined;
    }
    const feature = map.queryRenderedFeatures({ layers: ["index-fill"] }).find((candidate) => candidate.properties.id === id);
    return feature ? ((feature.properties.value as number | null) ?? null) : undefined;
  }, regionId);
}

interface Message {
  ID: string;
  Subject: string;
  Text: string;
}

/** The first link in a mail that points at Keycloak's login actions, such as an email verification. */
export function keycloakActionLink(mail: Message): string {
  const link = mail.Text.match(/https?:\/\/\S+\/login-actions\/action-token\S+/)?.[0];
  expect(link, `a Keycloak action link in "${mail.Subject}"`).toBeTruthy();
  return link!;
}

/** Waits for a mail to `address` whose subject matches, and returns it. */
export async function mailTo(address: string, subject: RegExp, timeout = 60_000): Promise<Message> {
  let found: Message | undefined;
  await expect
    .poll(
      async () => {
        const query = encodeURIComponent(`to:"${address}"`);
        const search = (await (await fetch(`${mailpitUrl}/api/v1/search?query=${query}`)).json()) as { messages: Message[] };
        const match = search.messages.find((message) => subject.test(message.Subject));
        found = match && ((await (await fetch(`${mailpitUrl}/api/v1/message/${match.ID}`)).json()) as Message);
        return found?.Subject;
      },
      { message: `a mail to ${address} matching ${subject}`, timeout, intervals: [1_000] },
    )
    .toMatch(subject);
  return found!;
}
