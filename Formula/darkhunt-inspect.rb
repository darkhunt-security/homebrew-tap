# Written by the release job of Darkhunt Inspect. Changes made here are lost with the next release.
class DarkhuntInspect < Formula
  desc "Lists what is installed and running on servers and in Kubernetes clusters"
  homepage "https://github.com/darkhunt-security/darkhunt-inspect-installer"
  license :cannot_represent

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/darkhunt-security/darkhunt-inspect-installer/releases/download/v0.45.0/darkhunt-inspect-darwin-arm64"
      sha256 "74acb9a6113ff249d99288a9aa8b6761fb430ef89f32e2aaaf0beb739841fe54"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/darkhunt-security/darkhunt-inspect-installer/releases/download/v0.45.0/darkhunt-inspect-linux-arm64"
      sha256 "4e3c79f9ad625de383ea1a93bc0baa4bead6eb3b2c9a2fd6df7719217fbcd8b3"
    end
    on_intel do
      url "https://github.com/darkhunt-security/darkhunt-inspect-installer/releases/download/v0.45.0/darkhunt-inspect-linux-amd64"
      sha256 "195633331f1287c892c96600c629fd3dedf15d132e1436ffb181e2494cef4913"
    end
  end

  def install
    bin.install Dir["darkhunt-inspect-*"].first => "darkhunt-inspect"
  end

  test do
    assert_equal "darkhunt-inspect #{version}", shell_output("#{bin}/darkhunt-inspect version").strip
  end
end
