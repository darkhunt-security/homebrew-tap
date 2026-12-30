# Written by the release job of Darkhunt Inspect. Changes made here are lost with the next release.
class DarkhuntInspect < Formula
  desc "Lists what is installed and running on servers and in Kubernetes clusters"
  homepage "https://github.com/darkhunt-security/darkhunt-inspect-installer"
  license :cannot_represent

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/darkhunt-security/darkhunt-inspect-installer/releases/download/v0.42.0/darkhunt-inspect-darwin-arm64"
      sha256 "f314d464435f98880a485ef42085844727b3ec484abe2f3228052af4f98e00eb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/darkhunt-security/darkhunt-inspect-installer/releases/download/v0.42.0/darkhunt-inspect-linux-arm64"
      sha256 "29590287d7f206facf39269de80f40f265789669857664600030c4427444882a"
    end
    on_intel do
      url "https://github.com/darkhunt-security/darkhunt-inspect-installer/releases/download/v0.42.0/darkhunt-inspect-linux-amd64"
      sha256 "76637c943a3fcbd099c0c8b93393fc403589614c7fc4eb013b88c67ac8926016"
    end
  end

  def install
    bin.install Dir["darkhunt-inspect-*"].first => "darkhunt-inspect"
  end

  test do
    assert_equal "darkhunt-inspect #{version}", shell_output("#{bin}/darkhunt-inspect version").strip
  end
end
