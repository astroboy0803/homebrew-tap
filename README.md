# astroboy0803/homebrew-tap

公開的第三方 Homebrew tap，目前提供 `ai-refresh`（`0.2.0`）、`gchat`（`0.2.0`）與 `rcjob`（`0.1.0`）三個 Formula。

## 收錄項目

- `ai-refresh` `0.2.0`：由固定 Git commit 原始碼本機編譯安裝，建置期依賴 Rust。
- `gchat` `0.2.0`：直接下載 [GitHub Release](https://github.com/astroboy0803/gchat/releases) 的預編譯執行檔並核對 SHA-256，不需要 Rust；僅支援 Apple Silicon（arm64）macOS，需自行安裝 Google Chrome。
- `rcjob` `0.1.0`：直接下載 [GitHub Release](https://github.com/astroboy0803/rcjob/releases) 的預編譯執行檔並核對 SHA-256，不需要 Rust；僅支援 Apple Silicon（arm64）macOS，會一併安裝相依的 `rclone`。

## 安裝與快速確認

Homebrew 6+ 安裝第三方 tap 套件前須明確信任對應 Formula。請先加入 tap 並檢視 Formula 內容，確認無誤後再授權信任並安裝。

### ai-refresh

```bash
brew tap astroboy0803/tap
# 請先檢視 Formula/ai-refresh.rb 內容，確認來源與建置步驟
brew trust --formula astroboy0803/tap/ai-refresh
brew install astroboy0803/tap/ai-refresh
```

安裝完成後，建議先以唯讀與預演模式確認版本與盤點結果：

```bash
ai-refresh --version
ai-refresh --status
ai-refresh --dry-run
```

### gchat

```bash
brew tap astroboy0803/tap
# 請先檢視 Formula/gchat.rb 內容，確認下載來源與 SHA-256
brew trust --formula astroboy0803/tap/gchat
brew install astroboy0803/tap/gchat
```

安裝完成後確認版本，登入一次，再列出可用模型：

```bash
gchat --version
gchat login
gchat models
```

### rcjob

```bash
brew tap astroboy0803/tap
# 請先檢視 Formula/rcjob.rb 內容，確認下載來源與 SHA-256
brew trust --formula astroboy0803/tap/rcjob
brew install astroboy0803/tap/rcjob
```

安裝完成後確認版本，並以試跑確認 rclone 會做什麼：

```bash
rcjob --version
rcjob list
rcjob --dry-run
```

## 更新與移除

```bash
# 更新 tap 與升級（gchat、rcjob 同理）
brew update
brew upgrade ai-refresh

# 移除套件
brew uninstall ai-refresh

# 可選：撤銷信任並移除此第三方 tap
brew untrust --formula astroboy0803/tap/ai-refresh
brew untrust --formula astroboy0803/tap/gchat
brew untrust --formula astroboy0803/tap/rcjob
brew untap astroboy0803/tap
```

## 注意事項與限制

- **第三方 tap 信任**：本 repository 為獨立維護的第三方 Homebrew tap，非官方 `homebrew-core`；Homebrew 6+ 須先檢視 Formula 並以 `brew trust --formula astroboy0803/tap/<名稱>` 明確授權後才可安裝。
- **ai-refresh 尚非預編譯**：目前未提供預編譯 bottle，安裝與升級皆需透過 Rust 從原始碼本機建置，首次編譯會耗費較長時間。
- **gchat、rcjob 僅限 Apple Silicon macOS**：Formula 使用 GitHub Release 的 `gchat-darwin-arm64`、`rcjob-darwin-arm64`；Linux arm64 請直接從各自的 Release 下載 `gchat-linux-arm64`、`rcjob-linux-arm64`。
- **版本需維護 Formula**：`ai-refresh` 鎖定固定 Git commit（目前為 `0.2.0`），`gchat`（目前為 `0.2.0`）與 `rcjob`（目前為 `0.1.0`）鎖定 Release 執行檔與其 SHA-256，都不會自動追蹤上游；待 Formula 更新版本後，執行 `brew update && brew upgrade <名稱>` 才會升級。
- **收錄範圍**：目前包含 `ai-refresh`、`gchat` 與 `rcjob`。
