class T3pt < Formula
  desc "Testing agents for your sites, apps and APIs, with evidence for every finding"
  homepage "https://power-testing.t3ratech.co.zw"
  version "0.1.8"
  license "Apache-2.0"

  depends_on :linux

  on_intel do
    url "https://github.com/t3ratech/t3rnel-power-testing/releases/download/v0.1.8/t3pt-0.1.8-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "f6398be828760e63e2f4ac7637513bf0c282a2698fa760548c85176f859c2650"
  end
  on_arm do
    url "https://github.com/t3ratech/t3rnel-power-testing/releases/download/v0.1.8/t3pt-0.1.8-aarch64-unknown-linux-gnu.tar.gz"
    sha256 "e61cb26d2b7291dc63d6445b92d78bf305a59e3c1f1f7b80d73ba799f7a70f5c"
  end

  def install
    bin.install Dir["bin/*"]
    (share/"t3pt").install "share/t3pt/console"
  end

  def caveats
    <<~EOS
      The server needs PostgreSQL 16 or newer and these settings:
        DATABASE_URL, T3PT_CONSOLE_DIR=#{opt_share}/t3pt/console
      The user guide lists the rest:
        https://github.com/t3ratech/t3rnel-power-testing/blob/v0.1.8/docs/user-guide.md
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/t3pt --version")
  end
end
