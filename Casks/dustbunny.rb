cask "dustbunny" do
  version "0.1.1"
  sha256 "fceeb5c1ead2481189c397239618bee8bd0335ac1ff80f2d2daedf48dab4856c"

  url "https://github.com/waelabdrabbo/DustBunny/releases/download/v#{version}/DustBunny_#{version}_universal.dmg"
  name "DustBunny"
  desc "Disk usage analyzer and safe cleaner"
  homepage "https://github.com/waelabdrabbo/DustBunny"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: ">= :monterey"

  app "DustBunny.app"

  zap trash: [
    "~/Library/Application Support/DustBunny",
    "~/Library/Application Support/app.dustbunny.desktop",
    "~/Library/Caches/app.dustbunny.desktop",
    "~/Library/HTTPStorages/app.dustbunny.desktop",
    "~/Library/Preferences/app.dustbunny.desktop.plist",
    "~/Library/Saved Application State/app.dustbunny.desktop.savedState",
    "~/Library/WebKit/app.dustbunny.desktop",
  ]
end
