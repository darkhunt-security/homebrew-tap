# Written by the release job of Darkhunt Inspect. Changes made here are lost with the next release.
class DarkhuntInspect < Formula
  desc "Lists what is installed and running on servers and in Kubernetes clusters"
  homepage "https://github.com/darkhunt-security/darkhunt-inspect-installer"
  license :cannot_represent

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/darkhunt-security/darkhunt-inspect-installer/releases/download/v0.41.0/darkhunt-inspect-darwin-arm64"
      sha256 "3ae1401820118ed7017235b5f160c4cb73f783e5ff285d16c5652fc75b15ae57"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/darkhunt-security/darkhunt-inspect-installer/releases/download/v0.41.0/darkhunt-inspect-linux-arm64"
      sha256 "9bcf67423bb32ae8fe6ceab51c681a3904e04eca3024bd4fe2fa757732f558bd"
    end
    on_intel do
      url "https://github.com/darkhunt-security/darkhunt-inspect-installer/releases/download/v0.41.0/darkhunt-inspect-linux-amd64"
      sha256 "50f90a6065f9a957928aa5355f10512aa10435ada29f61a0151d7d955d462367"
    end
  end

  def install
    bin.install Dir["darkhunt-inspect-*"].first => "darkhunt-inspect"
  end

  test do
    assert_equal "darkhunt-inspect #{version}", shell_output("#{bin}/darkhunt-inspect version").strip
  end
end
