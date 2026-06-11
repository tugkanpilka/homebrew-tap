cask "gitbench" do
  version "0.1.0"

  on_arm do
    sha256 "69536fafb2da8b4b7a391331c9e0388d338cd8809c9db00519deaa2ede8cf2fa"
    url "https://github.com/tugkanpilka/gitbench/releases/download/v0.1.0/GitBench-#{version}-arm64.dmg"
  end
  on_intel do
    sha256 "0afd59a7f22cd15ceab75349ae6e00f8b2053c064682a831fa714e9f17800b35"
    url "https://github.com/tugkanpilka/gitbench/releases/download/v0.1.0/GitBench-#{version}-x64.dmg"
  end

  name "GitBench"
  desc "Worktree diff viewer — browse a repo's git worktrees and view uncommitted diffs"
  homepage "https://github.com/tugkanpilka/gitbench"

  app "GitBench.app"

  zap trash: [
    "~/Library/Application Support/GitBench",
    "~/Library/Preferences/com.gitbench.app.plist",
    "~/Library/Saved Application State/com.gitbench.app.savedState",
  ]
end
