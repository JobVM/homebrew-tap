class Jobvm < Formula
  desc "CLI for ephemeral GitHub Actions runners on Google Cloud"
  homepage "https://jobvm.dev/docs/cli/"
  version "1.4.1"
  license all_of: ["Apache-2.0", "Elastic-2.0"]

  livecheck do
    url "https://github.com/JobVM/cli/releases/latest"
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/JobVM/cli/releases/download/v1.4.1/jobvm-darwin-arm64.tar.gz"
      sha256 "92834f795a1c60f028f4a4c10e7ff2297962a38da61f5d2eb8b5b950b12aa7fc"
    end
    on_intel do
      url "https://github.com/JobVM/cli/releases/download/v1.4.1/jobvm-darwin-amd64.tar.gz"
      sha256 "7b4964fa69e2033b414cf92161d5f608ad0dbd9a3d3d55324d057f1471d2508a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/JobVM/cli/releases/download/v1.4.1/jobvm-linux-arm64.tar.gz"
      sha256 "792a536d35543a9b6ff3732c31c3fe17c9b510a99dd53bbf30592dcac1ecbea1"
    end
    on_intel do
      url "https://github.com/JobVM/cli/releases/download/v1.4.1/jobvm-linux-amd64.tar.gz"
      sha256 "7e5a03e2272f6aed5746c79ee13dcc81758d031339aa3f8f7abd985b62fff413"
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
