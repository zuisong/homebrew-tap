cask "rebased" do
  version "1.1.26"

  on_macos do
    arch arm: "-aarch64"

    sha256 arm:   "155e8ebfe86646345c4e524abb7467da9e7dfa9de44f328b8ffc37bf04ab8615",
           intel: "7c705233e7b4bc703c2aebf013baf75e5eb827b8d195256d79b946fe35232ac6"

    url "https://github.com/DetachHead/rebased/releases/download/#{version}/rebased#{arch}.dmg"
  end

  name "Rebased"
  desc "Git client based on the IntelliJ platform"
  homepage "https://github.com/DetachHead/rebased"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :macos

  app "Rebased.app"
  shimscript = "#{staged_path}/rebased.wrapper.sh"
  binary shimscript, target: "rebased"

  preflight_steps do
    write_file "rebased.wrapper.sh", <<~EOS
      #!/bin/sh
      open -na "{{appdir}}/Rebased.app" --args "$@"
    EOS
    set_permissions "rebased.wrapper.sh", "0755"
  end

  postflight_steps do
    run "xattr",
        args: ["-rd", "com.apple.quarantine", "{{appdir}}/Rebased.app"]
  end

  uninstall quit: "io.github.detachhead.rebased"

  zap trash: [
    "~/Library/Application Support/detachhead",
    "~/Library/Caches/detachhead",
    "~/Library/Logs/detachhead",
    "~/Library/Preferences/io.github.detachhead.rebased.plist",
    "~/Library/Saved Application State/io.github.detachhead.rebased.savedState",
  ]
end
