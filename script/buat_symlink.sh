#!/usr/bin/env bash
set -euo pipefail

MODE="all"
DRY_RUN=false
POSITIONAL=()

while [ $# -gt 0 ]; do
  case "$1" in
    --tipe)
      shift
      case "${1:-}" in
        0) MODE="code" ;;
        1) MODE="noncode" ;;
        *) echo "Argumen --tipe harus 0 atau 1" >&2; exit 1 ;;
      esac
      ;;
    --tipe=0) MODE="code" ;;
    --tipe=1) MODE="noncode" ;;
    --dry-run|-n) DRY_RUN=true ;;
    --help|-h)
      cat <<USAGE
Penggunaan: $0 [--tipe 0|--tipe 1] [--dry-run]
  --tipe 0   Buat symlink hanya untuk file code
  --tipe 1   Buat symlink hanya untuk file non-code
  --dry-run  Tampilkan tanpa membuat
USAGE
      exit 0
      ;;
    *) POSITIONAL+=("$1") ;;
  esac
  shift
done

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_DIR="$(cd "$SCRIPT_DIR/../.." && pwd)"
cd "$PROJECT_DIR"

FRAMEWORK=""

if [ "$MODE" = "all" ]; then
  echo "Pilih jenis file:"
  echo "  0 = code"
  echo "  1 = non-code"
  read -rp "Masukkan pilihan (0/1): " pilih
  case "$pilih" in
    0) MODE="code" ;;
    1) MODE="noncode" ;;
    *) echo "Pilihan tidak valid. Gunakan 0 atau 1." >&2; exit 1 ;;
  esac
fi

if [ "$MODE" = "code" ] && [ -z "$FRAMEWORK" ]; then
  echo "Pilih framework:"
  echo "  0 = flutter"
  echo "  1 = expo"
  read -rp "Masukkan pilihan (0/1): " fw
  case "$fw" in
    0) FRAMEWORK="flutter" ;;
    1) FRAMEWORK="expo" ;;
    *) echo "Pilihan tidak valid. Gunakan 0 atau 1." >&2; exit 1 ;;
  esac
fi

is_code_ext() {
  case "$1" in
    ts|tsx|js|jsx|kt|dart|sh|py) return 0 ;;
    *) return 1 ;;
  esac
}

if [ "${#POSITIONAL[@]}" -eq 0 ]; then
  POSITIONAL=(
    "docs/AGENTS.md" "AGENTS.md"
    "docs/MEMORI.md" "MEMORI.md"
    "docs/react_expo/eslint.config.js" "eslint.config.js"
  )

  case "$FRAMEWORK" in
    flutter)
      POSITIONAL+=(
        "../../skills/flutter" "docs/.agents/skills/flutter"
        "../snippets/flutter.code-snippets" "docs/.vscode/flutter.code-snippets"
        "docs/.vscode/code/flutter/extensions.json" ".vscode/code/flutter/extensions.json"
        "docs/.vscode/code/flutter/flutter.code-snippets" ".vscode/code/flutter/flutter.code-snippets"
        "docs/.agents/rules/skill_index/flutter.md" ".agents/rules/skill_index/flutter.md"
      )
      ;;
    expo)
      POSITIONAL+=(
        "../../skills/react_expo" "docs/.agents/skills/react_expo"
        "../snippets/react-expo.code-snippets" "docs/.vscode/react-expo.code-snippets"
        "docs/.vscode/code/react-expo/extensions.json" ".vscode/code/react-expo/extensions.json"
        "docs/.vscode/code/react-expo/react-expo.code-snippets" ".vscode/code/react-expo/react-expo.code-snippets"
        "docs/.agents/rules/skill_index/react_expo.md" ".agents/rules/skill_index/react_expo.md"
      )
      ;;
  esac

  if [ "$MODE" = "code" ]; then
    POSITIONAL+=(
      "docs/.vscode/code/custom.code-snippets" ".vscode/code/custom.code-snippets"
      "docs/.vscode/code/launch.json" ".vscode/code/launch.json"
      "docs/.vscode/code/tasks.json" ".vscode/code/tasks.json"
      "docs/.agents/rules/code" ".agents/rules/code"
    )
  fi

  if [ "$MODE" = "noncode" ]; then
    POSITIONAL+=(
      "docs/.vscode/non-code/extensions.json" ".vscode/extensions.json"
      "docs/.vscode/non-code/tasks.json" ".vscode/tasks.json"
    )
  fi
fi

# Buat folder .vscode asli di root (bukan symlink)
if [ -L .vscode ]; then
  rm -f .vscode
fi
mkdir -p .vscode
echo "Folder dibuat: .vscode"

# Buat folder .kilo, .agents/skills, .agents/rules, dan .agents/rules/skill_index sebagai folder biasa (bukan symlink)
for d in .kilo .agents/skills .agents/rules .agents/rules/skill_index; do
  if [ -L "$d" ]; then
    rm -f "$d"
  fi
  mkdir -p "$d"
  echo "Folder dibuat: $d"
done

# Semua file langsung di docs/.agents/rules/ jadi symlink ke .agents/rules/ (hanya file, bukan subfolder)
if [ -d "docs/.agents/rules" ]; then
  for f in docs/.agents/rules/*; do
    if [ -f "$f" ]; then
      namafile="$(basename "$f")"
      if [ -e ".agents/rules/$namafile" ] || [ -L ".agents/rules/$namafile" ]; then
        rm -rf -- ".agents/rules/$namafile"
      fi
      ln -s "$PROJECT_DIR/$f" ".agents/rules/$namafile"
      echo "Symlink dibuat: .agents/rules/$namafile -> $f"
    fi
  done
fi

# docs/.agents/rules/skill_index/global.md selalu dibuat sebagai symlink ke .agents/rules/skill_index/
if [ -e ".agents/rules/skill_index/global.md" ] || [ -L ".agents/rules/skill_index/global.md" ]; then
  rm -rf -- ".agents/rules/skill_index/global.md"
fi
ln -s "$PROJECT_DIR/docs/.agents/rules/skill_index/global.md" ".agents/rules/skill_index/global.md"
echo "Symlink dibuat: .agents/rules/skill_index/global.md -> docs/.agents/rules/skill_index/global.md"

# docs/.agents/rules/skill_index/global-code.md dibuat sebagai symlink hanya saat mode code
if [ "$MODE" = "code" ]; then
  if [ -e ".agents/rules/skill_index/global-code.md" ] || [ -L ".agents/rules/skill_index/global-code.md" ]; then
    rm -rf -- ".agents/rules/skill_index/global-code.md"
  fi
  ln -s "$PROJECT_DIR/docs/.agents/rules/skill_index/global-code.md" ".agents/rules/skill_index/global-code.md"
  echo "Symlink dibuat: .agents/rules/skill_index/global-code.md -> docs/.agents/rules/skill_index/global-code.md"
fi

# docs/.agents/rules/skill_index/flutter.md dibuat sebagai symlink hanya saat framework flutter
if [ "$FRAMEWORK" = "flutter" ]; then
  if [ -e ".agents/rules/skill_index/flutter.md" ] || [ -L ".agents/rules/skill_index/flutter.md" ]; then
    rm -rf -- ".agents/rules/skill_index/flutter.md"
  fi
  ln -s "$PROJECT_DIR/docs/.agents/rules/skill_index/flutter.md" ".agents/rules/skill_index/flutter.md"
  echo "Symlink dibuat: .agents/rules/skill_index/flutter.md -> docs/.agents/rules/skill_index/flutter.md"
fi

# docs/.agents/rules/skill_index/react_expo.md dibuat sebagai symlink hanya saat framework expo
if [ "$FRAMEWORK" = "expo" ]; then
  if [ -e ".agents/rules/skill_index/react_expo.md" ] || [ -L ".agents/rules/skill_index/react_expo.md" ]; then
    rm -rf -- ".agents/rules/skill_index/react_expo.md"
  fi
  ln -s "$PROJECT_DIR/docs/.agents/rules/skill_index/react_expo.md" ".agents/rules/skill_index/react_expo.md"
  echo "Symlink dibuat: .agents/rules/skill_index/react_expo.md -> docs/.agents/rules/skill_index/react_expo.md"
fi

# docs/code/react_expo/eslint.config.js dibuat sebagai symlink di root hanya saat framework expo
if [ "$FRAMEWORK" = "expo" ]; then
  if [ -e "eslint.config.js" ] || [ -L "eslint.config.js" ]; then
    rm -rf -- "eslint.config.js"
  fi
  ln -s "$PROJECT_DIR/docs/code/react_expo/eslint.config.js" "eslint.config.js"
  echo "Symlink dibuat: eslint.config.js -> docs/code/react_expo/eslint.config.js"
fi

# docs/code/flutter/analysis_options.yaml dibuat sebagai symlink di root hanya saat framework flutter
if [ "$FRAMEWORK" = "flutter" ]; then
  if [ -e "analysis_options.yaml" ] || [ -L "analysis_options.yaml" ]; then
    rm -rf -- "analysis_options.yaml"
  fi
  ln -s "$PROJECT_DIR/docs/code/flutter/analysis_options.yaml" "analysis_options.yaml"
  echo "Symlink dibuat: analysis_options.yaml -> docs/code/flutter/analysis_options.yaml"
fi

i=0
while [ $i -lt "${#POSITIONAL[@]}" ]; do
  target="${POSITIONAL[$i]}"
  linkname="${POSITIONAL[$((i+1))]}"
  i=$((i+2))

  ext="${linkname##*.}"
  if [ "$linkname" = "$ext" ]; then
    ext="" # folder/tanpa ekstensi
  fi

  if [ "$MODE" = "code" ] && ! is_code_ext "$ext"; then
    continue
  fi
  if [ "$MODE" = "noncode" ] && is_code_ext "$ext"; then
    continue
  fi

  if [ "$DRY_RUN" = true ]; then
    echo "[dry-run] ln -s $PROJECT_DIR/$target $linkname"
    continue
  fi

  mkdir -p "$(dirname "$linkname")"
  if [ -e "$linkname" ] || [ -L "$linkname" ]; then
    rm -rf -- "$linkname"
  fi
  ln -s "$PROJECT_DIR/$target" "$linkname"
  echo "Symlink dibuat: $linkname -> $target"
done

# Semua folder di docs/.agents/skills/global/ jadi symlink ke .agents/skills/ (hanya folder, bukan file)
if [ -d "docs/.agents/skills/global" ]; then
  for d in docs/.agents/skills/global/*/; do
    if [ -d "$d" ]; then
      namafolder="$(basename "$d")"
      if [ -e ".agents/skills/$namafolder" ] || [ -L ".agents/skills/$namafolder" ]; then
        rm -rf -- ".agents/skills/$namafolder"
      fi
      ln -s "$PROJECT_DIR/$d" ".agents/skills/$namafolder"
      echo "Symlink dibuat: .agents/skills/$namafolder -> $d"
    fi
  done
fi

# Semua folder di docs/.agents/skills/code/flutter/ jadi symlink ke .agents/skills/ hanya saat framework flutter
if [ "$FRAMEWORK" = "flutter" ] && [ -d "docs/.agents/skills/code/flutter" ]; then
  for d in docs/.agents/skills/code/flutter/*/; do
    if [ -d "$d" ]; then
      namafolder="$(basename "$d")"
      if [ -e ".agents/skills/$namafolder" ] || [ -L ".agents/skills/$namafolder" ]; then
        rm -rf -- ".agents/skills/$namafolder"
      fi
      ln -s "$PROJECT_DIR/$d" ".agents/skills/$namafolder"
      echo "Symlink dibuat: .agents/skills/$namafolder -> $d"
    fi
  done
fi

# Semua folder di docs/.agents/skills/code/react_expo/ jadi symlink ke .agents/skills/ hanya saat framework expo
if [ "$FRAMEWORK" = "expo" ] && [ -d "docs/.agents/skills/code/react_expo" ]; then
  for d in docs/.agents/skills/code/react_expo/*/; do
    if [ -d "$d" ]; then
      namafolder="$(basename "$d")"
      if [ -e ".agents/skills/$namafolder" ] || [ -L ".agents/skills/$namafolder" ]; then
        rm -rf -- ".agents/skills/$namafolder"
      fi
      ln -s "$PROJECT_DIR/$d" ".agents/skills/$namafolder"
      echo "Symlink dibuat: .agents/skills/$namafolder -> $d"
    fi
  done
fi

# Semua folder di docs/.agents/skills/code/global-code/ jadi symlink ke .agents/skills/ hanya saat mode code
if [ "$MODE" = "code" ] && [ -d "docs/.agents/skills/code/global-code" ]; then
  for d in docs/.agents/skills/code/global-code/*/; do
    if [ -d "$d" ]; then
      namafolder="$(basename "$d")"
      if [ -e ".agents/skills/$namafolder" ] || [ -L ".agents/skills/$namafolder" ]; then
        rm -rf -- ".agents/skills/$namafolder"
      fi
      ln -s "$PROJECT_DIR/$d" ".agents/skills/$namafolder"
      echo "Symlink dibuat: .agents/skills/$namafolder -> $d"
    fi
  done
fi

# .kilo2/commands dibuat sebagai folder (bukan symlink)
if [ -L .kilo2/commands ]; then
  rm -f .kilo2/commands
fi
mkdir -p .kilo2/commands
echo "Folder dibuat: .kilo2/commands"


# Semua file di docs/.kilo2/commands/code/ jadi symlink ke .kilo2/commands/ (hanya file, bukan folder), hanya saat mode code
if [ "$MODE" = "code" ] && [ -d "docs/.kilo2/commands/code" ]; then
  for f in docs/.kilo2/commands/code/*; do
    if [ -f "$f" ]; then
      namafile="$(basename "$f")"
      if [ -e ".kilo2/commands/$namafile" ] || [ -L ".kilo2/commands/$namafile" ]; then
        rm -rf -- ".kilo2/commands/$namafile"
      fi
      ln -s "$PROJECT_DIR/$f" ".kilo2/commands/$namafile"
      echo "Symlink dibuat: .kilo2/commands/$namafile -> $f"
    fi
  done
fi

# Semua file di docs/.kilo2/commands/global/ jadi symlink ke .kilo2/commands/ (hanya file, bukan folder)
if [ -d "docs/.kilo2/commands/global" ]; then
  for f in docs/.kilo2/commands/global/*; do
    if [ -f "$f" ]; then
      namafile="$(basename "$f")"
      if [ -e ".kilo2/commands/$namafile" ] || [ -L ".kilo2/commands/$namafile" ]; then
        rm -rf -- ".kilo2/commands/$namafile"
      fi
      ln -s "$PROJECT_DIR/$f" ".kilo2/commands/$namafile"
      echo "Symlink dibuat: .kilo2/commands/$namafile -> $f"
    fi
  done
fi

# settings.json selalu dibuat baik mode code maupun non-code
if [ -e ".vscode/settings.json" ] || [ -L ".vscode/settings.json" ]; then
  rm -rf -- ".vscode/settings.json"
fi
ln -s "$PROJECT_DIR/docs/.vscode/settings.json" ".vscode/settings.json"
echo "Symlink dibuat: .vscode/settings.json -> docs/.vscode/settings.json"

# docs/.prettierrc selalu dibuat sebagai symlink di root baik mode code maupun non-code
if [ -e ".prettierrc" ] || [ -L ".prettierrc" ]; then
  rm -rf -- ".prettierrc"
fi
ln -s "$PROJECT_DIR/docs/.prettierrc" ".prettierrc"
echo "Symlink dibuat: .prettierrc -> docs/.prettierrc"

# docs/script/.bash_aliases selalu dibuat sebagai symlink ke folder home, tanpa mengikuti flag/mode
if [ -e "$HOME/.bash_aliases" ] || [ -L "$HOME/.bash_aliases" ]; then
  rm -rf -- "$HOME/.bash_aliases"
fi
ln -s "$PROJECT_DIR/docs/script/.bash_aliases" "$HOME/.bash_aliases"
echo "Symlink dibuat: $HOME/.bash_aliases -> docs/script/.bash_aliases"
