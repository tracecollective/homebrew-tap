class TraceCollector < Formula
  desc "Offline-first CLI for preparing, redacting, reviewing, and donating coding-agent traces"
  homepage "https://tracecollective.org"
  version "0.1.1"
  license "MIT"

  depends_on "gitleaks"

  on_macos do
    on_arm do
      url "https://github.com/tracecollective/trace-collector/releases/download/v0.1.1/trace-collector-v0.1.1-aarch64-apple-darwin.tar.gz"
      sha256 "c21df825087fee9f0f3327d925833ac2b781e8518a19ae58cadae5329ba6c351"
    end
    on_intel do
      url "https://github.com/tracecollective/trace-collector/releases/download/v0.1.1/trace-collector-v0.1.1-x86_64-apple-darwin.tar.gz"
      sha256 "0a670d6b3bf4bb382a521c42b68a7321aca699605bbc7899de87c733d4cb03d7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tracecollective/trace-collector/releases/download/v0.1.1/trace-collector-v0.1.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "3fe1a330b42679fc04e11111df991255e38948d3f9672062f63ce17e11cf13b9"
    end
    on_intel do
      url "https://github.com/tracecollective/trace-collector/releases/download/v0.1.1/trace-collector-v0.1.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f4263001f387780ca7f273bc8b551448e9c3c8b610630d154bdfd3dce307ac72"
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
