import { describe, expect, it } from "vitest";
import { appName, appSummary } from "../app/content";

describe("starter content", () => {
  it("names the web workspace", () => {
    expect(appName).toBe("Quote App");
    expect(appSummary).toContain("Next.js workspace");
  });
});
