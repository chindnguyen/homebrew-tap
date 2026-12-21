cask "agent-sweeper" do
  version "1.1.2"
  sha256 "d768053ac355187e4ec9a17ed20177fd37d531559672fdb8e4f842e72a0540ad"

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
