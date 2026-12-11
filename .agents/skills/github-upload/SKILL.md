---
name: github-upload
description: >-
  當使用者要求將變更提交、上傳或推送（push）到 GitHub 時使用此 Skill。
  處理 Windows PowerShell 環境中 git 與 gh 執行檔路徑、依專案規範撰寫 Commit Message，
  並透過 GitHub CLI 憑證非互動式推送至遠端儲存庫。
---

# 上傳變更至 GitHub 工作流程

本 Skill 定義在此 Windows 開發環境中，依專案規範提交並推送變更至 GitHub 的標準步驟。

## 步驟

### 1. 設定工具路徑與檢查狀態
在本機 PowerShell 環境中，`git` 與 `gh` 可能不在預設 `PATH` 內，請先補齊路徑並檢查工作區狀態：

```powershell
$env:PATH = "C:\Program Files\Git\cmd;C:\Program Files\GitHub CLI;" + $env:PATH
git status -uall
git remote -v
gh auth status
```

- 確認目標遠端（預設為 `origin`）與目前分支（預設為 `main`）。
- 確認 `gh auth status` 顯示已登入且具備 `repo` 權限；若未登入，請回報使用者並停止，勿嘗試繞過認證。

### 2. 檢查異動並依規範建立 Commit
- 檢視 `git diff` 與未追蹤檔案，確認沒有多餘的暫存檔或機密資料。
- 依專案 `重點.md` 與 `AGENTS.md` 規範，Commit Message 標題必須以**繁體中文**撰寫，並包含下列前綴之一：
  - `init:` 初始化專案或基礎架構
  - `feat:` 新增功能
  - `fix:` 修改或修正功能與樣式
  - `docs:` 更新文件（如 `README.md`、`AGENTS.md`、`SKILL.md` 等）
- 暫存並提交變更：

```powershell
git add <file1> <file2>
git commit -m "<前綴>:<簡潔說明>"
```

### 3. 透過 GitHub CLI 憑證推送（避免卡住）
在非互動式 Shell 中，Windows 預設的 `credential.helper=manager` 可能開啟無法操作的背景視窗而卡住。請設定 `GIT_TERMINAL_PROMPT=0` 並單次覆寫 `credential.helper` 為 `gh auth git-credential`：

- 可執行輔助腳本 [push-github.ps1](./scripts/push-github.ps1)：
  ```powershell
  powershell -ExecutionPolicy Bypass -File .\.agents\skills\github-upload\scripts\push-github.ps1
  ```
- 或直接執行以下指令：
  ```powershell
  $env:GIT_TERMINAL_PROMPT = "0"
  git -c credential.helper= -c "credential.helper=!gh auth git-credential" push origin main
  ```

### 4. 驗證結果
推送完成後執行 `git status`，確認符合以下條件：
- `git push` 結束碼為 `0`，且輸出顯示遠端分支已更新。
- `git status` 顯示 `Your branch is up to date with 'origin/main'`（或對應遠端分支）。
- 若無其他刻意保留的檔案，應顯示 `nothing to commit, working tree clean`。

## 安全界線
- 未經使用者明確要求上傳或推送，不得主動執行 `git push`。
- 禁止使用 `--force` 強制推送或覆寫既有 Git 歷史紀錄。
