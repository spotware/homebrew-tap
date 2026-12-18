class CtraderCli < Formula
  desc "Headless command-line client for the cTrader trading platform"
  homepage "https://ctrader.com/"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://getctrader.spotware.com/cli/homebrew/ctrader-cli-5.9.0-osx-arm64.tar.gz"
      version "5.9.0"
      sha256 "04d29916f30b4b3d947e1699ee3a8d2578e03a9f3780f307d1c1ae86a0e4e6a9"
    end
    on_intel do
      url "https://getctrader.spotware.com/cli/homebrew/ctrader-cli-5.9.0-osx-x64.tar.gz"
      version "5.9.0"
      sha256 "8663ace9692faffdcd836ba10e8a94f1dc398c4239f3e295ce5641777e8f5862"
    end
  end

  on_linux do
    on_arm do
      url "https://getctrader.spotware.com/cli/homebrew/ctrader-cli-5.12.1-linux-arm64.tar.gz"
      version "5.12.1"
      sha256 "216481068f3abcd79a71db7555c35381350a7b22015587ad4b2d02ffcde18f8c"
    end
    on_intel do
      url "https://getctrader.spotware.com/cli/homebrew/ctrader-cli-5.12.1-linux-x64.tar.gz"
      version "5.12.1"
      sha256 "9c4d91e5d6ab10f0165b9e28ddb68dfb9c90a6091b7a9938f3c3327c33debeca"
    end
  end

  def install
    libexec.install Dir["*"]

    # The tarball is built on Windows, whose tar drops the POSIX exec bit. Restore it on
    # the native apphost launchers: every extensionless file (the CLI itself, the runtime's
    # own native helpers) plus the algo host launcher the CLI spawns, whose name
    # algohost.netcore/<rid>/algohost.netcore carries a dot and is therefore not covered by
    # the extensionless rule. A non-executable launcher makes every `build` fail with
    # "The build host process stopped unexpectedly before the build completed." (XT-18848).
    Dir[libexec/"**/*"].each do |path|
      next if File.directory?(path)

      basename = File.basename(path)
      next if basename.include?(".") && basename != "algohost.netcore"

      File.chmod(0755, path)
    end

    bin.install_symlink libexec/"ctrader-cli"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ctrader-cli --version 2>&1")
  end
end
