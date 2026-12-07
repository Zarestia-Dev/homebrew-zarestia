# AUTO-GENERATED FILE. DO NOT EDIT!
cask "rclone-manager@0.3.8" do
  version "0.3.8"

  on_arm do
    sha256 "20c26d3d8849f89dc931ba71ba806f1c2353b934bd49ac91a34f1a4a03aab087"

    url "https://github.com/Zarestia-Dev/rclone-manager/releases/download/v#{version}/rclone-manager-#{version}-macos-arm64.dmg"
  end
  on_intel do
    sha256 "40dee840a71c72e6092cadabc48ad72efc2e08e7b460e880d53291f426e75bea"

    url "https://github.com/Zarestia-Dev/rclone-manager/releases/download/v#{version}/rclone-manager-#{version}-macos-x64.dmg"
  end

  name "RClone Manager"
  desc "GUI for rclone built with Angular and Tauri"
  homepage "https://github.com/Zarestia-Dev/rclone-manager"

  depends_on macos: :ventura # macOS 13

  app "RClone Manager.app"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-rd", "com.apple.quarantine", "{{appdir}}/RClone Manager.app"]
  end

  uninstall launchctl: "RClone Manager",
            quit:      [
              "com.rclone.manager",
              "io.github.zarestia_dev.rclone-manager",
            ]

  zap trash: [
    "~/Library/Application Support/com.rclone.manager",
    "~/Library/Application Support/CrashReporter/rclone-manager_*.plist",
    "~/Library/Application Support/io.github.zarestia_dev.rclone-manager",
    "~/Library/Caches/com.rclone.manager",
    "~/Library/Caches/io.github.zarestia_dev.rclone-manager",
    "~/Library/LaunchAgents/RClone Manager.plist",
    "~/Library/Logs/com.rclone.manager",
    "~/Library/Preferences/com.rclone.manager.plist",
    "~/Library/Preferences/io.github.zarestia_dev.rclone-manager.plist",
    "~/Library/Saved Application State/com.rclone.manager.savedState",
    "~/Library/Saved Application State/io.github.zarestia_dev.rclone-manager.savedState",
    "~/Library/WebKit/com.rclone.manager",
  ]
end
