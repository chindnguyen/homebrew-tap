cask "agent-sweeper" do
  version "1.0.0"
  sha256 "7970464c759d560d504f972b4bade66e98843ec7897be81467fd50ce77d79fb4"

  url "https://q5kljwp8sd6p0oml.public.blob.vercel-storage.com/app/releases/AgentSweeper-#{version}.dmg",
      verified: "q5kljwp8sd6p0oml.public.blob.vercel-storage.com/"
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
