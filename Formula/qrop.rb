class Qrop < Formula
  desc "Serverless temporary file sharing CLI with QR code"
  homepage "https://github.com/stack1245/qrop"
  version "1.0.0"
  license "MIT"

  depends_on "cloudflared"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/stack1245/qrop/releases/download/v#{version}/qrop-aarch64-apple-darwin.tar.gz"
      sha256 "af8275d2ab40695424eefb820340c3bcd28cef4fb80c531a00cdd4dee1c267d6"
    else
      url "https://github.com/stack1245/qrop/releases/download/v#{version}/qrop-x86_64-apple-darwin.tar.gz"
      sha256 "59d708d8390cb73bc0e8b328ce0fd26d39a4aabcf9e39d032f749c4a7199fec1"
    end
  end

  on_linux do
    depends_on arch: :x86_64

    url "https://github.com/stack1245/qrop/releases/download/v#{version}/qrop-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "e5904f84d59a3bab6594659a5cdc7271261affcc7842d14a9135575927b58df1"
  end

  def install
    bin.install "qrop"
  end

  test do
    assert_match "qrop #{version}", shell_output("#{bin}/qrop --version")
  end
end
