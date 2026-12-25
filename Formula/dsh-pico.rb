class DshPico < Formula
  desc "Small DeepSeek agent that lives in your terminal"
  homepage "https://github.com/umpu/dsh-pico"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/umpu/dsh-pico/releases/download/v0.1.0/dsh-pico_darwin_arm64.tar.gz"
      sha256 "954d0588f378b9b8bf1ffe2fddc710214dd442039b44a309a202838f43397c47"
    end

    on_intel do
      url "https://github.com/umpu/dsh-pico/releases/download/v0.1.0/dsh-pico_darwin_amd64.tar.gz"
      sha256 "9287adfa7295c6945ea48c63948608231d9643f054f793e7fba3a974b421ca5d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/umpu/dsh-pico/releases/download/v0.1.0/dsh-pico_linux_arm64.tar.gz"
      sha256 "4ba615b5baa17a8a01587a6e2d8655c7435c22cf05c7a1c04a8c47240f032aef"
    end

    on_intel do
      url "https://github.com/umpu/dsh-pico/releases/download/v0.1.0/dsh-pico_linux_amd64.tar.gz"
      sha256 "9df70ea214bf75867008ecd97130df8959c81f03c4724e80ffb6730198088cb3"
    end
  end

  def install
    bin.install "dsh-pico"
  end

  test do
    assert_match "dsh-pico", shell_output("#{bin}/dsh-pico help")
  end
end
