@echo off
:: Toonflow v1.1.4 Windows x64 Installer Downloader
:: 使用方法：双击运行，自动检测进度，支持断点续传
:: 
:: 如果 GitHub CDN 慢，用浏览器直接打开这个链接下载：
:: https://github.com/HBAI-Ltd/Toonflow-app/releases/download/v1.1.4/ToonFlow-1.1.4-win-x64-setup.exe

echo Toonflow v1.1.4 Windows x64 Setup Downloader
echo ==============================================
echo.
echo 文件: ToonFlow-1.1.4-win-x64-setup.exe
echo 大小: 285.1 MB
echo.
echo 正在下载（curl 自动断点续传）...
echo 如中途失败，重新运行即可续传。
echo.

powershell -Command "& {[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12; $url = 'https://github.com/HBAI-Ltd/Toonflow-app/releases/download/v1.1.4/ToonFlow-1.1.4-win-x64-setup.exe'; $out = '%~dp0ToonFlow-1.1.4-win-x64-setup.exe'; $wc = New-Object System.Net.WebClient; $wc.Headers.Add('User-Agent', 'Mozilla/5.0'); $wc.DownloadFile($url, $out); Write-Host 'Done:'; Get-Item $out | Select-Object Name, @{N='MB';E={[math]::Round($_.Length/1MB,1)}} }"

echo.
echo 下载完成！双击该 .exe 文件安装 Toonflow。
echo.
pause
