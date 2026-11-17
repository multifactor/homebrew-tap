cask "multifactor" do
  arch arm: "aarch64", intel: "x64"

  version "1.5.2"
  sha256 arm:   "7d5fe22616cbd587382bd722f4fed3283f3d35016679f87202c1e2cc1d22caa8",
         intel: "84fc6f9a02f87bbbfe47315609cfa87c22680ecf13804000928e243d8438739c"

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
