cask "lumzel" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.5.0"
  sha256 arm:   "93e89530dab1dba06e76e18dc61f4c2aa11d866956d46bf2066bfd4ac1a9bf8c",
         intel: "29944e1f0c784cefa788e74b8379466a4082206298f28d686aa5c632080fb7c1"

  url "https://dl.lumzel.app/releases/v#{version}/Lumzel-macos-#{arch}.dmg"
  name "Lumzel"
  desc "Local-first visual agent workbench"
  homepage "https://lumzel.app/"

  livecheck do
    url "https://dl.lumzel.app/latest.json"
    strategy :json do |json|
      json["version"]
    end
  end

  auto_updates true
  depends_on macos: ">= :sonoma"

  app "Lumzel.app"

  zap trash: [
    "~/.lumzel",
    "~/Library/Application Support/com.bytevela.lumzel",
    "~/Library/Caches/com.bytevela.lumzel",
    "~/Library/Logs/com.bytevela.lumzel",
    "~/Library/Preferences/com.bytevela.lumzel.plist",
    "~/Library/Saved Application State/com.bytevela.lumzel.savedState",
    "~/Library/WebKit/com.bytevela.lumzel",
  ]
end
