@echo off
setlocal
pushd "%~dp0" || exit /b 1
dotnet test SuryaHUD.sln -c Release || goto fail
dotnet publish SuryaHUD\SuryaHUD.csproj -c Release -r win-x64 --self-contained true -p:PublishSingleFile=true -p:IncludeNativeLibrariesForSelfExtract=true -o Build\Release || goto fail
powershell -NoProfile -Command "$ErrorActionPreference='Stop'; $f=Get-Item 'Build/Release/SuryaHUD.exe'; if ($f.Length -eq 0) {exit 1}; ((Get-FileHash $f.FullName -Algorithm SHA256).Hash + '  SuryaHUD.exe') | Set-Content -Encoding ascii ($f.FullName + '.sha256')" || goto fail
echo Built Build\Release\SuryaHUD.exe and SHA256 checksum
popd
exit /b 0
:fail
echo Publish failed. Check the SDK and close any running copy before rebuilding.
popd
exit /b 1
