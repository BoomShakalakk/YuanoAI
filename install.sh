#!/bin/bash
# 袁宇宙AI · macOS 终端安装
# 用法（任选其一）：
#   curl -fsSL https://raw.githubusercontent.com/Panghooo/YuanoAI/main/install.sh | bash
#   bash install.sh          （可加 YJ_DIR=/目标目录 指定解压位置）
# 做的事：取最新版包 → 核对大小与 SHA256 → 解压到固定目录 → 把面板装进 Photoshop 的 Plug-ins → 拉起后台助手
set -euo pipefail

RAW="https://raw.githubusercontent.com/Panghooo/YuanoAI/main"
CDN="https://cdn.jsdelivr.net/gh/Panghooo/YuanoAI@main"
DIR="${YJ_DIR:-$HOME/Documents/袁宇宙AI-Mac}"

say() { echo "[袁宇宙AI] $*"; }
die() { echo "[袁宇宙AI] $*" >&2; exit 1; }
fetch() { curl -fsSL --max-time 60 "$RAW/$1" -o "$2" || curl -fsSL --max-time 60 "$CDN/$1" -o "$2"; }

command -v curl >/dev/null 2>&1 || die "缺少 curl"
command -v unzip >/dev/null 2>&1 || die "缺少 unzip"

NODE="$(command -v node || true)"
if [ -z "$NODE" ] && [ -x /opt/homebrew/bin/node ]; then NODE=/opt/homebrew/bin/node; fi
if [ -z "$NODE" ] && [ -x /usr/local/bin/node ]; then NODE=/usr/local/bin/node; fi
[ -n "$NODE" ] || die "需要 Node.js 22 或更新版本：https://nodejs.org/zh-cn/download 或 brew install node"
MAJOR="$("$NODE" -e 'process.stdout.write(process.versions.node.split(".")[0])')"
[ "$MAJOR" -ge 22 ] || die "Node.js 版本太旧（$("$NODE" -v)），需要 22 或更新：brew upgrade node"

TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT

say "读取更新清单…"
fetch update.json "$TMP/update.json" || die "取不到 update.json（检查网络或代理后重试）"
INFO="$("$NODE" -e '
const m = JSON.parse(require("fs").readFileSync(process.argv[1], "utf8"));
const mb = m.builds && m.builds.mac;
const b = mb || m;
if (m.builds && !mb) { console.error("清单里没有 macOS 包"); process.exit(1); }
const p = String(mb ? (mb.platform || "mac") : (m.platform || "mac")).toLowerCase();
if (p !== "mac") { console.error("清单里没有 macOS 包：" + p + " 版清单不含 macOS 包"); process.exit(1); }
const u = b.urls || [];
process.stdout.write([b.version, b.size, b.sha256, u[0] || b.url, u[1] || ""].join(" "));
' "$TMP/update.json")" || die "更新清单里没有 macOS 包"

read -r VER SIZE SHA URL1 URL2 <<< "$INFO"
[ -n "${VER:-}" ] || die "更新清单里没有 macOS 包"
say "目标版本 $VER"

say "下载安装包…"
curl -fsSL --max-time 900 "$URL1" -o "$TMP/app.zip" || curl -fsSL --max-time 900 "${URL2:-$URL1}" -o "$TMP/app.zip" || die "下载失败"

[ -f "$TMP/app.zip" ] || die "下载失败"
REAL_SIZE="$(stat -f%z "$TMP/app.zip")"
if [ -n "${SIZE:-}" ] && [ "$REAL_SIZE" != "$SIZE" ]; then die "包大小不对：期望 $SIZE 字节，实际 $REAL_SIZE 字节，已中止"; fi
REAL_SHA="$(shasum -a 256 "$TMP/app.zip" | awk '{print $1}')"
if [ -n "${SHA:-}" ] && [ "$REAL_SHA" != "$SHA" ]; then die "SHA256 校验不通过，已中止"; fi
say "包校验通过"

mkdir -p "$TMP/ex"
unzip -q "$TMP/app.zip" -d "$TMP/ex" || die "解压失败"
ROOT=""
for d in "$TMP/ex"/*/; do ROOT="${d%/}"; break; done
[ -n "$ROOT" ] && [ -d "$ROOT" ] || die "包结构不对：解压后没找到插件文件夹"

if [ -d "$DIR" ]; then
  say "已存在 $DIR，覆盖更新…"
  mkdir -p "$DIR"
  ( cd "$ROOT" && tar cf - . ) | ( cd "$DIR" && tar xf - )
else
  mkdir -p "$(dirname "$DIR")"
  mv "$ROOT" "$DIR"
fi
chmod +x "$DIR"/*.command 2>/dev/null || true
say "已解压到 $DIR"

cd "$DIR"
if "$NODE" install.mjs; then
  say "面板已装进 Photoshop 的 Plug-ins"
else
  die "面板没装进 Photoshop 的 Plug-ins，原因见 $DIR/安装.log；若提示权限不足，改用：sudo bash install.sh"
fi
"$NODE" mac-launch.mjs --start || die "助手没能起来，详见上面的输出"
say "安装完成"
say "打开 Photoshop → 插件 → 袁宇宙 AI；首次打开会自动建好工作目录（文档 / SmartEdit-Work）"
say "在「设置」里扫码登录即梦、连接 ChatGPT，就能开始出图"
