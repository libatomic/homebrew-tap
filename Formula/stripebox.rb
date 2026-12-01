# Written by stripebox's release workflow (scripts/homebrew.sh).
# Edits here are replaced on the next release.
class Stripebox < Formula
  desc "Stripe simulator for testing billing without Stripe"
  homepage "https://github.com/libatomic/passport-releases"
  version "0.9.1"

  on_macos do
    on_arm do
      url "https://github.com/libatomic/passport-releases/releases/download/stripebox-v0.9.1/stripebox-0.9.1-darwin-arm64.tar.gz"
      sha256 "e304d30a5682ec2eb9a4b695a646e60959703e8808c9d641e033465e6405eee7"
    end
    on_intel do
      url "https://github.com/libatomic/passport-releases/releases/download/stripebox-v0.9.1/stripebox-0.9.1-darwin-amd64.tar.gz"
      sha256 "a87c9edf97ccc6fd092bf952ea4ba3289e1ce2bced32817d7133bdc979d7a55e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/libatomic/passport-releases/releases/download/stripebox-v0.9.1/stripebox-0.9.1-linux-arm64.tar.gz"
      sha256 "232084889a1c59179e4b2ebf2429475c4a69caef7ac5ced2e9886488b7741583"
    end
    on_intel do
      url "https://github.com/libatomic/passport-releases/releases/download/stripebox-v0.9.1/stripebox-0.9.1-linux-amd64.tar.gz"
      sha256 "91b15bb0c80edf5f3df13c87c10ac28cfea8ee283a54b44ecb4f9e62802d9afc"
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
