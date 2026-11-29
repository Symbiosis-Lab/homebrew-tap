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
    url "https://github.com/Symbiosis-Lab/moss/releases/download/v0.15.30/moss-cli-mac"
    sha256 "35cc7784bc2a82fea4ef7c87a5fc60d2da9a60c479bcc7a9e5f86045e8e4ea8b"
  else
    url "https://github.com/Symbiosis-Lab/moss/releases/download/v0.15.30/moss-cli-linux-x86_64"
    sha256 "bd485290c42e7745177546ab44f4a67007682e98d6c311528598de1eed18d1c1"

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
