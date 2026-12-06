class Gbk < Formula
  desc "GitBaron CLI — wire up Claude Code with GitBaron intelligence"
  homepage "https://gitbaron.ai"
  version "0.7.35"
  license "MIT"

  on_macos do
    on_intel do
      url "https://dl.gitbaron.ai/gbk/v0.7.35/gbk_darwin_amd64"
      sha256 "692cff74b0ea4cb426c6f9ead6063bcea37aefe7c00aba82197d8e87a8fd580c"
    end
    on_arm do
      url "https://dl.gitbaron.ai/gbk/v0.7.35/gbk_darwin_arm64"
      sha256 "cacb587b56b4d5cf85e7866c03dd972b342412edd805299f5fa7382cb60ef619"
      resource "gbk-applellm" do
        url "https://dl.gitbaron.ai/gbk/v0.7.35/gbk-applellm_darwin_arm64"
        sha256 "90ad05b7b4f0ed38efbfde0218c7c7bbb4fb1c01bd145dd9d44cb08a9de7bcf4"
      end
    end
  end

  on_linux do
    on_intel do
      url "https://dl.gitbaron.ai/gbk/v0.7.35/gbk_linux_amd64"
      sha256 "4157579e4f63ccba71c5102afb7d0e42758683a49a0779b847254a0f9b3347e5"
    end
    on_arm do
      url "https://dl.gitbaron.ai/gbk/v0.7.35/gbk_linux_arm64"
      sha256 "82320886295c39c8c73298b24e85e94177dce2fdb604210d638b2cf9fc687487"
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
