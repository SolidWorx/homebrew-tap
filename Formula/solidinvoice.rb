class Solidinvoice < Formula
  desc "Simple and elegant invoicing solution"
  homepage "https://solidinvoice.co"
  license "MIT"

  bottle do
    root_url "https://github.com/SolidWorx/homebrew-tap/releases/download/solidinvoice-3.1.4"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:   "0f5fe743e23a97d6034ffb564301de27c3958ccf4ba365467e5252c0a0552f7b"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "e164587c1c84f056b17050d14d32a93904066c98796a920e788956adb5080c77"
    sha256 cellar: :any_skip_relocation, tahoe:         "7e83167b7d16a13cd790c25c1fac1d77203309d0a4a18fd0493b5bac7840f5f0"
    sha256 cellar: :any_skip_relocation, sequoia:       "19fabbdec4267268f2d8391a2cf4ff410460a565d35dd97b55efac70b82e6771"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "55e1ba372732934cc5dd38b0473c652ca98e20de8e81f2baeff98a181b8fad3d"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "79c8cfee1d621038a84111acf32c59ec729fc56b1a171e34e8cfcbb9ca105358"
  end

  on_macos do
    if Hardware::CPU.intel?
      url     "https://github.com/solidinvoice/solidinvoice/releases/download/3.1.4/solidinvoice-mac-amd64"
      sha256  "ef871b69b5e392e0fb8666a2d55aaada4c1ef6da77dcf4e2546f0231d765fae9"
    end
    if Hardware::CPU.arm?
      url     "https://github.com/solidinvoice/solidinvoice/releases/download/3.1.4/solidinvoice-mac-arm64"
      sha256  "d432c6a42e2c58b938292fe822128bc5b635010e4980a651889fa9b1ec3432ca"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url     "https://github.com/solidinvoice/solidinvoice/releases/download/3.1.4/solidinvoice-linux-amd64"
      sha256  "db3cf3b5c6c64e5733e001f587b7264f1f66e9b4b987f9523b9f6654d5a74cff"
    end
    if Hardware::CPU.arm?
      url     "https://github.com/solidinvoice/solidinvoice/releases/download/3.1.4/solidinvoice-linux-arm64"
      sha256  "c4faf60b1362019a0ed1f5fa01253142670f9faf4c9e44f9deacaebc30d5f46a"
    end
  end

  def install
    bin_file = Dir["solidinvoice*"].first
    raise "binary not found" unless bin_file

    bin.install bin_file => "solidinvoice"
  end

  service do
    run [opt_bin/"solidinvoice", "run"]
    keep_alive true
    log_path var/"log/solidinvoice.log"
    error_log_path var/"log/solidinvoice.log"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/solidinvoice version")
    # `test do` will create, run in and delete a temporary directory.
    #
    # This test will fail and we won't accept that! For Homebrew/homebrew-core
    # this will need to be a test that verifies the functionality of the
    # software. Run the test with `brew test solidinvoice`. Options passed
    # to `brew install` such as `--HEAD` also need to be provided to `brew test`.
    #
    # The installed folder is not in the path, so use the entire path to any
    # executables being tested: `system bin/"program", "do", "something"`.
    # system "false"
  end
end
