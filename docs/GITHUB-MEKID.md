# Push JARVIS ke GitHub Boss

## 1. Git

Git sudah terpasang pada komputer ini. Semak dalam PowerShell:

```powershell
git --version
```

Untuk komputer Windows baharu sahaja, pasang Git dari https://git-scm.com/download/win atau jalankan `winget install --id Git.Git -e`, kemudian buka PowerShell baharu.

## 2. Repo sasaran

Akaun yang disahkan ialah `mekidnais`. Repo asal ialah `EricTechPro/jarvis`; ia bukan repo milik Boss.

Repo `mekidnais/jarvis-mekid` sudah dicipta dan kini Public. Jika mahu kod tidak kelihatan kepada orang lain, pemilik boleh menukar visibility melalui tetapan repo. Untuk repo baharu, pilih Private dan elakkan README/.gitignore/lesen awal kerana semuanya sudah ada dalam kod tempatan.

Akses repo diselesaikan melalui OpenBot > Marketplace > Apps > GitHub > Choose repositories: pasang OpenBotGit pada `mekidnais` dan pilih `jarvis-mekid`. Sambungan akaun sahaja tidak memberi akses automatik kepada semua repo baharu. Untuk penciptaan repo melalui OpenBot, izin Administration: write juga diperlukan; alternatifnya pemilik mencipta repo sendiri. Jangan kongsi token dalam chat.

## 3. Folder dan remote

```powershell
Set-Location -LiteralPath 'C:\Users\User\OpenBot\Agents\agent-19b4bb7c-a16b-4c81-bf86-3364968d4d03\jarvis-sandbox'
git status
git remote -v
```

Jika origin masih `https://github.com/EricTechPro/jarvis.git`, simpan ia sebagai upstream dan tambah repo Boss:

```powershell
git remote rename origin upstream
git remote add origin https://github.com/mekidnais/jarvis-mekid.git
```

Jalankan arahan remote hanya sekali. Jika origin sudah menunjuk repo Boss, teruskan langkah berikutnya.

## 4. Semak dan commit perubahan berikutnya

```powershell
git diff --check
git status --short
git add 'Buka Jarvis Sandbox.cmd' docs/GITHUB-MEKID.md
git commit -m '📝 [docs] github: add MEKID publishing guide and launcher' -m 'Co-authored-by: OpenBot <335604065+openbotgit[bot]@users.noreply.github.com>'
```

Jika commit tersebut sudah disediakan, jangan buat sekali lagi. Jangan tambah .env, kunci API, data akaun, node_modules atau output build. Kekalkan lesen AGPL dan atribusi asal.

## 5. Push

```powershell
git push -u origin main
```

Dalam persekitaran OpenBot ini, sambungan GitHub menyediakan credential kepada git. Jika push ditolak 403, semak Choose repositories dan izin OpenBotGit dahulu. Selepas akses repo diluluskan, `git push -u origin main` berjaya tanpa token manual. Jangan bertukar credential untuk memintas penolakan izin, dan jangan tampal password/token ke terminal atau chat.

## 6. Sahkan

```powershell
git rev-parse HEAD
git ls-remote origin refs/heads/main
git status --short --branch
```

Hash HEAD dan hash main pada GitHub mesti sama. Buka https://github.com/mekidnais/jarvis-mekid dan pastikan kod serta commit terkini kelihatan. Push hanya dianggap berjaya selepas semakan ini.
