# astroboy0803/homebrew-tap

公開的第三方 Homebrew tap，目前提供 `ai-refresh`（`0.2.0`）的固定 Git commit 原始碼建置 Formula。

## 收錄項目

- `ai-refresh` `0.2.0`：由固定 Git commit 原始碼本機編譯安裝，建置期依賴 Rust。
- 本 tap 目前僅提供 `ai-refresh`，不含其他工具。

## 安裝與快速確認

Homebrew 6+ 安裝第三方 tap 套件前須明確信任對應 Formula。請先加入 tap 並檢視 `Formula/ai-refresh.rb` 內容，確認無誤後再授權信任並安裝：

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

## 更新與移除

```bash
# 更新 tap 與升級
brew update
brew upgrade ai-refresh

# 移除套件
brew uninstall ai-refresh

# 可選：撤銷信任並移除此第三方 tap
brew untrust --formula astroboy0803/tap/ai-refresh
brew untap astroboy0803/tap
```

## 注意事項與限制

- **第三方 tap 信任**：本 repository 為獨立維護的第三方 Homebrew tap，非官方 `homebrew-core`；Homebrew 6+ 須先檢視 Formula 並以 `brew trust --formula astroboy0803/tap/ai-refresh` 明確授權後才可安裝。
- **尚非預編譯**：目前未提供預編譯 bottle，安裝與升級皆需透過 Rust 從原始碼本機建置，首次編譯會耗費較長時間。
- **版本需維護 Formula**：Formula 鎖定固定 Git commit（目前為 `0.2.0`），並不會自動追蹤上游最新提交；待 Formula 更新版本後，執行 `brew update && brew upgrade ai-refresh` 才會從原始碼重新編譯升級。
- **收錄範圍**：目前僅包含 `ai-refresh`，不收錄其他工具。
