# Written by the release job of Darkhunt Inspect. Changes made here are lost with the next release.
class DarkhuntInspect < Formula
  desc "Lists what is installed and running on servers and in Kubernetes clusters"
  homepage "https://github.com/darkhunt-security/darkhunt-inspect-installer"
  license :cannot_represent

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/darkhunt-security/darkhunt-inspect-installer/releases/download/v0.46.0/darkhunt-inspect-darwin-arm64"
      sha256 "8199f71b4c5eb729d5d34a6ae49d3dfc3f4b4d528b5c1d1a99b469cbad5d141c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/darkhunt-security/darkhunt-inspect-installer/releases/download/v0.46.0/darkhunt-inspect-linux-arm64"
      sha256 "1fc57aee7c23eb58285dd226635ee6e44cdf02dd3e172341bd32960f574cd995"
    end
    on_intel do
      url "https://github.com/darkhunt-security/darkhunt-inspect-installer/releases/download/v0.46.0/darkhunt-inspect-linux-amd64"
      sha256 "d0afc608da24b4387289847b3dc8c27b7cd2c69a4848e3b29e84090de895945a"
    end
  end

  def install
    bin.install Dir["darkhunt-inspect-*"].first => "darkhunt-inspect"
  end

  test do
    assert_equal "darkhunt-inspect #{version}", shell_output("#{bin}/darkhunt-inspect version").strip
  end
end
