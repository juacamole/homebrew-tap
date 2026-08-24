# Rendered by .github/workflows/publish.yml with envsubst and pushed to
# <owner>/homebrew-tap. Do not edit the copy in the tap by hand; edit this.
class Tapioca < Formula
  desc "Agentic coding TUI for local and hosted LLMs"
  homepage "https://github.com/juacamole/tapioca"
  version "1.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/juacamole/tapioca/releases/download/v1.2.0/tapioca-v1.2.0-darwin-arm64.tar.gz"
      sha256 "7c2a060b152d4679735a1f2484758410b9df43e2f9855f5792177b832f6d1331"
    end
    on_intel do
      url "https://github.com/juacamole/tapioca/releases/download/v1.2.0/tapioca-v1.2.0-darwin-amd64.tar.gz"
      sha256 "eb46f27e3c99c7f37e429a624d2771fa3d9c529db0587dee46ef7b3f6bcc8542"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/juacamole/tapioca/releases/download/v1.2.0/tapioca-v1.2.0-linux-arm64.tar.gz"
      sha256 "e8ceed9a437444fc8903af00e212cfe42be1a4f1618d3a62aa318b2cf9b528d3"
    end
    on_intel do
      url "https://github.com/juacamole/tapioca/releases/download/v1.2.0/tapioca-v1.2.0-linux-amd64.tar.gz"
      sha256 "ea527e4c67b09bc1f458c9def299385bb2eedef9f65dffd9baf451acd719e02e"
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
