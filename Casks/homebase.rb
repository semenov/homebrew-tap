cask "homebase" do
  arch arm: "arm64", intel: "amd64"

  version "0.13.0"
  sha256 arm:   "250917c8ab42d7885dba1924bb2abcb1d3199dd90d636b9de60af60506ffda2f",
         intel: "68bfa6006b9ecc22abb21a25eb8c4b077bbfd9936726bae0bc5f339096fd91c0"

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
