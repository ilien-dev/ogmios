import { describe, expect, test } from "bun:test";
import { ASSETS, manifest } from "./updater-manifest";

describe("updater manifest", () => {
  const signatures = Object.fromEntries(
    Object.values(ASSETS).map((file) => [file, `sig of ${file}`]),
  );

  test("points every platform at its asset in the tagged release", () => {
    const json = manifest({
      version: "0.2.0",
      repo: "illien-dev/ogmios",
      notes: "Fixes",
      date: "2026-10-02T00:00:00.000Z",
      signatures,
    });

    expect(json.version).toBe("0.2.0");
    expect(json.notes).toBe("Fixes");
    expect(Object.keys(json.platforms).sort()).toEqual([
      "darwin-aarch64",
      "windows-x86_64",
    ]);
    expect(json.platforms["windows-x86_64"]).toEqual({
      url: "https://github.com/illien-dev/ogmios/releases/download/v0.2.0/Ogmios_x64-setup.exe",
      signature: "sig of Ogmios_x64-setup.exe",
    });
  });

  test("refuses to publish with a platform unsigned", () => {
    const { [ASSETS["darwin-aarch64"]]: _dropped, ...partial } = signatures;
    expect(() =>
      manifest({
        version: "0.2.0",
        repo: "illien-dev/ogmios",
        notes: "",
        date: "2026-10-02T00:00:00.000Z",
        signatures: partial,
      }),
    ).toThrow(/Ogmios_aarch64.app.tar.gz/u);
  });
});
