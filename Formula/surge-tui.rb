class SurgeTui < Formula
  desc "Terminal user interface for macOS Surge proxy management"
  homepage "https://github.com/keyp-dev/surge-cli"
  url "https://github.com/keyp-dev/surge-cli/archive/refs/tags/v0.1.1.tar.gz"
  sha256 "cdba3de7fe536f985ff92799ea7ea62d7f2e87fb303c5bcc69cb8a27bbf3a87c"
  license "MIT"
  head "https://github.com/keyp-dev/surge-cli.git", branch: "main"

  depends_on "rust" => :build

  def install
    # Build with English as default
    system "cargo", "install", *std_cargo_args
  end

  def caveats
    <<~EOS
      surge-tui requires Surge to be running with HTTP API enabled.

      Add to your Surge configuration:
        [General]
        http-api = your-secret-key@127.0.0.1:6171

      Then configure surge-tui:
        export SURGE_HTTP_API_KEY="your-secret-key"

      Or create ~/.config/surge-tui/surge-tui.toml:
        [surge]
        http_api_host = "127.0.0.1"
        http_api_port = 6171
        http_api_key = "your-secret-key"
    EOS
  end

  test do
    assert_match "surge-tui", shell_output("#{bin}/surge-tui --version")
  end
end
