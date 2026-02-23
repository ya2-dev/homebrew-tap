cask "superwhisperfree" do
  version "1.0.0"
  sha256 "149f3a756164629b0b94c35b3bfa1d15fbc8b54d594b30ffcb4b0a97a7f6388a"

  url "https://github.com/ya2-dev/superwhisperfree/releases/download/v#{version}/Superwhisperfree-v1.0.tar.gz"
  name "Superwhisperfree"
  desc "Free local speech-to-text dictation app for macOS"
  homepage "https://github.com/ya2-dev/superwhisperfree"

  app "Superwhisperfree.app"

  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-cr", "#{appdir}/Superwhisperfree.app"],
                   sudo: false
  end

  zap trash: [
    "~/Library/Application Support/Superwhisperfree",
    "~/Library/Preferences/com.superwhisperfree.app.plist",
  ]
end
