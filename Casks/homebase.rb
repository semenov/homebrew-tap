cask "homebase" do
  arch arm: "arm64", intel: "amd64"

  version "0.9.0"
  sha256 arm:   "02ef77389fb84d8ee1d3c55608f9e54fef5f0998f135027706a354da9d28f0d9",
         intel: "38f218f157a2b66b2445f0cec640d7bc2826033901bad99aa5993f979e934fb2"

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
