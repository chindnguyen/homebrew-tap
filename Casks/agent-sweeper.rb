cask "agent-sweeper" do
  version "1.2.1"
  sha256 "48d99572cb2e3425e0443211ab5f50fe4f1d984ce5018ec04bd836677496b9ba"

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
