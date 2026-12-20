cask "homebase" do
  arch arm: "arm64", intel: "amd64"

  version "0.11.0"
  sha256 arm:   "1ac2150d5df14625cc905a6c94af4e6686d31f603abb424d85afd4ff1f9b42ae",
         intel: "d1ba8542a4b2bb63a9f4a4da3a08e62a2859170dbb4e87e6c472223942705513"

  url "https://github.com/semenov/homebase/releases/download/v#{version}/homebase_darwin_#{arch}.tar.gz"
  name "homebase"
  desc "Dev servers on your Mac and deploys to your own server, with real URLs"
  homepage "https://github.com/semenov/homebase"

  binary "homebase"

  # the binary is not notarized; allow it to run without a Gatekeeper prompt
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{staged_path}}/homebase"], must_succeed: false
  end
end
