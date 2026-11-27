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
    url "https://github.com/Symbiosis-Lab/moss/releases/download/v0.15.29/moss-cli-mac"
    sha256 "832a7ec2da1d29433751397a9a24009c48fbbbf8486db6cdf106421ab639c888"
  else
    url "https://github.com/Symbiosis-Lab/moss/releases/download/v0.15.29/moss-cli-linux-x86_64"
    sha256 "99b57ae9a49c96b7e6195a1b7d3241015397eb487f6e755f50ba8cb2f674ea51"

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
