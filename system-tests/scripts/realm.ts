// Writes the realm the system tests import: the API's development realm, with the web client
// on the system tests' web port and one person per role, each with a fixed id so that
// scripts/start-api.sh can give them their role before they first sign in.
import { mkdirSync, readFileSync, writeFileSync } from "node:fs";
import { people, webUrl } from "../tests/stack.ts";

const source = new URL("../../api/keycloak/phenomena-atlas-realm.json", import.meta.url);
const realm = JSON.parse(readFileSync(source, "utf8").replaceAll("http://localhost:3000", webUrl)) as { users: unknown[] };

realm.users.push(
  ...Object.values(people).map((person) => ({
    id: person.id,
    username: person.username,
    email: person.email,
    emailVerified: true,
    firstName: person.firstName,
    lastName: "Tester",
    enabled: true,
    credentials: [{ type: "password", value: person.username, temporary: false }],
  })),
);

const target = new URL("../.generated/", import.meta.url);
mkdirSync(target, { recursive: true });
writeFileSync(new URL("phenomena-atlas-realm.json", target), JSON.stringify(realm, null, 2));
