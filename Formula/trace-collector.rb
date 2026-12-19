class TraceCollector < Formula
  desc "Offline-first CLI for preparing, redacting, reviewing, and donating coding-agent traces"
  homepage "https://tracecollective.org"
  version "0.1.0"
  license "MIT"

  depends_on "gitleaks"

  on_macos do
    on_arm do
      url "https://github.com/tracecollective/trace-collector/releases/download/v0.1.0/trace-collector-v0.1.0-aarch64-apple-darwin.tar.gz"
      sha256 "d1fdab000e2fb8db2540ba34dec1fc9dc607f38b92b046b48f4ffde8d32e13e4"
    end
    on_intel do
      url "https://github.com/tracecollective/trace-collector/releases/download/v0.1.0/trace-collector-v0.1.0-x86_64-apple-darwin.tar.gz"
      sha256 "bed1d839db54015f59d4b60e38b20997cff2cb151b5a2583991704bcaa0ac9cd"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tracecollective/trace-collector/releases/download/v0.1.0/trace-collector-v0.1.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "4df77acf7d5a02e5cd62e37553425fce91f65745da50134cd002c48f50394439"
    end
    on_intel do
      url "https://github.com/tracecollective/trace-collector/releases/download/v0.1.0/trace-collector-v0.1.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "52078212aa7678a2e0bf88c57d25408bc437506e402658e89b65c595a9e9758f"
    end
  end

  def install
    bin.install "trace-collector"
  end

  def caveats
    <<~EOS
      Run `trace-collector doctor` to verify Gitleaks, CPU SIMD tier, and offline PII model weights.
      Place `nekomimi-llc/egemma-pii-secrets` weights in:
        ~/.cache/trace-collective/egemma-pii-secrets
      or pass `--model-dir` / set `TRACE_COLLECTOR_MODEL_DIR`.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/trace-collector --version")
  end
end
