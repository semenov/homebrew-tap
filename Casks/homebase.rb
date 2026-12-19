cask "homebase" do
  arch arm: "arm64", intel: "amd64"

  version "0.10.0"
  sha256 arm:   "fa17f29c74306105cd2fed4b4bc0742f162a2aed06cf233fdb8e95b22fe6f179",
         intel: "d07ec05cab45725dd7d5e420f59477f91e41d6465f3d74d1b0f0039ce757623a"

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
