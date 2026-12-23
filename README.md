# NoHackMCMods

Minecraft 26.3 Fabric 伺服器／客戶端模組與設定同步倉庫。

## Windows 使用方法（對接 `C:\Users\14523\OneDrive\Desktop\MC mod`）

### 前置需求（只需安裝一次）
1. 安裝 **Git for Windows**：https://git-scm.com/download/win （安裝時已內建 Git LFS，亦可到 https://git-lfs.com 確認）
2. 登入 GitHub（第一次 `push` 時彈出視窗選 Browser 登入即可）

### 首次將本機 `MC mod` 資料夾推上 GitHub
1. 將本倉庫的 `push-to-github.bat` 與 `sync-from-github.bat` 下載放進 `C:\Users\14523\OneDrive\Desktop\MC mod`
2. 雙擊執行 **`push-to-github.bat`**
   - 會自動初始化 Git、連接本倉庫、對 `>= 50 MB` 的大型 `.jar`（如 `Cobblemon`）自動啟用 **Git LFS**，並全部上傳到 `main`。

### 以後收到模組更新通知時（一鍵同步回本機資料夾）
- 雙擊執行 **`sync-from-github.bat`** 即可自動從 GitHub 拉取最新模組與 LFS 大檔到 `MC mod` 資料夾。
- 如果你本機也有自己新增或修改模組想推上來，雙擊 **`push-to-github.bat`** 即可。
