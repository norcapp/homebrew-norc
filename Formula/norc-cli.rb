# Homebrew formula for the norc-cli headless job scheduler (norc-cli on npm).
class NorcCli < Formula
  desc "Headless cron job scheduler for norc"
  homepage "https://norc.app/cli"
  url "https://registry.npmjs.org/norc-cli/-/norc-cli-0.4.4.tgz"
  sha256 "d0a0d301161eeca948099ab8c4f243f33dacf68f1c54ca7cf80345208d276781"
  license "MIT"

  depends_on "node"

  def install
    system "npm", "install", *Language::Node.std_npm_install_args(libexec)
    bin.install_symlink Dir["#{libexec}/bin/*"]
  end

  # No `norc service install` here: Homebrew runs post_install sandboxed with a throwaway
  # HOME, so the LaunchAgent would land in a deleted temp dir. `norc pair` starts the service.
  def post_install
    system bin/"norc", "__dupe-check"
  end

  def caveats
    <<~EOS
      Run `norc pair` to connect this machine to your norc account. Pairing also
      starts the background service, and it restarts itself after `brew upgrade`.

      Before running `brew uninstall norc-cli`, run `norc service uninstall`
      first — Homebrew formulas have no uninstall hook, so this won't happen
      automatically and a stale LaunchAgent would otherwise be left behind.
    EOS
  end

  test do
    system "#{bin}/norc", "--version"
  end
end
