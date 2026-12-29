class Moorse < Formula
  desc "Single-screen dashboard for self-hosted containers, services and machine vitals"
  homepage "https://github.com/traeok/moorse"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/traeok/moorse/releases/download/v#{version}/moorse-v#{version}-darwin-arm64.tar.gz"
      sha256 "ab92c009dd5c8a14f18fcf48548bbfae3efeaf0c2fa4fa9f5fa58380c52300cb"
    end

    on_intel do
      url "https://github.com/traeok/moorse/releases/download/v#{version}/moorse-v#{version}-darwin-x64.tar.gz"
      sha256 "a49dbc44c3ea48ecb8bdd5d5d53a59e3d7ef967a5ccb447cd234cd14cb43afc0"
    end
  end

  def install
    bin.install "moorse"
  end

  def post_install
    (etc/"moorse").mkpath
    (var/"log/moorse").mkpath
  end

  service do
    run [opt_bin/"moorse"]
    keep_alive true
    working_dir etc/"moorse"
    environment_variables NODE_ENV: "production",
                          MOORSE_HOST: "127.0.0.1",
                          MOORSE_CONFIG: etc/"moorse/moorse.yaml"
    log_path var/"log/moorse/moorse.log"
    error_log_path var/"log/moorse/moorse.log"
  end

  def caveats
    <<~EOS
      Start moorse and keep it running from login:
        brew services start moorse

      Config goes in #{etc}/moorse/moorse.yaml and secrets in #{etc}/moorse/.env.
      For CPU temperature and GPU metrics on Apple Silicon:
        brew install macmon
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/moorse --version")
  end
end
