class Bbr < Formula
  desc "Command-line tool for Bigbassroller apps"
  homepage "https://bigbassroller.com"
  version "0.1.0"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/BigBassRoller/bbr/releases/download/v0.1.0/bbr_0.1.0_darwin_arm64.tar.gz"
      sha256 "cb48b237a2a71f23c9de9c3a340bd9fa321810ddc0ac0fd5226126155191cd51"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/BigBassRoller/bbr/releases/download/v0.1.0/bbr_0.1.0_linux_amd64.tar.gz"
      sha256 "c28c1605245df8e395995a09b36287a2db5746f88f9ac20367711ad4da846ba3"
    end
    on_arm do
      url "https://github.com/BigBassRoller/bbr/releases/download/v0.1.0/bbr_0.1.0_linux_arm64.tar.gz"
      sha256 "db96dfe62e73464ff89678997af9a2084fdcd2c8f1d4512d82fc59fb4bbf5af5"
    end
  end

  def install
    bin.install "bbr"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bbr version")
  end
end
