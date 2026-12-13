cask "overtone" do
  version "1.0.1,1"
  sha256 "e33a8b0d4e6e41ce2573ef1b6975b163ea0ed9e5fca11404595e2cf0fd1de17c"

  url "https://github.com/Stillmake/releases/releases/download/overtone-#{version.csv.first}-#{version.csv.second}/Overtone.dmg"
  name "Overtone"
  desc "On-device speech-to-text"
  homepage "https://github.com/Stillmake/Overtune"

  livecheck do
    url "https://raw.githubusercontent.com/Stillmake/releases/main/overtone/version.json"
    strategy :json do |json|
      json.map { |release| "#{release["version"]},#{release["build"]}" }
    end
  end

  depends_on macos: :tahoe

  app "Overtone.app"

  zap trash: [
    "~/Library/Application Support/com.stillmake.overtone",
    "~/Library/Caches/com.stillmake.overtone",
    "~/Library/HTTPStorages/com.stillmake.overtone",
    "~/Library/Preferences/com.stillmake.overtone.plist",
    "~/Library/Saved Application State/com.stillmake.overtone.savedState",
  ]
end
