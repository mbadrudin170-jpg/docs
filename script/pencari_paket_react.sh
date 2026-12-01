#!/usr/bin/env bash

set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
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

# Filter platform (1/0) - dipertahankan untuk kompatibilitas, tidak berlaku untuk pencarian docs
filter_web=1
filter_android=0
filter_ios=0

# Filter SDK (1/0) - dipertahankan untuk kompatibilitas
filter_sdk_flutter=0
filter_sdk_dart=0

# Urutan output: relevance, nama, versi, url
sort_by=relevance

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

# Dukung bentuk: pencari_paket_react.sh permission 2
if [ "${#query_args[@]}" -gt 1 ]; then
  last="${query_args[-1]}"
  if [[ "$last" =~ ^[0-9]+$ ]]; then
    pages="$last"
    unset 'query_args[-1]'
  fi
fi

if [ "${#query_args[@]}" -eq 0 ]; then
  printf "Masukkan kata kunci: "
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

OUT_FILE="$ROOT_DIR/docs/react_expo/hasil_paket_react.md"

# Cek apakah query sudah pernah dijalankan (cari baris "# <query>" di hasil)
if [ -f "$OUT_FILE" ] && grep -Fxq "# $query" "$OUT_FILE"; then
  echo "Query \"$query\" sudah pernah dijalankan sebelumnya. Dihentikan."
  exit 0
fi

if ! [[ "$pages" =~ ^[0-9]+$ ]] || [ "$pages" -lt 0 ]; then
  pages=0
fi

export QUERY="$query"
export PAGES="$pages"
export SORT_BY="$sort_by"
export OUT_FILE="$OUT_FILE"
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

python3 - <<'PY' >> "$OUT_FILE"
import json
import os
import html
import re
import urllib.parse
import urllib.request

query = os.environ.get("QUERY", "").strip()
pages = int(os.environ.get("PAGES", "0") or 0)
sort_by = os.environ.get("SORT_BY", "relevance").lower()
out_file = os.environ.get("OUT_FILE", "")

def t(key):
    return os.environ.get(key, "0") == "1"

ALGOLIA_APP = "8TDSE0OHGQ"
ALGOLIA_KEY = "83cd239c72f9f8b0ed270a04b1185288"
ALGOLIA_INDEX = "react-native-v2"
ALGOLIA_URL = "https://" + ALGOLIA_APP + "-dsn.algolia.net/1/indexes/" + ALGOLIA_INDEX + "/query"

def fetch_json(url, payload=None):
    try:
        if payload is None:
            req = urllib.request.Request(url)
        else:
            data = json.dumps(payload).encode("utf-8")
            req = urllib.request.Request(url, data=data, headers={"Content-Type": "application/json"})
        req.add_header("X-Algolia-Application-Id", ALGOLIA_APP)
        req.add_header("X-Algolia-API-Key", ALGOLIA_KEY)
        with urllib.request.urlopen(req, timeout=30) as response:
            return json.load(response)
    except Exception:
        return None

# Ambil semua halaman hasil pencarian Algolia
hits = []
p = 0
while True:
    if pages > 0 and p >= pages:
        break
    payload = {"query": query, "page": p, "hitsPerPage": 50}
    data = fetch_json(ALGOLIA_URL, payload)
    if not data:
        break
    page_hits = data.get("hits", []) or []
    if not page_hits:
        break
    hits.extend(page_hits)
    nb_pages = data.get("nbPages", 0) or 0
    p += 1
    if pages == 0 and p >= nb_pages:
        break

def normalize_url(u):
    return (u or "").strip()

def version_from_url(u):
    m = re.search(r"/docs/(next|current|[0-9]+\.[0-9]+)/", u or "")
    if m:
        return m.group(1)
    if "/docs/" in (u or "") and not re.search(r"/docs/[0-9]", u or "") and "/docs/next/" not in (u or ""):
        # current (no version segment)
        m2 = re.search(r"/docs/([^/]+)$", u or "")
        if m2:
            return "current"
    return ""

def doc_key(u):
    # Dedup by slug tanpa segmen versi
    u = u or ""
    u = u.split("#")[0]
    # hapus segmen versi
    u = re.sub(r"/docs/(next|[0-9]+\.[0-9]+)/", "/docs/", u)
    return u

# Dedup berdasarkan slug dokumen (pertahankan urutan relevansi)
seen = set()
items = []
for h in hits:
    url = h.get("url") or h.get("url_without_anchor") or ""
    key = doc_key(url)
    if key in seen:
        continue
    seen.add(key)
    hierarchy = h.get("hierarchy") or {}
    # judul = level terdalam yang tidak kosong
    title = ""
    for lvl in ("lvl6", "lvl5", "lvl4", "lvl3", "lvl2", "lvl1", "lvl0"):
        v = hierarchy.get(lvl)
        if v:
            title = v
            break
    if not title:
        title = (h.get("type") or "").strip() or url
    content = h.get("content") or ""
    # bersihkan tag html jika ada
    content = re.sub(r"<[^>]+>", "", content).strip()
    content = html.unescape(content)
    items.append({
        "title": title,
        "url": url,
        "content": content,
        "version": version_from_url(url),
        "type": h.get("type") or "",
    })

# Sort
if sort_by == "nama":
    items.sort(key=lambda x: (x.get("title") or "").lower())
elif sort_by == "versi":
    items.sort(key=lambda x: (x.get("version") or ""), reverse=True)
elif sort_by == "url":
    items.sort(key=lambda x: (x.get("url") or "").lower())

print(f"# {query}")
print("Mencari dokumentasi:", query)
print("Sumber: https://reactnative.dev/search?q=" + urllib.parse.quote_plus(query))
if pages > 0:
    print("Jumlah halaman:", pages)
else:
    print("Jumlah halaman: semua")
print("Urutan:", sort_by)
print("Total hasil:", len(items))
print()

for item in items:
    title = item["title"]
    line = ""
    if t("TAMPIL_NAMA"):
        line += title
    if t("TAMPIL_VERSI") and item["version"]:
        if line:
            line += f" ({item['version']})"
        else:
            line += item["version"]
    if t("TAMPIL_DESKRIPSI") and item["content"]:
        if line:
            line += f" - {item['content']}"
        else:
            line += item["content"]
    if line:
        print("- " + line)
    if t("TAMPIL_LINK") and item["url"]:
        print(f"  Link: {item['url']}")
    if t("TAMPIL_HOMEPAGE"):
        pass
    if t("TAMPIL_REPOSITORY"):
        pass
    if t("TAMPIL_TANGGAL"):
        pass

PY