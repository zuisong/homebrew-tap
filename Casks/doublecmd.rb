cask "doublecmd" do
  arch arm: "aarch64", intel: "x86_64"

  version "1.2.13"
  sha256 arm:   "47eb3a7d510c575017bfbac64d34b6296fee9a7f203d558b3c5a75ca33885648",
         intel: "7f92322755443f1256782916bc010ab04137aa5e68b29c7dc3840e8829b4368e"

  url "https://github.com/doublecmd/doublecmd/releases/download/v#{version}/doublecmd-#{version}.cocoa.#{arch}.dmg"
  name "Double Commander"
  desc "File manager with two panels"
  homepage "https://doublecmd.sourceforge.io/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :macos

  app "Double Commander.app"

  # Upstream ships an ad-hoc signature, so Gatekeeper rejects the quarantined app
  postflight_steps do
    run "/usr/bin/xattr", args: ["-cr", "{{appdir}}/Double Commander.app"]
  end

  zap trash: "~/Library/Caches/doublecmd"
end
