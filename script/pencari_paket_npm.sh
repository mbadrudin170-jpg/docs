#!/usr/bin/env bash

set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"

# Variabel tampilan (ubah 1/0 sesuai kebutuhan)
tampil_nama=1
tampil_versi=1
tampil_deskripsi=1
tampil_link=1
tampil_homepage=1
tampil_repository=1
tampil_skor=0
tampil_likes=0
tampil_download=1
tampil_tags=1
tampil_tanggal=1

page=0
per_page=200
query_args=()

while [ $# -gt 0 ]; do
  case "$1" in
    --pages|--halaman|--page|-p)
      shift
      page="${1:-0}"
      ;;
    --per-page|--perpage|--limit)
      shift
      per_page="${1:-20}"
      ;;
    --sort|--urut|--sort-by)
      shift
      sort_by="${1:-download}"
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

sort_by="${sort_by:-download}"

if [ "${#query_args[@]}" -gt 1 ]; then
  last="${query_args[-1]}"
  if [[ "$last" =~ ^[0-9]+$ ]]; then
    page="$last"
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
      page="$last"
      unset 'query_args[-1]'
    fi
  fi
fi

if [ "${#query_args[@]}" -eq 0 ]; then
  echo "Kata kunci tidak boleh kosong." >&2
  exit 1
fi

query="${query_args[*]}"

OUT_FILE="$ROOT_DIR/docs/react_expo/hasil_paket_npm.md"

if [ -f "$OUT_FILE" ] && grep -Fxq "# $query" "$OUT_FILE"; then
  echo "Query \"$query\" sudah pernah dijalankan sebelumnya. Dihentikan."
  exit 0
fi

if ! [[ "$page" =~ ^[0-9]+$ ]] || [ "$page" -lt 0 ]; then
  page=0
fi
if ! [[ "$per_page" =~ ^[0-9]+$ ]] || [ "$per_page" -lt 1 ]; then
  per_page=20
fi
if [ "$per_page" -gt 100 ]; then
  per_page=100
fi

export QUERY="$query"
export PAGE="$page"
export PER_PAGE="$per_page"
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
import time
from datetime import datetime
from concurrent.futures import ThreadPoolExecutor, as_completed
import urllib.parse
import urllib.request

query = os.environ.get("QUERY", "").strip()
page = int(os.environ.get("PAGE", "0") or 0)
per_page = int(os.environ.get("PER_PAGE", "20") or 20)
sort_by = os.environ.get("SORT_BY", "download").lower()
out_file = os.environ.get("OUT_FILE", "")

def t(key):
    return os.environ.get(key, "0") == "1"

REGISTRY_SEARCH = "https://registry.npmjs.org/-/v1/search"

def fetch_json(url, payload=None):
    try:
        if payload is None:
            req = urllib.request.Request(url, headers={"User-Agent": "pencari-paket-npm/1.0"})
        else:
            data = json.dumps(payload).encode("utf-8")
            req = urllib.request.Request(url, data=data, headers={"Content-Type": "application/json", "User-Agent": "pencari-paket-npm/1.0"})
        with urllib.request.urlopen(req, timeout=30) as response:
            return json.load(response)
    except Exception:
        return None

# Ambil kandidat hasil pencarian registry npm (maks 250) lalu urutkan berdasarkan download mingguan
candidate_size = per_page
if candidate_size < 1:
    candidate_size = 20
if candidate_size > 100:
    candidate_size = 100

hits = []
url = REGISTRY_SEARCH + "?text=" + urllib.parse.quote_plus(query) + "&size=" + str(candidate_size) + "&from=" + str(page * per_page)
data = fetch_json(url)
if data:
    hits.extend(data.get("objects", []) or [])

def fetch_downloads(names):
    result = {}
    # non-scoped: batch
    non_scoped = [n for n in names if not n.startswith("@")]
    scoped = [n for n in names if n.startswith("@")]
    # batch non-scoped
    for i in range(0, len(non_scoped), 80):
        chunk = non_scoped[i:i+80]
        if not chunk:
            continue
        url = "https://api.npmjs.org/downloads/point/last-week/" + ",".join(urllib.parse.quote(n, safe="") for n in chunk)
        data = fetch_json(url)
        if isinstance(data, dict):
            for n in chunk:
                v = data.get(n)
                if isinstance(v, dict) and isinstance(v.get("downloads"), (int, float)):
                    result[n] = int(v.get("downloads") or 0)
                elif isinstance(v, dict) and isinstance(v.get("downloads"), (int, float)):
                    result[n] = int(v.get("downloads") or 0)
        time.sleep(0.5)
    # scoped: individual with retry (parallel)
    def fetch_one(n):
        enc = urllib.parse.quote(n, safe="")
        url = "https://api.npmjs.org/downloads/point/last-week/" + enc
        for attempt in range(3):
            data = fetch_json(url)
            if isinstance(data, dict) and isinstance(data.get("downloads"), (int, float)):
                return n, int(data.get("downloads") or 0)
            time.sleep(0.5 + attempt)
        return n, 0
    with ThreadPoolExecutor(max_workers=10) as ex:
        futures = [ex.submit(fetch_one, n) for n in scoped]
        for f in as_completed(futures):
            n, v = f.result()
            result[n] = v
    return result

names_for_dl = []
pkg_map = []
for h in hits:
    pkg = h.get("package") or {}
    name = pkg.get("name") or ""
    if not name:
        continue
    pkg_map.append((h, pkg, name))

downloads_map = fetch_downloads([x[2] for x in pkg_map])

items = []
for h, pkg, name in pkg_map:
    links = pkg.get("links") or {}
    items.append({
        "name": name,
        "version": pkg.get("version") or "",
        "desc": pkg.get("description") or "",
        "date": pkg.get("date") or "",
        "homepage": links.get("homepage") or "",
        "repository": links.get("repository") or "",
        "npm": links.get("npm") or ("https://www.npmjs.com/package/" + name),
        "keywords": pkg.get("keywords") or [],
        "downloads": downloads_map.get(name, 0),
    })

# Hanya paket yang diperbarui kurang dari 2 tahun
today = datetime.now().date()
try:
    cutoff = today.replace(year=today.year - 2)
except ValueError:
    cutoff = today.replace(year=today.year - 2, day=28)
filtered_items = []
for item in items:
    published = (item.get("date") or "").strip()
    try:
        published_date = datetime.fromisoformat(published.replace("Z", "+00:00")).date()
    except ValueError:
        published_date = None
    if published_date is not None and published_date >= cutoff:
        filtered_items.append(item)
items = filtered_items if filtered_items else items

if sort_by in ("download", "downloads", "weekly", "download"):
    items.sort(key=lambda x: x.get("downloads", 0), reverse=True)
elif sort_by == "nama":
    items.sort(key=lambda x: (x.get("name") or "").lower())
elif sort_by == "versi":
    items.sort(key=lambda x: (x.get("version") or ""), reverse=True)
elif sort_by == "tanggal":
    items.sort(key=lambda x: (x.get("date") or ""), reverse=True)

print(f"# {query}")
print("Mencari paket npm:", query)
print("Sumber: https://www.npmjs.com/search?page=" + str(page) + "&q=" + urllib.parse.quote_plus(query) + "&sortBy=downloads_weekly")
print("Halaman:", page)
print("Per halaman:", per_page)
print("Urutan:", sort_by)
print("Total hasil:", len(items))
print()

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
    if t("TAMPIL_LINK") and item["npm"]:
        print(f"  Link: {item['npm']}")
    if t("TAMPIL_HOMEPAGE") and item["homepage"]:
        print(f"  Homepage: {item['homepage']}")
    if t("TAMPIL_REPOSITORY") and item["repository"]:
        print(f"  Repository: {item['repository']}")
    if t("TAMPIL_TANGGAL") and item["date"]:
        print(f"  Diperbarui: {item['date'][:10]}")
    if t("TAMPIL_DOWNLOAD"):
        print(f"  Download mingguan: {item['downloads']}")
    if t("TAMPIL_TAGS") and item["keywords"]:
        print("  Tags: " + ", ".join(item["keywords"]))
    print()
PY
