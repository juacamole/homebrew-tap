# Rendered by .github/workflows/publish.yml with envsubst and pushed to
# <owner>/homebrew-tap. Do not edit the copy in the tap by hand; edit this.
class Tapioca < Formula
  desc "Agentic coding TUI for local and hosted LLMs"
  homepage "https://github.com/juacamole/tapioca"
  version "1.0.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/juacamole/tapioca/releases/download/v1.0.0/tapioca-v1.0.0-darwin-arm64.tar.gz"
      sha256 "0ab79af367f7ab7653dacf766c7a4838c44edc54cfe40e450fbc8f7476ea829e"
    end
    on_intel do
      url "https://github.com/juacamole/tapioca/releases/download/v1.0.0/tapioca-v1.0.0-darwin-amd64.tar.gz"
      sha256 "ffbe2b81ed42a3c3f4f4dfa777587e0a8a6c3e1abc74fce2a4cac00b93f73d53"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/juacamole/tapioca/releases/download/v1.0.0/tapioca-v1.0.0-linux-arm64.tar.gz"
      sha256 "31c8c4cefe674760ce89e2c204991b150522ec963ca831a249e14d576d40b45f"
    end
    on_intel do
      url "https://github.com/juacamole/tapioca/releases/download/v1.0.0/tapioca-v1.0.0-linux-amd64.tar.gz"
      sha256 "fd153d7e731336b21aab7d9622cbb4e445661e92584fe814e41b8253448d904c"
    end
  end

  def install
    # Homebrew strips a single top-level directory when it stages the archive,
    # and these tarballs have one. Finding it anyway means a change to the
    # archive layout fails loudly here instead of installing nothing.
    root = Dir["tapioca-*"].find { |d| File.directory?(d) } || "."
    # Both names ship: Shopify's tapioca gem claims the first one too.
    bin.install "#{root}/tapioca"
    bin.install "#{root}/tapio"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tapioca --version")
    assert_match version.to_s, shell_output("#{bin}/tapio --version")
  end
end
