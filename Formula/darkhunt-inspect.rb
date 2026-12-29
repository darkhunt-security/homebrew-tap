# Written by the release job of Darkhunt Inspect. Changes made here are lost with the next release.
class DarkhuntInspect < Formula
  desc "Lists what is installed and running on servers and in Kubernetes clusters"
  homepage "https://github.com/darkhunt-security/darkhunt-inspect-installer"
  license :cannot_represent

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/darkhunt-security/darkhunt-inspect-installer/releases/download/v0.40.0/darkhunt-inspect-darwin-arm64"
      sha256 "b492d1b06ab3214489b436514b92b4c3a4e4abe99a721042bfc9a893264b6ed6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/darkhunt-security/darkhunt-inspect-installer/releases/download/v0.40.0/darkhunt-inspect-linux-arm64"
      sha256 "fa0c89ef428d7d473c71c870230b9868331acb95d42e58fbe09fde11d4129e44"
    end
    on_intel do
      url "https://github.com/darkhunt-security/darkhunt-inspect-installer/releases/download/v0.40.0/darkhunt-inspect-linux-amd64"
      sha256 "5e1d07371755c1c7e3de4e49751535ab5ed944faad75e8d8ac0029d822885605"
    end
  end

  def install
    bin.install Dir["darkhunt-inspect-*"].first => "darkhunt-inspect"
  end

  test do
    assert_equal "darkhunt-inspect #{version}", shell_output("#{bin}/darkhunt-inspect version").strip
  end
end
