# Written by the release job of Darkhunt Inspect. Changes made here are lost with the next release.
class DarkhuntInspect < Formula
  desc "Lists what is installed and running on servers and in Kubernetes clusters"
  homepage "https://github.com/darkhunt-security/darkhunt-inspect-installer"
  license :cannot_represent

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/darkhunt-security/darkhunt-inspect-installer/releases/download/v0.38.0/darkhunt-inspect-darwin-arm64"
      sha256 "f296f0e237bcab3c3fedd2811d37f2fa8d0e445189ab088055b350ac1114e4cf"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/darkhunt-security/darkhunt-inspect-installer/releases/download/v0.38.0/darkhunt-inspect-linux-arm64"
      sha256 "3d77caf1d3d4514f28054acf255306611fc04948a84a940cbcc3205c7a343fc6"
    end
    on_intel do
      url "https://github.com/darkhunt-security/darkhunt-inspect-installer/releases/download/v0.38.0/darkhunt-inspect-linux-amd64"
      sha256 "2d0f1e2afe99007efdad24f8f7571dabb13b071fd4b4fffedc9b50d439961a5c"
    end
  end

  def install
    bin.install Dir["darkhunt-inspect-*"].first => "darkhunt-inspect"
  end

  test do
    assert_equal "darkhunt-inspect #{version}", shell_output("#{bin}/darkhunt-inspect version").strip
  end
end
