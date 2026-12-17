cask "multifactor" do
  arch arm: "aarch64", intel: "x64"

  version "1.6.1"
  sha256 arm:   "13fcb8291983be42dacd208358f3ad704fd496c6cfbeea2fef28de8044744756",
         intel: "5771c5692e54e225057d8cdfeae51dc796427c4a63b9792b7a079e925f58903d"

  url "https://downloads.multifactor.com/files/#{version}/Multifactor_#{version}_#{arch}.dmg"
  name "Multifactor"
  desc "Share any online account with people and AI agents, just by sending a link"
  homepage "https://multifactor.com/"

  livecheck do
    url "https://downloads.multifactor.com/latest/latest.json"
    strategy :json do |json|
      json["version"]
    end
  end

  auto_updates true
  depends_on macos: :big_sur

  app "Multifactor.app"

  zap trash: [
    "~/Library/Application Support/com.multifactor.app",
    "~/Library/Caches/com.multifactor.app",
    "~/Library/Containers/com.multifactor.app.SafariExtension",
    "~/Library/HTTPStorages/com.multifactor.app",
    "~/Library/Logs/com.multifactor.app",
    "~/Library/Preferences/com.multifactor.app.plist",
    "~/Library/Saved Application State/com.multifactor.app.savedState",
    "~/Library/WebKit/com.multifactor.app",
  ]
end
