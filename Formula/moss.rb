# moss — turn a folder of markdown into a website.
#
# Installs the prebuilt moss CLI: `moss build`, `moss preview` and `moss
# --serve` run fully headless, on both macOS and Linux. The desktop app is
# the separate Casks/moss.rb cask; when it's installed, `moss preview` and
# `moss edit` open it instead of only printing a URL.
class Moss < Formula
  desc "Turn a folder of markdown notes into a website"
  homepage "https://mosspub.com"
  license "MIT"

  if OS.mac?
    url "https://github.com/Symbiosis-Lab/moss/releases/download/v0.15.32/moss-cli-mac"
    sha256 "51ff48574695f2a266099fd29a594765118786e78f124fa4404bb522088af944"
  else
    url "https://github.com/Symbiosis-Lab/moss/releases/download/v0.15.32/moss-cli-linux-x86_64"
    sha256 "38135aada409b9f0cd5c23186a47c1d0589d9948490f1533a851692a13162b5d"

    depends_on arch: :x86_64
  end

  def install
    if OS.mac?
      bin.install "moss-cli-mac" => "moss"
    else
      bin.install "moss-cli-linux-x86_64" => "moss"
    end
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/moss --version")
  end
end
