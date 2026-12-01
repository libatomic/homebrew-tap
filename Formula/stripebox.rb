# Written by stripebox's release workflow (scripts/homebrew.sh).
# Edits here are replaced on the next release.
class Stripebox < Formula
  desc "Stripe simulator for testing billing without Stripe"
  homepage "https://github.com/libatomic/passport-releases"
  version "0.5.0"

  on_macos do
    on_arm do
      url "https://github.com/libatomic/passport-releases/releases/download/stripebox-v0.5.0/stripebox-0.5.0-darwin-arm64.tar.gz"
      sha256 "0b30cc070dc3dc2c2cc5bf7b4cf1de7d954c27e2e00cfa8256884ac54a2d676a"
    end
    on_intel do
      url "https://github.com/libatomic/passport-releases/releases/download/stripebox-v0.5.0/stripebox-0.5.0-darwin-amd64.tar.gz"
      sha256 "df80c1d340c1bebb96ccc2f9cccdfd660c6412be543786f03f0d492af66a2bcb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/libatomic/passport-releases/releases/download/stripebox-v0.5.0/stripebox-0.5.0-linux-arm64.tar.gz"
      sha256 "7205babe80dd4aa879a6a6bc272e2608676ecc4f82747b97e5a7b950945deb02"
    end
    on_intel do
      url "https://github.com/libatomic/passport-releases/releases/download/stripebox-v0.5.0/stripebox-0.5.0-linux-amd64.tar.gz"
      sha256 "26897ae7b1223ae7cf0062a0e1cea99588ab59ef8a9c0e22b91767aab6bc6c44"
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
