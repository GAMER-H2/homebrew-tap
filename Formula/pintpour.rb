class Pintpour < Formula
  desc "Menu bar app that keeps Homebrew and MacPorts up to date using pint"
  homepage "https://github.com/GAMER-H2/PintPour"
  url "https://github.com/GAMER-H2/PintPour/archive/refs/tags/v0.1.1.tar.gz"
  sha256 "bae970f31ef9e4666802fcfb886e2f1a2afbcdc9375445c412c3999c43b232bf"
  license "MIT"

  depends_on "gamer-h2/tap/pint"
  depends_on macos: :sonoma

  # Built here rather than downloaded as a cask: it is not notarised by Apple,
  # so macOS would block a ready-made copy.
  def install
    system "./build.sh"
    prefix.install "build/PintPour.app"
    (bin/"pintpour").write <<~SH
      #!/bin/sh
      exec /usr/bin/open "#{opt_prefix}/PintPour.app"
    SH
  end

  def caveats
    <<~EOS
      Start PintPour with: pintpour
      It then starts at login, which you can turn off in its Options.

      Before uninstalling, turn off Start at Login and quit it.
    EOS
  end

  test do
    app = prefix/"PintPour.app"
    system "/usr/bin/codesign", "--verify", "--deep", "--strict", app
    info = "#{app}/Contents/Info.plist"
    assert_equal version.to_s, shell_output("/usr/bin/plutil -extract CFBundleShortVersionString raw #{info}").strip
  end
end
