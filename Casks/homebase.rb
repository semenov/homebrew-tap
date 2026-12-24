cask "homebase" do
  arch arm: "arm64", intel: "amd64"

  version "0.12.0"
  sha256 arm:   "27126e69868efbc15b2c08990f14d48af8231b91b5f36cf3ef7bd61499be0300",
         intel: "1dca8ec4355e38fa1c492f21aabde4525c064da48dba4de2115f8cb28f8662e6"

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
