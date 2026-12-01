# Written by stripebox's release workflow (scripts/homebrew.sh).
# Edits here are replaced on the next release.
class Stripebox < Formula
  desc "Stripe simulator for testing billing without Stripe"
  homepage "https://github.com/libatomic/passport-releases"
  version "0.10.0"

  on_macos do
    on_arm do
      url "https://github.com/libatomic/passport-releases/releases/download/stripebox-v0.10.0/stripebox-0.10.0-darwin-arm64.tar.gz"
      sha256 "378db9c3f3b7e021e4fffb928c737bc6bc10502acbfc21483f590f0f3bfcdf02"
    end
    on_intel do
      url "https://github.com/libatomic/passport-releases/releases/download/stripebox-v0.10.0/stripebox-0.10.0-darwin-amd64.tar.gz"
      sha256 "f1a6dd161581e90eb8a454e11140f0ec7cc10d3adf2f649c02f4538148063feb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/libatomic/passport-releases/releases/download/stripebox-v0.10.0/stripebox-0.10.0-linux-arm64.tar.gz"
      sha256 "71bf5f7d8f759e322fcd0cb4f4f4be7606355002f312ce86c207eae21f2c4d1e"
    end
    on_intel do
      url "https://github.com/libatomic/passport-releases/releases/download/stripebox-v0.10.0/stripebox-0.10.0-linux-amd64.tar.gz"
      sha256 "183ed4feb3108742b0e06e42985bdd6a1bf7086be48e07ccfb35ead058a61197"
    end
  end

  def install
    bin.install "stripebox"
  end

  def caveats
    <<~EOS
      Run the simulator with:
        stripebox --addr :12111

      Then point Stripe clients at http://localhost:12111 (the API is at /v1),
      open the dashboard at http://localhost:12111/, and drive the clock and
      billing settings through http://localhost:12111/_sim/v1.

      Useful flags: --data <file> keeps accounts in SQLite;
      --account name:sk_test_…:pk_test_… makes an account with fixed keys;
      --accept-any-test-key makes one for any sk_test_ key it is given.
      stripebox --help lists the rest.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/stripebox --version")
  end
end
