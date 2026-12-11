# 20261112
2026-這是第一個專案

## 網站簡介
這是一個「猜拳」網頁遊戲練習專案，目前完成靜態頁面結構、視覺樣式設計與 WCAG 2.1 AA 無障礙規範調整。

## 網站重點與結構
- **主頁面（`index.html`）**
  - **語意化與無障礙架構**：設定 `<html lang="zh-Hant">`、`<main>` 地標、`<h1>`/`<h2>` 標題階層、`:focus-visible` 高對比焦點外框、`aria-live="polite"` 狀態播報區域，以及 `@media (prefers-reduced-motion: reduce)` 動態降階。
  - **整體排版**：使用響應式 CSS Flexbox（`min-height: 100vh` 搭配 `clamp()` 字級與間距）置中配置，支援 320px 寬度與放大重排，搭配暖米色背景（`#eddaca`）。
  - **對戰區（`.arena`）**：上方區域分為「我方」（`.self`）與「電腦」（`.other`）兩個展示區塊，並預留了出拳顯示容器（`.self-show`、`.other-show`），調整背景與文字對比達 WCAG AA 標準。
  - **操作區（`.btn-all`）**：下方區域包含布（`.paper`）、剪刀（`.scissor`）、石頭（`.stone`）三個原生 `<button type="button">` 圓形圖示按鈕（含 `aria-label`、`aria-pressed` 與視覺隱藏文字），以及「開始」按鈕（`.start`）。
- **圖片資源（`img/`）**
  - `img/paper.png`：布的按鈕圖示
  - `img/scissors.png`：剪刀的按鈕圖示
  - `img/rock.png`：石頭的按鈕圖示

## 目前進度
- [x] HTML 頁面架構
- [x] CSS 版面配置與按鈕樣式
- [x] WCAG 2.1 AA 無障礙結構、對比與鍵盤焦點調整
- [ ] JavaScript 猜拳對戰互動邏輯（尚未實作）

