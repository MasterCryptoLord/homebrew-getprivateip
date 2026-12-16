# GetPrivateIP for Homebrew

```
brew tap mastercryptolord/getprivateip
brew install --cask getprivateip   # the Mac app
brew install getprivateip          # the command-line tool
```

The app updates itself. The command-line tool updates with `brew upgrade`.

Source of these files: `homebrew-tap/` in the GetPrivateIP repository. When
the command-line tool's `VERSION` changes, update the formula's `url`
version and `sha256` (`shasum -a 256 cli/getprivateip`).
