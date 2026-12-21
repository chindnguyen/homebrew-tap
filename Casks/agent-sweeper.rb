cask "agent-sweeper" do
  version "1.1.0"
  sha256 "1e96f29da3d918a5d21280b3d2de4fab3d87627251276ce02fb4d283a4bdc092"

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
