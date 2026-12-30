class Glide < Formula
  desc "Voice assistant: talk to your computer and your agent does the work"
  homepage "https://siddhant-kashyap.github.io/Heimdall/"
  version "0.1.0"
  license "MIT"

  on_arm do
    url "https://github.com/Siddhant-Kashyap/Heimdall/releases/download/v0.1.0/glide-v0.1.0-aarch64-apple-darwin.tar.gz"
    sha256 "efe8910ccbb94e0c7dc405b1d472f743e39f22a9e4d20650abaabe1a1bf9ed2b"
  end
  on_intel do
    url "https://github.com/Siddhant-Kashyap/Heimdall/releases/download/v0.1.0/glide-v0.1.0-x86_64-apple-darwin.tar.gz"
    sha256 "e29f6768584aaec1ccdb7d6d02ec3f748f2b5d83f63e4ee617176fa1f04143dc"
  end

  depends_on :macos

  def install
    bin.install "glide"
  end

  service do
    run [opt_bin/"glide", "daemon"]
    keep_alive successful_exit: false
    process_type :interactive
    log_path var/"log/glide.log"
    error_log_path var/"log/glide.log"
  end

  def caveats
    <<~EOS
      Set Glide up (speech models, and the agent that does the work):
        glide setup
      Then start it now and at every login:
        brew services start glide
      Press Option+Space to talk. macOS asks once to let Glide use the microphone,
      Accessibility (to click and type) and Screen Recording (to see the screen).
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/glide --version")
  end
end
