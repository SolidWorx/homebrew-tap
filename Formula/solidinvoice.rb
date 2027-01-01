class Solidinvoice < Formula
  desc "Simple and elegant invoicing solution"
  homepage "https://solidinvoice.co"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url     "https://github.com/solidinvoice/solidinvoice/releases/download/3.2.0/solidinvoice-mac-amd64"
      sha256  "51ce1386a9dad734cf8b2f2a22a40bc530179c0f1b541c4d0895756a2dd0b7e9"
    end
    if Hardware::CPU.arm?
      url     "https://github.com/solidinvoice/solidinvoice/releases/download/3.2.0/solidinvoice-mac-arm64"
      sha256  "9303f8524c65c52ed574f786a9bedecb83733e54826144b4d888909a69054e16"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url     "https://github.com/solidinvoice/solidinvoice/releases/download/3.2.0/solidinvoice-linux-amd64"
      sha256  "b37f12425a779de88cf6b34fcdaa332f0d97d80d4d2df64cd50707d4b7f2f3bc"
    end
    if Hardware::CPU.arm?
      url     "https://github.com/solidinvoice/solidinvoice/releases/download/3.2.0/solidinvoice-linux-arm64"
      sha256  "7727d0ba4f71782a9527d1fe6ceeb715c88e911d816f0923eddbb81259f36c41"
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
