class Envault < Formula
  desc "Manage encrypted local environment secrets with the OS keychain"
  homepage "https://github.com/stack1245/envault"
  version "1.0.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/stack1245/envault/releases/download/v#{version}/ev-aarch64-apple-darwin.tar.gz"
      sha256 "1e9f445b033eb19fdd7fd39fbdc1ba62000eeb27dd589c114c7bbb60506661ef"
    else
      url "https://github.com/stack1245/envault/releases/download/v#{version}/ev-x86_64-apple-darwin.tar.gz"
      sha256 "1787951ab51bf7a766834d2bbd92c79fb9b2f539c5b2254e2d97e6a1ee15eb33"
    end
  end

  on_linux do
    depends_on arch: :x86_64

    url "https://github.com/stack1245/envault/releases/download/v#{version}/ev-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "f8cf2231c5c389ced384eae32c61d952f5670659a932f445e5fab69d95e4edf8"
  end

  def install
    bin.install "ev"
  end

  test do
    assert_match "ev #{version}", shell_output("#{bin}/ev --version")
  end
end
