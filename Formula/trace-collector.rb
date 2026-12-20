class TraceCollector < Formula
  desc "Offline-first CLI for preparing, redacting, reviewing, and donating coding-agent traces"
  homepage "https://tracecollective.org"
  version "0.1.3"
  license "MIT"

  depends_on "gitleaks"

  on_macos do
    on_arm do
      url "https://github.com/tracecollective/trace-collector/releases/download/v0.1.3/trace-collector-v0.1.3-aarch64-apple-darwin.tar.gz"
      sha256 "c219f7c65a135d3b581155d96ab6de6e60a3d0048f4beba709f316842c39d7da"
    end
    on_intel do
      url "https://github.com/tracecollective/trace-collector/releases/download/v0.1.3/trace-collector-v0.1.3-x86_64-apple-darwin.tar.gz"
      sha256 "0a08e4b2e4ee96b036cebe568bc70dfca13f4c2acc13ad6d45777703c6aabe97"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tracecollective/trace-collector/releases/download/v0.1.3/trace-collector-v0.1.3-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "98d0f5f2b72f6a94c50c12ff66ab5bc6c8ce679c1885c298a7951af08cdb22e8"
    end
    on_intel do
      url "https://github.com/tracecollective/trace-collector/releases/download/v0.1.3/trace-collector-v0.1.3-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "41b8d53b35839b57dc681a03daa502032e131b300925c9952bfbef5c0a90d43e"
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
