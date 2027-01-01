# Written by the release job of Darkhunt Inspect. Changes made here are lost with the next release.
class DarkhuntInspect < Formula
  desc "Lists what is installed and running on servers and in Kubernetes clusters"
  homepage "https://github.com/darkhunt-security/darkhunt-inspect-installer"
  license :cannot_represent

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/darkhunt-security/darkhunt-inspect-installer/releases/download/v0.43.0/darkhunt-inspect-darwin-arm64"
      sha256 "5933b53e1a9346d829f1b4c0b3c29b6b52283771cfa5bce071a5e1f063951ced"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/darkhunt-security/darkhunt-inspect-installer/releases/download/v0.43.0/darkhunt-inspect-linux-arm64"
      sha256 "cbdb573bcf77ff0046c835d240889681d293c60623565f0014bcb3aa67342d37"
    end
    on_intel do
      url "https://github.com/darkhunt-security/darkhunt-inspect-installer/releases/download/v0.43.0/darkhunt-inspect-linux-amd64"
      sha256 "9f3309d2deb6700cb2de48498842110bc84bcac560bfde94618262153811fc42"
    end
  end

  def install
    bin.install Dir["darkhunt-inspect-*"].first => "darkhunt-inspect"
  end

  test do
    assert_equal "darkhunt-inspect #{version}", shell_output("#{bin}/darkhunt-inspect version").strip
  end
end
