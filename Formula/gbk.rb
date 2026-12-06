class Gbk < Formula
  desc "GitBaron CLI — wire up Claude Code with GitBaron intelligence"
  homepage "https://gitbaron.ai"
  version "0.7.34"
  license "MIT"

  on_macos do
    on_intel do
      url "https://dl.gitbaron.ai/gbk/v0.7.34/gbk_darwin_amd64"
      sha256 "847a3f58986ad7ccd07a01f1d4858ca36278ffe22c90118373fe26517e0e0664"
    end
    on_arm do
      url "https://dl.gitbaron.ai/gbk/v0.7.34/gbk_darwin_arm64"
      sha256 "a6ec74b22329ec64adcb88101b70e58b19ee8e6122608f743bfe212781eb165e"
      resource "gbk-applellm" do
        url "https://dl.gitbaron.ai/gbk/v0.7.34/gbk-applellm_darwin_arm64"
        sha256 "90ad05b7b4f0ed38efbfde0218c7c7bbb4fb1c01bd145dd9d44cb08a9de7bcf4"
      end
    end
  end

  on_linux do
    on_intel do
      url "https://dl.gitbaron.ai/gbk/v0.7.34/gbk_linux_amd64"
      sha256 "8699f1224ac6b2b7771edd405fb33e19feebf65fc6949b7ac2e87a26e6250074"
    end
    on_arm do
      url "https://dl.gitbaron.ai/gbk/v0.7.34/gbk_linux_arm64"
      sha256 "7c69264d6503029e10dc6f3497949749ebb370cfb37a722cfd13df1aed9ae6bb"
    end
  end

  def install
    bin.install stable.url.split("/").last => "gbk"
    if OS.mac? && Hardware::CPU.arm?
      resource("gbk-applellm").stage do
        bin.install "gbk-applellm_darwin_arm64" => "gbk-applellm"
      end
      chmod 0755, bin/"gbk-applellm"
    end
  end

  def post_install
    # brew upgrade deletes the old Cellar inode; re-register MCP commands
    ohai "Refreshing GitBaron MCP registration (gbk install)"
    system bin/"gbk", "install" or true
  rescue
    true
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/gbk version")
  end
end
