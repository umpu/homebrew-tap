class DshPico < Formula
  desc "Small DeepSeek agent that lives in your terminal"
  homepage "https://github.com/umpu/dsh-pico"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/umpu/dsh-pico/releases/download/v0.1.0/dsh-pico_darwin_arm64.tar.gz"
      sha256 "e354c5e31ad9f633a417d7788d98804d4f145e78703e267d413167489faffcdc"
    end

    on_intel do
      url "https://github.com/umpu/dsh-pico/releases/download/v0.1.0/dsh-pico_darwin_amd64.tar.gz"
      sha256 "eab7f1f1f00196845379b30b0d95dcf39287e6dbbe522e79138b9b792d2d1520"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/umpu/dsh-pico/releases/download/v0.1.0/dsh-pico_linux_arm64.tar.gz"
      sha256 "766a8036a182b9e64198471ee146bb27252ef221aa8a96d2d5e36a37cdab2a0a"
    end

    on_intel do
      url "https://github.com/umpu/dsh-pico/releases/download/v0.1.0/dsh-pico_linux_amd64.tar.gz"
      sha256 "c17c49e64ae0c1b5a075ae19e72f0656e7e8a2da55d3bcd6263172c9768fa78c"
    end
  end

  def install
    bin.install "dsh-pico"
  end

  test do
    assert_match "dsh-pico", shell_output("#{bin}/dsh-pico help")
  end
end
