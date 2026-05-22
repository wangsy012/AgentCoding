# 專屬 wangsy012 的個人 GitHub 介紹網頁一鍵推送腳本
# 本腳本會自動將當前修改提交，並推送至 GitHub 儲存庫 AgentCoding。

Write-Host "=============================================" -ForegroundColor Cyan
Write-Host "  正在啟動 AgentCoding 自動化部署推送程序...  " -ForegroundColor Cyan
Write-Host "=============================================" -ForegroundColor Cyan

# 1. 自動設定 Visual Studio 內建的 Git 執行檔路徑到環境變數中
$gitDir = "C:\Program Files\Microsoft Visual Studio\2022\Professional\Common7\IDE\CommonExtensions\Microsoft\TeamFoundation\Team Explorer\Git\cmd"
if ($env:PATH -notlike "*$gitDir*") {
    $env:PATH += ";$gitDir"
}

# 驗證 Git 狀態
if (-not (Get-Command git -ErrorAction SilentlyContinue)) {
    Write-Error "找不到 git 執行檔，請確認您已安裝 Git 或 Visual Studio。"
    exit
}

# 2. 自動偵測與新增變更
Write-Host "正在掃描本地變更並建立提交..." -ForegroundColor Yellow
git add .
git commit -m "feat: 整合 GitHub Actions 實現免手動全自動部署 Pages" -ErrorAction SilentlyContinue

# 3. 執行推送
Write-Host "正在推送至 GitHub 遠端儲存庫 'AgentCoding'..." -ForegroundColor Yellow
Write-Host "(如果您尚未登入，系統將會在此時彈出 GitHub 安全驗證視窗，請點選使用瀏覽器登入)" -ForegroundColor DarkCyan

git push -u origin main --force

if ($LASTEXITCODE -eq 0) {
    Write-Host ""
    Write-Host "==================================================" -ForegroundColor Green
    Write-Host " 🎉 推送成功！GitHub Actions 已被自動觸發！" -ForegroundColor Green
    Write-Host " 您的網頁將在 1 分鐘內自動完成 Pages 的部署與上線！" -ForegroundColor Green
    Write-Host " 屆時您即可透過此網址瀏覽您的超酷個人介紹網頁：" -ForegroundColor Green
    Write-Host " 👉 https://wangsy012.github.io/AgentCoding/" -ForegroundColor Cyan
    Write-Host "==================================================" -ForegroundColor Green
} else {
    Write-Host "❌ 推送失敗。請確認您的 GitHub 帳號已建立名為 'AgentCoding' 的公開儲存庫，且已授權登入。" -ForegroundColor Red
}
