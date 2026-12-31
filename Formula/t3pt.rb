class T3pt < Formula
  desc "Testing agents for your sites, apps and APIs, with evidence for every finding"
  homepage "https://power-testing.t3ratech.co.zw"
  version "0.1.9"
  license "Apache-2.0"

  depends_on :linux

  on_intel do
    url "https://github.com/t3ratech/t3rnel-power-testing/releases/download/v0.1.9/t3pt-0.1.9-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "c94c3a379fb8b4e2e69998bb7baf1abba95bd10b2797950e42f34b85b584300a"
  end
  on_arm do
    url "https://github.com/t3ratech/t3rnel-power-testing/releases/download/v0.1.9/t3pt-0.1.9-aarch64-unknown-linux-gnu.tar.gz"
    sha256 "3bee77d79b29c5d31f17202bf47a7fa8143e147ae7b2adfaa072fa0bcd0530d0"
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
        https://github.com/t3ratech/t3rnel-power-testing/blob/v0.1.9/docs/user-guide.md
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/t3pt --version")
  end
end
