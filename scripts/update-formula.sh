#!/usr/bin/env bash
# Update Formula/jobvm.rb to match a published JobVM/cli release.
# Usage: ./scripts/update-formula.sh VERSION
# It needs cosign: the script checks the signature of SHA256SUMS first.
set -euo pipefail

if [[ $# -ne 1 ]]; then
  echo "usage: $0 VERSION" >&2
  exit 2
fi

raw_version="$1"
version="${raw_version#v}"
if [[ ! "${version}" =~ ^[0-9]+\.[0-9]+\.[0-9]+([.-][0-9A-Za-z.-]+)?$ ]]; then
  echo "error: invalid version '${raw_version}'" >&2
  exit 2
fi

repo_root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
base_url="https://github.com/JobVM/cli/releases/download/v${version}"

tmp_dir="$(mktemp -d)"
trap 'rm -rf "${tmp_dir}"' EXIT

sums_file="${tmp_dir}/SHA256SUMS"
curl --fail --location --silent --show-error --output "${sums_file}" "${base_url}/SHA256SUMS"

# The release workflow of JobVM/cli signs SHA256SUMS at the tag.
bundle_file="${sums_file}.sigstore.json"
curl --fail --location --silent --show-error --output "${bundle_file}" "${base_url}/SHA256SUMS.sigstore.json"
cosign verify-blob --bundle "${bundle_file}" \
  --certificate-identity "https://github.com/JobVM/cli/.github/workflows/release.yml@refs/tags/v${version}" \
  --certificate-oidc-issuer https://token.actions.githubusercontent.com \
  "${sums_file}"

sha_for() {
  local asset="$1"
  local match
  match="$(awk -v name="${asset}" '$2 == name { print $1 }' "${sums_file}")"
  if [[ -z "${match}" ]]; then
    echo "error: missing checksum for ${asset} in SHA256SUMS" >&2
    exit 1
  fi
  if [[ ! "${match}" =~ ^[0-9a-f]{64}$ ]]; then
    echo "error: invalid sha256 '${match}' for ${asset}" >&2
    exit 1
  fi
  printf '%s' "${match}"
}

darwin_arm64_sha="$(sha_for "jobvm-darwin-arm64.tar.gz")"
darwin_amd64_sha="$(sha_for "jobvm-darwin-amd64.tar.gz")"
linux_arm64_sha="$(sha_for "jobvm-linux-arm64.tar.gz")"
linux_amd64_sha="$(sha_for "jobvm-linux-amd64.tar.gz")"

cat > "${repo_root}/Formula/jobvm.rb" <<EOF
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
      url "https://github.com/JobVM/cli/releases/download/v${version}/jobvm-darwin-arm64.tar.gz"
      sha256 "${darwin_arm64_sha}"
    end
    on_intel do
      url "https://github.com/JobVM/cli/releases/download/v${version}/jobvm-darwin-amd64.tar.gz"
      sha256 "${darwin_amd64_sha}"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/JobVM/cli/releases/download/v${version}/jobvm-linux-arm64.tar.gz"
      sha256 "${linux_arm64_sha}"
    end
    on_intel do
      url "https://github.com/JobVM/cli/releases/download/v${version}/jobvm-linux-amd64.tar.gz"
      sha256 "${linux_amd64_sha}"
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
EOF

echo "Updated Formula/jobvm.rb to v${version}"
