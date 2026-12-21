# 由发布流程手写维护：dmg 由本地构建（macOS 版没进 CI），升版本时改 version 与 sha256。
cask "voanisa" do
  version "1.3.0"
  sha256 "c410aea1e9fb4d6812206d1e7634a5ede535082b1d65e5ed3f8657765c731afb"

  url "https://github.com/Sha0huaZhang/Voanisa/releases/download/v#{version}/Voanisa-#{version}.dmg"
  name "Voanisa"
  desc "A local music library for macOS, built on a portable Rust core"
  homepage "https://github.com/Sha0huaZhang/Voanisa"

  depends_on macos: ">= :sequoia"

  app "Voanisa.app"

  caveats <<~EOS
    Voanisa 用 Apple Development 证书签名、未公证，首次打开若被 Gatekeeper 拦下，
    请右键 →「打开」，或执行：
      xattr -dr com.apple.quarantine "#{appdir}/Voanisa.app"

    曲库在 ~/Music/Voanisa，`brew uninstall --zap --cask voanisa` 不会删除它。
  EOS

  zap trash: [
    "~/Library/Application Support/Voanisa",
    "~/Library/Caches/org.macwave.Voanisa",
    "~/Library/Logs/Voanisa.log",
    "~/Library/Preferences/org.macwave.Voanisa.plist",
    "~/Library/Saved Application State/org.macwave.Voanisa.savedState",
  ]
end
