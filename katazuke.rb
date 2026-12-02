class Katazuke < Formula
  desc "Developer workspace maintenance tool for tidying up git repositories"
  homepage "https://github.com/agrahamlincoln/katazuke"
  version "1.1.0"

  if OS.mac?
    url "https://github.com/agrahamlincoln/katazuke/releases/download/v1.1.0/katazuke-1.1.0-darwin-arm64.tar.gz"
    sha256 "014203048d3f116a154fe97c06477ab51472cd8afbff5aa01fe0b83b628df7c8"
  elsif OS.linux?
    url "https://github.com/agrahamlincoln/katazuke/releases/download/v1.1.0/katazuke-1.1.0-linux-amd64.tar.gz"
    sha256 "c32c39702ea673533a310f3c5c33bfbe28af83e5cbf9ff2f511ef8b869eb987b"
  end

  def install
    if OS.mac?
      bin.install "katazuke-darwin-arm64" => "katazuke"
    elsif OS.linux?
      bin.install "katazuke-linux-amd64" => "katazuke"
    end
  end

  test do
    system "#{bin}/katazuke", "--version"
  end
end
