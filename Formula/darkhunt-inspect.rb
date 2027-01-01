# Written by the release job of Darkhunt Inspect. Changes made here are lost with the next release.
class DarkhuntInspect < Formula
  desc "Lists what is installed and running on servers and in Kubernetes clusters"
  homepage "https://github.com/darkhunt-security/darkhunt-inspect-installer"
  license :cannot_represent

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/darkhunt-security/darkhunt-inspect-installer/releases/download/v0.44.0/darkhunt-inspect-darwin-arm64"
      sha256 "7752cef3240738113bcf3f3c1ce6b4a35f8c2720057f2b6125a457aaaf55c65b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/darkhunt-security/darkhunt-inspect-installer/releases/download/v0.44.0/darkhunt-inspect-linux-arm64"
      sha256 "de28b151c9bcff9a6afa4e76dfee346e531b4775fd0b33ae583a4ca84a955c2d"
    end
    on_intel do
      url "https://github.com/darkhunt-security/darkhunt-inspect-installer/releases/download/v0.44.0/darkhunt-inspect-linux-amd64"
      sha256 "bdaf4a984f4cf9a77fd74ad9ce85d5f33cb85ff93f2f4b71c43db7f0bc3dcfa7"
    end
  end

  def install
    bin.install Dir["darkhunt-inspect-*"].first => "darkhunt-inspect"
  end

  test do
    assert_equal "darkhunt-inspect #{version}", shell_output("#{bin}/darkhunt-inspect version").strip
  end
end
