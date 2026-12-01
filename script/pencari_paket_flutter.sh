#!/usr/bin/env bash

set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
# Variabel tampilan (ubah 1/0 sesuai kebutuhan)
tampil_nama=1
tampil_versi=1
tampil_deskripsi=1
tampil_link=1
tampil_homepage=0
tampil_repository=
tampil_skor=1
tampil_likes=1
tampil_download=1
tampil_tags=0
tampil_tanggal=1

# Filter platform (1/0)
filter_web=1
filter_android=0
filter_ios=0

# Filter SDK (1/0)
filter_sdk_flutter=1
filter_sdk_dart=0

# Urutan output: relevance, nama, versi, tanggal, likes, skor, download
sort_by=download

pages=0
query_args=()

while [ $# -gt 0 ]; do
  case "$1" in
    --pages|--halaman|--page|-p)
      shift
      pages="${1:-0}"
      ;;
    --sort|--urut|--sort-by)
      shift
      sort_by="${1:-relevance}"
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
    --sdk-flutter) filter_sdk_flutter=1 ;;
    --no-sdk-flutter) filter_sdk_flutter=0 ;;
    --sdk-dart) filter_sdk_dart=1 ;;
    --no-sdk-dart) filter_sdk_dart=0 ;;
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
      filter_sdk_flutter=1
      filter_sdk_dart=1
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

# Dukung bentuk: pencari_paket_flutter.sh music 2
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

query="${query_args[*]}"

# Cek apakah query sudah pernah dijalankan (cari baris "# <query>" di hasil)
if [ -f "$ROOT_DIR/docs/flutter/hasil_paket.md" ] && grep -Fxq "# $query" "$ROOT_DIR/docs/flutter/hasil_paket.md"; then
  echo "Query \"$query\" sudah pernah dijalankan sebelumnya. Dihentikan."
  exit 0
fi

if ! [[ "$pages" =~ ^[0-9]+$ ]] || [ "$pages" -lt 0 ]; then
  pages=0
fi

export QUERY="$query"
export PAGES="$pages"
export SORT_BY="$sort_by"
export FILTER_WEB="$filter_web"
export FILTER_ANDROID="$filter_android"
export FILTER_IOS="$filter_ios"
export FILTER_SDK_FLUTTER="$filter_sdk_flutter"
export FILTER_SDK_DART="$filter_sdk_dart"
export TAMPIL_NAMA="$tampil_nama"
export TAMPIL_VERSI="$tampil_versi"
export TAMPIL_DESKRIPSI="$tampil_deskripsi"
export TAMPIL_LINK="$tampil_link"
export TAMPIL_HOMEPAGE="$tampil_homepage"
export TAMPIL_REPOSITORY="$tampil_repository"
export TAMPIL_SKOR="$tampil_skor"
export TAMPIL_LIKES="$tampil_likes"
export TAMPIL_DOWNLOAD="$tampil_download"
export TAMPIL_TAGS="$tampil_tags"
export TAMPIL_TANGGAL="$tampil_tanggal"

python3 - <<'PY' >> "$ROOT_DIR/docs/flutter/hasil_paket.md"
import json
import os
from datetime import datetime, date
import urllib.parse
import urllib.request

query = os.environ.get("QUERY", "").strip()
pages = int(os.environ.get("PAGES", "0") or 0)
sort_by = os.environ.get("SORT_BY", "relevance").lower()

filters = []
if os.environ.get("FILTER_WEB") == "1":
    filters.append("platform:web")
if os.environ.get("FILTER_ANDROID") == "1":
    filters.append("platform:android")
if os.environ.get("FILTER_IOS") == "1":
    filters.append("platform:ios")
if os.environ.get("FILTER_SDK_FLUTTER") == "1":
    filters.append("sdk:flutter")
if os.environ.get("FILTER_SDK_DART") == "1":
    filters.append("sdk:dart")

search_query = " ".join(filters + [query]).strip()

def t(key):
    return os.environ.get(key, "0") == "1"

def fetch_json(url):
    try:
        with urllib.request.urlopen(url, timeout=30) as response:
            return json.load(response)
    except Exception:
        return None

# Ambil semua halaman hasil pencarian
names = []
p = 1
while True:
    if pages > 0 and p > pages:
        break
    url = "https://pub.dev/api/search?q=" + urllib.parse.quote_plus(search_query)
    if p > 1:
        url += "&page=" + str(p)
    data = fetch_json(url)
    if not data:
        break
    page_names = [x.get("package") for x in data.get("packages", []) if x.get("package")]
    if not page_names:
        break
    names.extend(page_names)
    p += 1

url = "https://pub.dev/packages?q=" + urllib.parse.quote_plus(search_query)

print(f"# {query}")
print("Mencari paket:", search_query)
print("URL:", url)
if pages > 0:
    print("Jumlah halaman:", pages)
else:
    print("Jumlah halaman: semua")
print("Urutan:", sort_by)

need_detail = True
need_score = any(t(k) for k in ("TAMPIL_SKOR", "TAMPIL_LIKES", "TAMPIL_DOWNLOAD", "TAMPIL_TAGS"))

items = []
for name in names:
    item = {"name": name, "version": "", "desc": "", "homepage": "", "repository": "", "published": "", "score": {}}
    if need_detail or need_score:
        info = fetch_json("https://pub.dev/api/packages/" + name)
        if info:
            latest = info.get("latest", {}) or {}
            item["version"] = latest.get("version") or ""
            pubspec = latest.get("pubspec") or {}
            item["desc"] = pubspec.get("description") or ""
            item["homepage"] = pubspec.get("homepage") or ""
            item["repository"] = pubspec.get("repository") or ""
            item["published"] = latest.get("published") or ""
        if need_score:
            score = fetch_json("https://pub.dev/api/packages/" + name + "/score")
            if score:
                item["score"] = score
    items.append(item)

# Hanya paket yang diperbarui kurang dari 3 tahun
today = datetime.now().date()
try:
    cutoff = today.replace(year=today.year - 3)
except ValueError:
    cutoff = today.replace(year=today.year - 3, day=28)
filtered_items = []
for item in items:
    published = (item.get("published") or "").strip()
    try:
        published_date = datetime.fromisoformat(published.replace("Z", "+00:00")).date()
    except ValueError:
        published_date = None
    if published_date is not None and published_date >= cutoff:
        filtered_items.append(item)
items = filtered_items

if sort_by == "nama":
    items.sort(key=lambda x: (x.get("name") or "").lower())
elif sort_by == "versi":
    items.sort(key=lambda x: (x.get("version") or ""), reverse=True)
elif sort_by == "tanggal":
    items.sort(key=lambda x: (x.get("published") or ""), reverse=True)
elif sort_by == "likes":
    items.sort(key=lambda x: (x.get("score") or {}).get("likeCount") or 0, reverse=True)
elif sort_by == "skor":
    items.sort(key=lambda x: (x.get("score") or {}).get("grantedPoints") or 0, reverse=True)
elif sort_by == "download":
    items.sort(key=lambda x: (x.get("score") or {}).get("downloadCount30Days") or 0, reverse=True)

for item in items:
    name = item["name"]
    line = ""
    if t("TAMPIL_NAMA"):
        line += name
    if t("TAMPIL_VERSI") and item["version"]:
        if line:
            line += f" ({item['version']})"
        else:
            line += item["version"]
    if t("TAMPIL_DESKRIPSI") and item["desc"]:
        if line:
            line += f" - {item['desc']}"
        else:
            line += item["desc"]
    if line:
        print("- " + line)
    if t("TAMPIL_LINK"):
        print(f"  Link: https://pub.dev/packages/{name}")
    if t("TAMPIL_HOMEPAGE") and item["homepage"]:
        print(f"  Homepage: {item['homepage']}")
    if t("TAMPIL_REPOSITORY") and item["repository"]:
        print(f"  Repository: {item['repository']}")
    if t("TAMPIL_TANGGAL") and item["published"]:
        print(f"  Diperbarui: {item['published'][:10]}")
    score = item["score"] or {}
    extra = []
    if t("TAMPIL_SKOR") and "grantedPoints" in score:
        extra.append(f"Skor: {score.get('grantedPoints') or 0}/{score.get('maxPoints') or 0}")
    if t("TAMPIL_LIKES") and "likeCount" in score:
        extra.append(f"Likes: {score.get('likeCount') or 0}")
    if t("TAMPIL_DOWNLOAD") and "downloadCount30Days" in score:
        extra.append(f"Download 30 hari: {score.get('downloadCount30Days') or 0}")
    if extra:
        print("  " + " | ".join(extra))
    if t("TAMPIL_TAGS") and score.get("tags"):
        print("  Tags: " + ", ".join(score.get("tags", [])))

PY
