#!/bin/bash

# ============================================
# BUILD SCRIPTS ALIASES
# ============================================
alias pencari_paket_npm="docs/script/pencari_paket_npm.sh"
alias pencari_paket_react="docs/script/pencari_paket_react.sh"
alias pencari_dokumen_expo="docs/script/pencari_dokumen_expo.sh"
alias install_rg="sudo apt-get update && sudo apt-get install -y ripgrep"
alias full_clean="docs/script/full_clean.sh"

cprn() { pencari_paket_npm "$1" && pencari_paket_react "$1" && pencari_dokumen_expo "$1"; }
alias download="cloudshell download"
# Install SKILLS (ke .agents/skills/bawaan)
# Alias yang benar - jalankan dari root project
alias iskills="dart run skills@ get --all"
alias flutterskills="npx skills add flutter/skills --yes"

alias h='free -h'
alias k="code_paket"
alias cts="cp_to_service"
alias pp="path_paket"
alias bf="build_fitur"
alias t="script_tes && f"
alias r="flutter run -d web-server --web-hostname 0.0.0.0 --web-port 8080 --web-server-debug-protocol=sse --web-server-debug-backend-protocol=sse --web-server-debug-injected-client-protocol=sse"
# ============================================
# COMBINED COMMANDS
# ============================================
alias lr='path_paket && generate_model_docs && build_core_shared && build_structure && build_snippets && build_lib_docs && build_rules_context && build_docs info.md'
alias killdev='pkill -f "dart language-server" 2>/dev/null || true; pkill -f "type=extensionHost" 2>/dev/null || true; pkill -f dartaotruntime 2>/dev/null || true; pkill -f GradleDaemon 2>/dev/null || true; pkill -f "org.eclipse.equinox.launcher" 2>/dev/null || true; pkill -f "flutter_tools.snapshot" 2>/dev/null || true'
alias cleanall='killdev && full_clean'
alias bersih='rm -rf ~/.gradle ~/.dartServer ~/.cache; df -h'
# ============================================
# DART ALIASES
# ============================================
alias fbuild='dart run build_runner build --delete-conflicting-outputs'
alias fwatch='dart run build_runner watch --delete-conflicting-outputs'
alias f='dart format lib/'
# Dart fix hanya di folder lib
alias d='dart fix --apply lib/'


# ============================================
# FLUTTER ALIASES
# ============================================
alias fr='flutter clean && flutter pub get'
alias frm='flutter clean && flutter pub get && fbuild'
alias fa='flutter analyze'
alias fum='flutter pub upgrade --major-versions'

# Flutter Run Web Server
alias rr='flutter pub get && flutter run -d web-server --web-port=8080 --web-hostname=localhost --release'

# Build APK
alias flbuild='flutter build apk --release'
alias build='docs/script/build_apk'
alias flbundle='flutter build appbundle --release'
alias flabi='flutter clean && flutter build apk --release --split-per-abi'
alias build64='flutter clean && flutter build apk --release --split-per-abi --target-platform android-arm64'
# Expo (React Native)
alias ex='fuser -k 8081/tcp 2>/dev/null || true; npx expo start --tunnel --clear'
alias easp='npm install -g eas-cli &&  eas build --platform android --profile preview'
alias easd='npm install -g eas-cli && eas build --platform android --profile development'
alias bukabash='cloudshell edit ~/.bash_aliases'
alias bukaalias='cloudshell edit ~/warkop/script/bash_aliases.sh'
alias simpan='source /workspaces/service/.bashaliases'
alias s='source ~/.bash_aliases'

# ============================================
# GIT ALIASES
# ============================================
alias gs='git status'
alias ga='git add .'
alias gc='git commit -m "default"'
alias gp='gc && git push'
alias gpl='git pull'
alias gl='git log --oneline --graph --decorate'
alias gitreset='git reset --hard origin/main'

# ============================================
# MONITORING
# ============================================
alias topmem='ps aux --sort=-%mem | head -15'
alias topcpu='ps aux --sort=-%cpu | head -15'
alias cekram='ps aux --sort=-%mem | head -10'
alias bersihram='killdev && sync && sudo sh -c "echo 3 > /proc/sys/vm/drop_caches" && free -h'
alias cekcpu='echo "=== Jumlah Core ===" && nproc && echo "=== Arsitektur & Model CPU ===" && lscpu && echo "=== Penggunaan CPU (snapshot) ===" && top -bn1 | head -5 && echo "=== Load Average ===" && uptime && echo "=== Detail per Core ===" && cat /proc/cpuinfo'

# ============================================
# CHECK LARGEST FILES & DIRS
# ============================================
alias besar='du -sh * | sort -hr'
alias filebesar='find . -type f -exec du -h {} + | sort -rh | head -20'
alias dirbesar='du -h . | sort -rh | head -20'

alias port='sudo netstat -tulpn | grep -E ":(8080|8081)"'
export PATH="/google/flutter/bin:$PATH"

# ============================================
# NAVIGATION
# ============================================
alias c='clear'
alias global="cd ~/workspace/share_global_saya"
alias apk="cd ~/workspace/base_coc"
alias utama="cd ~/workspace"

# SUPABASE
alias dblogin="npx supabase login"
alias dbc="npx supabase migration new"
alias dr="npx supabase db reset"
alias dbp="npx supabase db push"
alias dbpull="rm -rf supabase/migrations && npx supabase db pull"
alias dbfu="supabase functions deploy --use-api --project-ref xpljdcblxyfaacqzitez"
alias dbpushfunction="supabase functions deploy"
# SQL 
alias fsql="sqlfluff fix --dialect postgres --rules LT13,LT02,LT12 lib/"

# ============================================
# POSTGRES LANGUAGE SERVER
# ============================================
alias pls='postgres-language-server'
alias plsf='postgres-language-server format'
alias plsw='postgres-language-server format --write'
alias plsc='postgres-language-server check'
alias sqlfmt='for f in $(find lib/fitur supabase/migrations -name "*.sql" -type f); do postgres-language-server format "$f" --write; done'

alias formatmd="npx prettier --write "**/*.md""
