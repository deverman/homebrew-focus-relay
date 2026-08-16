# Homebrew Formula for FocusRelayMCP
# This formula installs both the MCP server binary and the OmniFocus plugin

class Focusrelay < Formula
  desc "Read and write OmniFocus tasks and projects via AI assistants"
  homepage "https://github.com/deverman/FocusRelayMCP"
  url "https://github.com/deverman/FocusRelayMCP/releases/download/v0.12.0-beta/focusrelay-0.12.0-beta.tar.gz"
  sha256 "0e2c204c35bdef73e0c8358b5048b437adf2cc1ad4532e69b55e3fd6e609756a"
  license "MIT"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "focusrelay"
    (pkgshare/"Plugin").install "FocusRelayBridge.omnijs"
  end

  def caveats
    <<~EOS
      ✅ FocusRelay has been installed.

      NEXT STEPS:

      1. Run guided setup:
         #{opt_bin}/focusrelay setup

         Setup verifies the bundled plug-in version, detects every supported
         OmniFocus plug-in folder, previews the destinations, and asks before
         copying anything.

      2. Restart OmniFocus completely (Cmd+Q, then reopen).

      3. Check that the loaded bridge matches the installed binary:
         #{opt_bin}/focusrelay setup --check-readiness

      4. Configure your MCP client with the command printed by setup. Add
         --client claude-code, --client codex, or --client opencode for an
         example; FocusRelay does not edit client configuration.

      FIRST-TIME APPROVAL:
      When the first query runs, bring OmniFocus to the front and choose
      "Run Script" if prompted.

      AFTER UPGRADING:
      Rerun #{opt_bin}/focusrelay setup and restart OmniFocus so every plug-in
      copy stays synchronized with the binary.

      Documentation: https://github.com/deverman/FocusRelayMCP
    EOS
  end

  test do
    system bin/"focusrelay", "--help"
  end
end
