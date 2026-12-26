class T3pt < Formula
  desc "Testing agents for your sites, apps and APIs, with evidence for every finding"
  homepage "https://power-testing.t3ratech.co.zw"
  version "0.1.7"
  license "Apache-2.0"

  depends_on :linux

  on_intel do
    url "https://github.com/t3ratech/t3rnel-power-testing/releases/download/v0.1.7/t3pt-0.1.7-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "fbd8e226145ad114661ba7fda50b7541aae027b067623c1910413825a593a8bf"
  end
  on_arm do
    url "https://github.com/t3ratech/t3rnel-power-testing/releases/download/v0.1.7/t3pt-0.1.7-aarch64-unknown-linux-gnu.tar.gz"
    sha256 "46ab80cab63d0d495b1af2840e4d30eedfe688f72bf41dcbec1e31ee4878d1d8"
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
        https://github.com/t3ratech/t3rnel-power-testing/blob/v0.1.7/docs/user-guide.md
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/t3pt --version")
  end
end
