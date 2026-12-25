class Pint < Formula
  desc "One command for Homebrew and MacPorts"
  homepage "https://github.com/GAMER-H2/pint"
  url "https://github.com/GAMER-H2/pint/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "8e926d15f183617c44e3d4a536174571f04cd8703ec13212d0f68698aa87506a"
  license "MIT"

  depends_on "go" => :build
  depends_on macos: :ventura

  def install
    system "go", "build", *std_go_args
    generate_completions_from_executable(bin/"pint", "completion")
  end

  def caveats
    <<~EOS
      homebrew/core has an unrelated formula that is also called pint. Use the full
      name for this one: brew install gamer-h2/tap/pint
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pint --version")
    assert_match "one front end for Homebrew and MacPorts", shell_output("#{bin}/pint help")
  end
end
