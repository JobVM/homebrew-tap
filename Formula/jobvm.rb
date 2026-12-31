class Jobvm < Formula
  desc "CLI for ephemeral GitHub Actions runners on Google Cloud"
  homepage "https://jobvm.dev/docs/cli/"
  license all_of: ["Apache-2.0", "Elastic-2.0"]

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/JobVM/cli/releases/download/v1.4.2/jobvm-darwin-arm64.tar.gz"
      sha256 "5fe5dd3fac76442540ab38ae4bc9ef4065a8b9934e253e050c1fe7a0860f7db1"
    end
    on_intel do
      url "https://github.com/JobVM/cli/releases/download/v1.4.2/jobvm-darwin-amd64.tar.gz"
      sha256 "118c7567ad45613d286cd6027bcd859d9956193ffbb72affef04381247cd0378"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/JobVM/cli/releases/download/v1.4.2/jobvm-linux-arm64.tar.gz"
      sha256 "fb95dc1bc434cf0db2dec0fa1329ee9bb9195e52ce4cce5100f6ee6b7ff0deba"
    end
    on_intel do
      url "https://github.com/JobVM/cli/releases/download/v1.4.2/jobvm-linux-amd64.tar.gz"
      sha256 "49bf8bde80fcab595c89f9eda70a326c6835438489990b8211782ab44e1f7b66"
    end
  end

  def install
    bin.install "jobvm"
    prefix.install "THIRD_PARTY_NOTICES.txt", "LICENSES"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/jobvm version")
  end
end
