cask "overtone" do
  version "1.0.0,1"
  sha256 "439ca200db9f672b2f556161ad9a007b62bad7891e2008c1b12a77f7afc7c336"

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
