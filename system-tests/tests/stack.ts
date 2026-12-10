// Where each part of the system runs during the system tests. Ports of their own, so that a
// development stack (api/compose.yaml, `bun run dev`) and the web's own e2e tests can run beside.

export const webPort = 3300;
export const webUrl = `http://localhost:${webPort}`;
export const apiPort = 8300;
export const apiUrl = `http://localhost:${apiPort}`;
export const keycloakUrl = "http://localhost:8290";
export const keycloakIssuer = `${keycloakUrl}/realms/phenomena-atlas`;
export const mailpitUrl = "http://localhost:8225";
export const mailpitSmtpPort = 1225;
export const databaseUrl = "postgres://phenomena:phenomena@localhost:5532/phenomena_atlas";

/**
 * The staff, in the realm with these fixed ids so that scripts/start-api.sh gives them their role
 * before they first sign in. Their password is their username. Citizens sign up in the tests.
 */
export const people = {
  admin: { id: "00000000-0000-4000-8000-0000000000a1", username: "ada", firstName: "Ada", email: "ada@system-tests.phenomena-atlas.local", role: "admin" },
  analyst: { id: "00000000-0000-4000-8000-0000000000a2", username: "abel", firstName: "Abel", email: "abel@system-tests.phenomena-atlas.local", role: "analyst" },
} as const;
export type Person = (typeof people)[keyof typeof people];
