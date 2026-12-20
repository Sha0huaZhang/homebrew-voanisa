# homebrew-voanisa

[Voanisa](https://github.com/Sha0huaZhang/Voanisa) 的 Homebrew tap。

```sh
brew tap sha0huazhang/voanisa
brew install --cask voanisa
```

升级：

```sh
brew upgrade --cask voanisa
```

Voanisa 的「设置 → 版本」会识别通过本 tap 安装的副本，并直接提示 `brew upgrade --cask voanisa`。
安装后若被 Gatekeeper 拦下（未公证），右键 →「打开」，或：

```sh
xattr -dr com.apple.quarantine "/Applications/Voanisa.app"
```

曲库位于 `~/Music/Voanisa`，`brew uninstall --zap --cask voanisa` 不会删除它。
