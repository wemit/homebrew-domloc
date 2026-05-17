class Domloc < Formula
  desc "Local domain routing for developers — zero config HTTPS reverse proxy"
  homepage "https://github.com/wemit/domloc"
  version "0.2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/wemit/domloc/releases/download/v#{version}/domloc-darwin-arm64.tar.gz"
      sha256 "db312dc5c7b1f0c1886e209ed6eb1ad65861577eaa95cf4257594ff4e5f42e64"
    else
      url "https://github.com/wemit/domloc/releases/download/v#{version}/domloc-darwin-amd64.tar.gz"
      sha256 "fae6aa08010705829e4d560c14a23151d6a2d0f288f88e7e9ffa9b5f7bb104b5"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/wemit/domloc/releases/download/v#{version}/domloc-linux-arm64.tar.gz"
      sha256 "f2818bafa0b5d901745d751469622e843c5b3b6db8285c25b2684cc637bb8387"
    else
      url "https://github.com/wemit/domloc/releases/download/v#{version}/domloc-linux-amd64.tar.gz"
      sha256 "25f832c7a43b973ff878b08e42a72eeb8172abda3be096b0b8399046b228a137"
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
