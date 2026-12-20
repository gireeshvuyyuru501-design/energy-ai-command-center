$root=(Get-Location).Path
Start-Process powershell -ArgumentList '-NoExit','-Command',"cd '$root'; .\.venv\Scripts\python.exe -m uvicorn backend.main:app --host 127.0.0.1 --port 8107"
Start-Process powershell -ArgumentList '-NoExit','-Command',"cd '$root\frontend'; npm run dev"
Write-Host 'Frontend http://127.0.0.1:5107'
Write-Host 'Backend http://127.0.0.1:8107/docs'
