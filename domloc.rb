class Domloc < Formula
  desc "Local domain routing for developers — zero config HTTPS reverse proxy"
  homepage "https://github.com/wemit/domloc"
  version "0.2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/wemit/domloc/releases/download/v#{version}/domloc-darwin-arm64.tar.gz"
      sha256 "82c6d0584cec5a50ab28108a622eb7af7bac0c81518f17beea929542b66ac6cb"
    else
      url "https://github.com/wemit/domloc/releases/download/v#{version}/domloc-darwin-amd64.tar.gz"
      sha256 "518f143d327e45ab9ef27042f5b6302bd98f4ae065d8a13e9cfc4f989ccc48e6"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/wemit/domloc/releases/download/v#{version}/domloc-linux-arm64.tar.gz"
      sha256 "54d4afb78e8c3289136f20784d5364b1d13aea83bdb49dbe22b4b75465136bf9"
    else
      url "https://github.com/wemit/domloc/releases/download/v#{version}/domloc-linux-amd64.tar.gz"
      sha256 "6a48922d149fb7fc8052000d6b601c007c30895f35bea11fa3e865676fcd4194"
    end
  end

  depends_on "caddy"
  depends_on "dnsmasq"

  def install
    bin.install "domloc"
  end

  def caveats
    <<~EOS
      Run `domloc init` to complete setup.
      This will configure dnsmasq, install a local CA, and start Caddy.
    EOS
  end

  test do
    system "#{bin}/domloc", "--version"
  end
end
