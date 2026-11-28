#!/usr/bin/env bash

set -euo pipefail

# Variabel tampilan (ubah 1/0 sesuai kebutuhan)
tampil_nama=1
tampil_versi=1
tampil_deskripsi=1
tampil_link=1
tampil_homepage=0
tampil_repository=0
tampil_skor=0
tampil_likes=0
tampil_download=0
tampil_tags=0
tampil_tanggal=0

# Filter platform (1/0)
filter_web=1
filter_android=0
filter_ios=0

pages=10
query_args=()

while [ $# -gt 0 ]; do
  case "$1" in
    --pages|--halaman|--page|-p)
      shift
      pages="${1:-0}"
      ;;
    --nama) tampil_nama=1 ;;
    --no-nama) tampil_nama=0 ;;
    --versi) tampil_versi=1 ;;
    --no-versi) tampil_versi=0 ;;
    --deskripsi) tampil_deskripsi=1 ;;
    --no-deskripsi) tampil_deskripsi=0 ;;
    --link) tampil_link=1 ;;
    --no-link) tampil_link=0 ;;
    --homepage) tampil_homepage=1 ;;
    --no-homepage) tampil_homepage=0 ;;
    --repository) tampil_repository=1 ;;
    --no-repository) tampil_repository=0 ;;
    --skor) tampil_skor=1 ;;
    --no-skor) tampil_skor=0 ;;
    --likes) tampil_likes=1 ;;
    --no-likes) tampil_likes=0 ;;
    --download) tampil_download=1 ;;
    --no-download) tampil_download=0 ;;
    --tags) tampil_tags=1 ;;
    --no-tags) tampil_tags=0 ;;
    --tanggal) tampil_tanggal=1 ;;
    --no-tanggal) tampil_tanggal=0 ;;
    --web) filter_web=1 ;;
    --no-web) filter_web=0 ;;
    --android) filter_android=1 ;;
    --no-android) filter_android=0 ;;
    --ios) filter_ios=1 ;;
    --no-ios) filter_ios=0 ;;
    --all)
      tampil_nama=1
      tampil_versi=1
      tampil_deskripsi=1
      tampil_link=1
      tampil_homepage=1
      tampil_repository=1
      tampil_skor=1
      tampil_likes=1
      tampil_download=1
      tampil_tags=1
      tampil_tanggal=1
      filter_web=1
      filter_android=1
      filter_ios=1
      ;;
    --ringkas|--names-only)
      tampil_versi=0
      tampil_deskripsi=0
      tampil_link=0
      tampil_homepage=0
      tampil_repository=0
      tampil_skor=0
      tampil_likes=0
      tampil_download=0
      tampil_tags=0
      tampil_tanggal=0
      ;;
    --detail|-d)
      tampil_nama=1
      tampil_versi=1
      tampil_deskripsi=1
      tampil_link=1
      ;;
    *)
      query_args+=("$1")
      ;;
  esac
  shift
done

# Dukung bentuk: pencari_paket.sh music 2
if [ "${#query_args[@]}" -gt 1 ]; then
  last="${query_args[-1]}"
  if [[ "$last" =~ ^[0-9]+$ ]]; then
    pages="$last"
    unset 'query_args[-1]'
  fi
fi

if [ "${#query_args[@]}" -eq 0 ]; then
  printf "Masukkan kata kunci paket: "
  read -r line
  read -r -a query_args <<< "$line"
  if [ "${#query_args[@]}" -gt 1 ]; then
    last="${query_args[-1]}"
    if [[ "$last" =~ ^[0-9]+$ ]]; then
      pages="$last"
      unset 'query_args[-1]'
    fi
  fi
fi

if [ "${#query_args[@]}" -eq 0 ]; then
  echo "Kata kunci tidak boleh kosong." >&2
  exit 1
fi

if ! [[ "$pages" =~ ^[0-9]+$ ]] || [ "$pages" -lt 0 ]; then
  pages=0
fi

query="${query_args[*]}"
search_query="$query"
if [ "$filter_web" = "1" ]; then
  search_query="$search_query platform:web"
fi
if [ "$filter_android" = "1" ]; then
  search_query="$search_query platform:android"
fi
if [ "$filter_ios" = "1" ]; then
  search_query="$search_query platform:ios"
fi
search_query="${search_query# }"
encoded="$(python3 -c 'import urllib.parse,sys; print(urllib.parse.quote_plus(sys.argv[1]))' "$search_query")"
url="https://pub.dev/packages?q=${encoded}"

echo "Mencari paket: $search_query"
echo "URL: $url"
if [ "$pages" -gt 0 ]; then
  echo "Jumlah halaman: $pages"
else
  echo "Jumlah halaman: semua"
fi

export tampil_nama tampil_versi tampil_deskripsi tampil_link tampil_homepage tampil_repository tampil_skor tampil_likes tampil_download tampil_tags tampil_tanggal filter_web filter_android filter_ios

need_score=0
if [ "$tampil_skor" = "1" ] || [ "$tampil_likes" = "1" ] || [ "$tampil_download" = "1" ] || [ "$tampil_tags" = "1" ]; then
  need_score=1
fi

if command -v curl >/dev/null 2>&1; then
  p=1
  while true; do
    if [ "$pages" -gt 0 ] && [ "$p" -gt "$pages" ]; then
      break
    fi
    if [ "$p" -eq 1 ]; then
      api_url="https://pub.dev/api/search?q=${encoded}"
    else
      api_url="https://pub.dev/api/search?q=${encoded}&page=${p}"
    fi
    json="$(curl -fsSL "$api_url" 2>/dev/null || true)"
    if [ -z "${json:-}" ]; then
      break
    fi
    names="$(printf '%s' "$json" | python3 -c 'import json,sys
try:
    data=json.load(sys.stdin)
except Exception:
    sys.exit(0)
for item in data.get("packages", []):
    print(item.get("package",""))
')"
    if [ -z "$names" ]; then
      break
    fi
    while IFS= read -r name; do
      [ -z "$name" ] && continue
      need_detail=0
      if [ "$tampil_versi" = "1" ] || [ "$tampil_deskripsi" = "1" ] || [ "$tampil_link" = "1" ] || [ "$tampil_homepage" = "1" ] || [ "$tampil_repository" = "1" ] || [ "$tampil_tanggal" = "1" ]; then
        need_detail=1
      fi
      if [ "$need_detail" -eq 1 ] || [ "$need_score" -eq 1 ]; then
        info="$(curl -fsSL "https://pub.dev/api/packages/${name}" 2>/dev/null || true)"
        score_json=""
        if [ "$need_score" -eq 1 ]; then
          score_json="$(curl -fsSL "https://pub.dev/api/packages/${name}/score" 2>/dev/null || true)"
        fi
        if [ -n "$info" ]; then
          info_file="$(mktemp)"
          score_file="$(mktemp)"
          printf '%s' "$info" > "$info_file"
          printf '%s' "$score_json" > "$score_file"
          PKG="$name" INFO_FILE="$info_file" SCORE_FILE="$score_file" python3 - <<'PY'
import json, os
name = os.environ["PKG"]
try:
    with open(os.environ["INFO_FILE"], "r", encoding="utf-8") as f:
        data = json.load(f)
except Exception:
    print("-", name)
    raise SystemExit(0)
score = {}
raw_score_path = os.environ.get("SCORE_FILE", "")
if raw_score_path:
    try:
        with open(raw_score_path, "r", encoding="utf-8") as f:
            score = json.load(f)
    except Exception:
        score = {}
latest = data.get("latest", {})
version = latest.get("version", "")
desc = latest.get("pubspec", {}).get("description", "")
homepage = latest.get("pubspec", {}).get("homepage", "")
repository = latest.get("pubspec", {}).get("repository", "")
published = latest.get("published", "")

tn = os.environ.get("tampil_nama", "1") == "1"
tv = os.environ.get("tampil_versi", "1") == "1"
td = os.environ.get("tampil_deskripsi", "1") == "1"
tl = os.environ.get("tampil_link", "1") == "1"
th = os.environ.get("tampil_homepage", "0") == "1"
tr = os.environ.get("tampil_repository", "0") == "1"
ts = os.environ.get("tampil_skor", "0") == "1"
tk = os.environ.get("tampil_likes", "0") == "1"
tdl = os.environ.get("tampil_download", "0") == "1"
tt = os.environ.get("tampil_tags", "0") == "1"
tg = os.environ.get("tampil_tanggal", "0") == "1"

line = ""
if tn:
    line += name
if tv and version:
    if line:
        line += f" ({version})"
    else:
        line += version
if td and desc:
    if line:
        line += f" - {desc}"
    else:
        line += desc
if line:
    print("- " + line)
if tl:
    print(f"  Link: https://pub.dev/packages/{name}")
if th and homepage:
    print(f"  Homepage: {homepage}")
if tr and repository:
    print(f"  Repository: {repository}")
if tg and published:
    print(f"  Diperbarui: {published[:10]}")
extra = []
if ts and "grantedPoints" in score:
    extra.append(f"Skor: {score.get('grantedPoints')}/{score.get('maxPoints')}")
if tk and "likeCount" in score:
    extra.append(f"Likes: {score.get('likeCount')}")
if tdl and "downloadCount30Days" in score:
    extra.append(f"Download 30 hari: {score.get('downloadCount30Days')}")
if extra:
    print("  " + " | ".join(extra))
if tt and score.get("tags"):
    print("  Tags: " + ", ".join(score.get("tags", [])))
PY
          rm -f "$info_file" "$score_file"
        else
          if [ "$tampil_nama" = "1" ]; then
            echo "- $name"
          fi
        fi
      else
        if [ "$tampil_nama" = "1" ]; then
          echo "- $name"
        fi
      fi
    done <<< "$names"
    p=$((p+1))
  done
fi

python3 -c 'import webbrowser,sys; webbrowser.open(sys.argv[1])' "$url" >/dev/null 2>&1 || true
