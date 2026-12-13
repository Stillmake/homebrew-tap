cask "overtone" do
  version "1.0.2,44"
  sha256 "3a40fbd0149cd04912d4dae264028ff636a1b67c25413fc9f84dfd7fb0dd9703"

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
