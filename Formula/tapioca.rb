# Rendered by .github/workflows/publish.yml with envsubst and pushed to
# <owner>/homebrew-tap. Do not edit the copy in the tap by hand; edit this.
class Tapioca < Formula
  desc "Agentic coding TUI for local and hosted LLMs"
  homepage "https://github.com/juacamole/tapioca"
  version "1.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/juacamole/tapioca/releases/download/v1.1.0/tapioca-v1.1.0-darwin-arm64.tar.gz"
      sha256 "15680ff6ae99de3f0b5382f75e8773483046b3be0219cb64bb876abd45a3b1ce"
    end
    on_intel do
      url "https://github.com/juacamole/tapioca/releases/download/v1.1.0/tapioca-v1.1.0-darwin-amd64.tar.gz"
      sha256 "78395ddfed4709387f8ddd6c0b0821426a46deb75b445448723be970490ace57"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/juacamole/tapioca/releases/download/v1.1.0/tapioca-v1.1.0-linux-arm64.tar.gz"
      sha256 "01a43af38f8b24c78c8cbfa740407516358fb61de9d1a7dd98f11e87e98818f7"
    end
    on_intel do
      url "https://github.com/juacamole/tapioca/releases/download/v1.1.0/tapioca-v1.1.0-linux-amd64.tar.gz"
      sha256 "8429050660935d1234a385c684859215b90f0848ba6f12725ec041df2035417e"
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
