cask "agent-sweeper" do
  version "1.1.1"
  sha256 "bbce2c262dbd14f3029c686a79ef40e5b0af338690e28df763c173ee1ea1394e"

  url "https://github.com/chindnguyen/agent-sweeper/releases/download/v#{version}/AgentSweeper-#{version}.dmg"
  name "Agent Sweeper"
  desc "Finds and safely cleans what AI coding agents leave behind"
  homepage "https://sweeper.chind.app/"

  auto_updates true
  depends_on macos: :ventura

  app "Agent Sweeper.app"

  zap trash: [
    "~/Library/Application Support/app.chind.AgentSweeper",
    "~/Library/Caches/app.chind.AgentSweeper",
    "~/Library/HTTPStorages/app.chind.AgentSweeper",
    "~/Library/Preferences/app.chind.AgentSweeper.plist",
  ]
end
