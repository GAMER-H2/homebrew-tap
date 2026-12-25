class Pintpour < Formula
  desc "Menu bar app that keeps Homebrew and MacPorts up to date using pint"
  homepage "https://github.com/GAMER-H2/PintPour"
  url "https://github.com/GAMER-H2/PintPour/archive/refs/tags/v0.1.2.tar.gz"
  sha256 "dffc26d7b0f35c4fbdd6e6448bf7514a0d07d772cddb0b396c58c7c3cdb2a4e2"
  license "MIT"

  depends_on "gamer-h2/tap/pint"
  depends_on macos: :sonoma

  # Not a cask: the app is not notarised by Apple, so macOS would block a
  # ready-made copy. One built here is fine.
  def install
    system "./build.sh"
    prefix.install "build/PintPour.app"
    # Homebrew cannot write to /Applications, where macOS looks for apps.
    (bin/"pintpour").write <<~SH
      #!/bin/sh
      # Puts PintPour in Applications and opens it. --remove takes it out again.
      from="#{opt_prefix}/PintPour.app"
      app=/Applications/PintPour.app
      case "$1" in
        "") ;;
        --remove)
          /usr/bin/pkill -x PintPour
          rm -rf "$app" && echo "Removed $app. Now run: brew uninstall pintpour"
          exit ;;
        *) echo "usage: pintpour [--remove]" >&2; exit 2 ;;
      esac
      if ! /usr/bin/cmp -s "$from/Contents/Info.plist" "$app/Contents/Info.plist"; then
        /usr/bin/pkill -x PintPour && sleep 1
        rm -rf "$app" && /usr/bin/ditto "$from" "$app" || exit 1
        echo "PintPour is now in Applications."
      fi
      exec /usr/bin/open "$app"
    SH
  end

  def caveats
    <<~EOS
      Run this once to put PintPour in Applications and open it:
        pintpour
      It starts at login from then on, which you can turn off in its Options.

      Before uninstalling, run: pintpour --remove
    EOS
  end

  test do
    app = prefix/"PintPour.app"
    system "/usr/bin/codesign", "--verify", "--deep", "--strict", app
    info = "#{app}/Contents/Info.plist"
    assert_match "usage", shell_output("#{bin}/pintpour --help 2>&1", 2)
    assert_equal version.to_s, shell_output("/usr/bin/plutil -extract CFBundleShortVersionString raw #{info}").strip
  end
end
