cask "homebase" do
  arch arm: "arm64", intel: "amd64"

  version "0.8.0"
  sha256 arm:   "8f4cc091d1b8d906b9e5abd1a6cf1a751bd343969dedf3bd1a68ce3df4c3aab5",
         intel: "7547c4152840db2f3a018ffafb18652862a480ce669c81e692cc47a58c576346"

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
