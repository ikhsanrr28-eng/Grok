<!DOCTYPE html>
<html lang="id">
<head>
<meta charset="UTF-8" />
<meta name="viewport" content="width=device-width, initial-scale=1" />
<title>My Drive</title>
<style>
  * { box-sizing: border-box; margin: 0; padding: 0; }
  body {
    font-family: system-ui, -apple-system, "Segoe UI", Roboto, sans-serif;
    background: #f5f6f8; color: #111;
    min-height: 100vh;
  }

  header {
    background: #fff;
    border-bottom: 1px solid #e5e7eb;
    position: sticky; top: 0; z-index: 10;
  }
  .header-inner {
    max-width: 1100px; margin: 0 auto;
    display: flex; align-items: center; gap: 12px;
    padding: 14px 20px;
  }
  h1 { font-size: 18px; font-weight: 600; }
  #search {
    flex: 1; border: 1px solid #ddd; border-radius: 8px;
    padding: 8px 12px; font-size: 14px; outline: none;
  }
  #search:focus { border-color: #2563eb; }
  .btn {
    background: #2563eb; color: #fff; border: none;
    padding: 8px 14px; border-radius: 8px; cursor: pointer;
    font-size: 14px; font-weight: 500;
  }
  .btn:hover { background: #1d4ed8; }
  .btn:disabled { background: #94a3b8; cursor: not-allowed; }
  .btn-ghost {
    background: #fff; color: #111;
    border: 1px solid #ddd;
  }
  .btn-ghost:hover { background: #f3f4f6; }

  main { max-width: 1100px; margin: 0 auto; padding: 20px; }

  #stats {
    font-size: 13px; color: #666;
    margin-bottom: 16px;
  }

  .empty {
    text-align: center; color: #888;
    padding: 80px 20px; font-size: 15px; line-height: 1.7;
  }
  .empty b { color: #2563eb; }

  .grid {
    display: grid;
    grid-template-columns: repeat(auto-fill, minmax(220px, 1fr));
    gap: 16px;
  }
  .card {
    background: #fff; border-radius: 10px; overflow: hidden;
    border: 1px solid #e5e7eb;
    cursor: pointer;
    transition: box-shadow .15s;
  }
  .card:hover { box-shadow: 0 4px 12px rgba(0,0,0,.08); }
  .thumb {
    aspect-ratio: 16/9; background: #111;
    display: flex; align-items: center; justify-content: center;
    color: #555; font-size: 32px; position: relative;
  }
  .thumb img { width: 100%; height: 100%; object-fit: cover; }
  .duration {
    position: absolute; bottom: 6px; right: 6px;
    background: rgba(0,0,0,.75); color: #fff;
    font-size: 11px; padding: 2px 6px; border-radius: 4px;
  }
  .card-body { padding: 10px 12px; }
  .card-title {
    font-size: 14px; font-weight: 500;
    overflow: hidden; text-overflow: ellipsis; white-space: nowrap;
  }
  .card-meta { font-size: 12px; color: #888; margin-top: 3px; }
  .card-actions {
    position: absolute; top: 6px; right: 6px;
    display: none; gap: 6px;
  }
  .card:hover .card-actions { display: flex; }
  .icon-btn {
    background: rgba(0,0,0,.75); color: #fff; border: none;
    width: 26px; height: 26px; border-radius: 5px;
    cursor: pointer; font-size: 13px;
    display: flex; align-items: center; justify-content: center;
    padding: 0;
  }
  .icon-btn:hover { background: #2563eb; }
  .icon-btn.danger:hover { background: #dc2626; }

  /* Player */
  .modal {
    display: none; position: fixed; inset: 0; z-index: 100;
    background: rgba(0,0,0,.9);
    align-items: center; justify-content: center;
    padding: 20px;
  }
  .modal.open { display: flex; }
  .modal-inner {
    max-width: 900px; width: 100%;
    display: flex; flex-direction: column; gap: 12px;
  }
  .modal video {
    width: 100%; max-height: 75vh;
    background: #000; border-radius: 6px;
  }
  .modal-bar {
    display: flex; align-items: center;
    justify-content: space-between; gap: 12px;
  }
  .modal-title {
    color: #fff; font-size: 15px; font-weight: 500;
    overflow: hidden; text-overflow: ellipsis; white-space: nowrap;
    flex: 1;
  }
  .modal-actions { display: flex; gap: 8px; flex-shrink: 0; }

  /* Progress */
  #progress {
    display: none; position: fixed;
    bottom: 20px; right: 20px; z-index: 50;
    background: #fff; border-radius: 10px;
    box-shadow: 0 6px 20px rgba(0,0,0,.15);
    padding: 12px 16px; min-width: 280px;
  }
  #progress.open { display: block; }
  #progress-name {
    font-size: 13px; margin-bottom: 8px;
    overflow: hidden; text-overflow: ellipsis; white-space: nowrap;
  }
  #progress-bar {
    height: 6px; background: #e5e7eb;
    border-radius: 3px; overflow: hidden;
  }
  #progress-fill {
    height: 100%; background: #2563eb;
    width: 0%; transition: width .15s;
  }

  /* Toast */
  #toast {
    position: fixed; bottom: 20px; left: 50%;
    transform: translateX(-50%) translateY(80px);
    background: #111; color: #fff; padding: 10px 18px;
    border-radius: 6px; font-size: 13px;
    opacity: 0; transition: all .25s;
    z-index: 200; pointer-events: none;
  }
  #toast.show { opacity: 1; transform: translateX(-50%) translateY(0); }

  /* Dropzone */
  body.dragover::after {
    content: "Lepas file di sini";
    position: fixed; inset: 0; z-index: 90;
    background: rgba(37,99,235,.85);
    color: #fff; font-size: 24px; font-weight: 600;
    display: flex; align-items: center; justify-content: center;
    pointer-events: none;
  }

  @media (max-width: 600px) {
    h1 { display: none; }
    .grid { grid-template-columns: repeat(auto-fill, minmax(150px, 1fr)); gap: 10px; }
    .header-inner { padding: 10px 14px; gap: 8px; }
  }
</style>
</head>
<body>

<header>
  <div class="header-inner">
    <h1>My Drive</h1>
    <input id="search" type="search" placeholder="Cari video…" />
    <button class="btn" id="upload-btn">Upload</button>
    <button class="btn btn-ghost" id="backup-btn" title="Unduh semua video">Backup</button>
    <input id="file-input" type="file" accept="video/*" multiple hidden />
  </div>
</header>

<main>
  <div id="stats"></div>
  <div id="grid" class="grid"></div>
  <div id="empty" class="empty">
    Belum ada video.<br />
    Klik <b>Upload</b> atau seret file ke sini.
  </div>
</main>

<!-- Player -->
<div class="modal" id="modal">
  <div class="modal-inner">
    <div class="modal-bar">
      <div class="modal-title" id="modal-title"></div>
      <div class="modal-actions">
        <button class="btn btn-ghost" id="modal-dl">Download</button>
        <button class="btn" id="modal-close">Tutup</button>
      </div>
    </div>
    <video id="modal-video" controls playsinline></video>
  </div>
</div>

<!-- Progress -->
<div id="progress">
  <div id="progress-name"></div>
  <div id="progress-bar"><div id="progress-fill"></div></div>
</div>

<div id="toast"></div>

<script type="module">
// =====================================================================
//  STORAGE — OPFS untuk file, IndexedDB untuk metadata
// =====================================================================

const DB = "drive";
const STORE = "videos";
let db;

const openDB = () => new Promise((res, rej) => {
  const req = indexedDB.open(DB, 1);
  req.onupgradeneeded = () => {
    req.result.createObjectStore(STORE, { keyPath: "id" });
  };
  req.onsuccess = () => res(req.result);
  req.onerror = () => rej(req.error);
});

const tx = (mode, fn) => new Promise((res, rej) => {
  const t = db.transaction(STORE, mode);
  const s = t.objectStore(STORE);
  let out;
  try { out = fn(s); } catch (e) { rej(e); return; }
  t.oncomplete = () => res(out);
  t.onerror = () => rej(t.error);
});

const addMeta    = (r) => tx("readwrite", s => s.put(r));
const getAllMeta = () => new Promise((res, rej) => {
  const t = db.transaction(STORE, "readonly");
  const r = t.objectStore(STORE).getAll();
  r.onsuccess = () => res(r.result);
  r.onerror = () => rej(r.error);
});
const getMeta    = (id) => new Promise((res, rej) => {
  const t = db.transaction(STORE, "readonly");
  const r = t.objectStore(STORE).get(id);
  r.onsuccess = () => res(r.result);
  r.onerror = () => rej(r.error);
});
const delMeta    = (id) => tx("readwrite", s => s.delete(id));

// OPFS
const hasOpfs = !!(navigator.storage && navigator.storage.getDirectory);
let root = null;
const getRoot = async () => root || (root = await navigator.storage.getDirectory());

async function writeFile(id, file) {
  if (!hasOpfs) return false;
  try {
    const h = await (await getRoot()).getFileHandle(id, { create: true });
    const w = await h.createWritable();
    await file.stream().pipeTo(w);
    return true;
  } catch { return false; }
}

async function readFile(id) {
  if (!hasOpfs) return null;
  try {
    return await (await (await getRoot()).getFileHandle(id)).getFile();
  } catch { return null; }
}

async function deleteFile(id) {
  if (!hasOpfs) return;
  try { await (await getRoot()).removeEntry(id); } catch {}
}

// =====================================================================
//  UTIL
// =====================================================================

const $ = (s) => document.querySelector(s);

const fmtBytes = (b) => {
  if (!b) return "0 B";
  const u = ["B","KB","MB","GB"]; let i = 0;
  while (b >= 1024 && i < u.length - 1) { b /= 1024; i++; }
  return `${b.toFixed(1)} ${u[i]}`;
};

const fmtDur = (s) => {
  if (!s || !isFinite(s)) return "";
  const m = Math.floor(s / 60), x = Math.floor(s % 60);
  return `${m}:${String(x).padStart(2, "0")}`;
};

const fmtDate = (iso) =>
  new Date(iso).toLocaleDateString("id-ID", { day: "2-digit", month: "short", year: "numeric" });

const escape = (s) => String(s).replace(/[&<>"']/g, (c) => ({
  "&":"&amp;","<":"&lt;",">":"&gt;",'"':"&quot;","'":"&#39;"
}[c]));

const toast = (m) => {
  const el = $("#toast");
  el.textContent = m;
  el.classList.add("show");
  clearTimeout(el._t);
  el._t = setTimeout(() => el.classList.remove("show"), 2000);
};

const probeDuration = (file) => new Promise((res) => {
  const v = document.createElement("video");
  v.preload = "metadata"; v.muted = true;
  const url = URL.createObjectURL(file);
  v.src = url;
  v.onloadedmetadata = () => { URL.revokeObjectURL(url); res(v.duration || 0); };
  v.onerror = () => { URL.revokeObjectURL(url); res(0); };
});

const makeThumb = (file) => new Promise((res) => {
  const v = document.createElement("video");
  v.preload = "auto"; v.muted = true; v.playsInline = true;
  const url = URL.createObjectURL(file);
  v.src = url;
  v.onloadeddata = () => { try { v.currentTime = 1; } catch { v.currentTime = 0; } };
  v.onseeked = () => {
    try {
      const w = 400;
      const h = Math.round(v.videoHeight / v.videoWidth * w) || 225;
      const c = document.createElement("canvas");
      c.width = w; c.height = h;
      c.getContext("2d").drawImage(v, 0, 0, w, h);
      c.toBlob((b) => { URL.revokeObjectURL(url); res(b); }, "image/jpeg", 0.75);
    } catch { URL.revokeObjectURL(url); res(null); }
  };
  v.onerror = () => { URL.revokeObjectURL(url); res(null); };
});

// =====================================================================
//  STATE
// =====================================================================

let items = [];             // metadata
let openId = null;          // id yang sedang diputar
const thumbs = new Map();   // id -> URL thumbnail
const blobs  = new Map();   // id -> URL video

// =====================================================================
//  RENDER
// =====================================================================

async function load() {
  items = await getAllMeta();
  items.sort((a, b) => new Date(b.createdAt) - new Date(a.createdAt));
  for (const v of items) {
    if (v.thumbBlob && !thumbs.has(v.id)) {
      thumbs.set(v.id, URL.createObjectURL(v.thumbBlob));
    }
  }
  render();
}

function render() {
  const q = $("#search").value.trim().toLowerCase();
  const list = q
    ? items.filter(v => v.title.toLowerCase().includes(q))
    : items;

  const total = items.reduce((s, v) => s + (v.size || 0), 0);
  $("#stats").textContent = `${items.length} video · ${fmtBytes(total)}`;

  $("#empty").style.display = list.length ? "none" : "block";
  $("#empty").innerHTML = q && !list.length
    ? `Tidak ada video cocok dengan <b>${escape(q)}</b>.`
    : `Belum ada video.<br />Klik <b>Upload</b> atau seret file ke sini.`;

  $("#grid").innerHTML = list.map(v => {
    const t = thumbs.get(v.id);
    return `
      <div class="card" data-id="${v.id}">
        <div class="thumb">
          ${t ? `<img src="${t}" loading="lazy" />` : "🎞️"}
          ${v.duration ? `<span class="duration">${fmtDur(v.duration)}</span>` : ""}
          <div class="card-actions">
            <button class="icon-btn" data-act="download" title="Download">↓</button>
            <button class="icon-btn danger" data-act="delete" title="Hapus">✕</button>
          </div>
        </div>
        <div class="card-body">
          <div class="card-title" title="${escape(v.title)}">${escape(v.title)}</div>
          <div class="card-meta">${fmtBytes(v.size)} · ${fmtDate(v.createdAt)}</div>
        </div>
      </div>
    `;
  }).join("");
}

// =====================================================================
//  UPLOAD
// =====================================================================

function showProgress(name) {
  $("#progress").classList.add("open");
  $("#progress-name").textContent = name;
  $("#progress-fill").style.width = "0%";
}
function setProgress(p) {
  $("#progress-fill").style.width = p + "%";
}
function hideProgress() {
  $("#progress").classList.remove("open");
}

async function upload(files) {
  const list = [...files].filter(f => f.type.startsWith("video/"));
  if (!list.length) { toast("Pilih file video"); return; }

  $("#upload-btn").disabled = true;
  for (let i = 0; i < list.length; i++) {
    const file = list[i];
    const id = crypto.randomUUID();
    showProgress(`(${i + 1}/${list.length}) ${file.name}`);

    try {
      setProgress(10);
      const [duration, thumbBlob] = await Promise.all([
        probeDuration(file),
        makeThumb(file),
      ]);
      setProgress(50);

      const ok = await writeFile(id, file);
      const meta = {
        id,
        title: file.name.replace(/\.[^.]+$/, ""),
        size: file.size,
        type: file.type,
        createdAt: new Date().toISOString(),
        duration,
        thumbBlob: ok ? thumbBlob : null,
      };

      if (ok) {
        await addMeta(meta);
      } else {
        // fallback: simpan blob di IDB
        await addMeta({ ...meta, thumbBlob: null, blob: file });
        meta.thumbBlob = thumbBlob;
      }

      setProgress(95);
      if (thumbBlob) thumbs.set(id, URL.createObjectURL(thumbBlob));
      items.unshift(meta);
      setProgress(100);
    } catch (e) {
      console.error(e);
      toast(`Gagal: ${file.name}`);
    }

    if (i < list.length - 1) await new Promise(r => setTimeout(r, 200));
  }

  hideProgress();
  $("#upload-btn").disabled = false;
  render();
  toast(`${list.length} video ditambahkan`);
}

// =====================================================================
//  PLAYER
// =====================================================================

async function open(id) {
  const rec = await getMeta(id);
  if (!rec) return;

  let blob = null;
  if (rec.blob) blob = rec.blob;
  else blob = await readFile(id);

  if (!blob) { toast("File tidak ditemukan"); return; }

  const url = URL.createObjectURL(blob);
  blobs.set(id, url);

  openId = id;
  $("#modal-title").textContent = rec.title;
  const video = $("#modal-video");
  video.src = url;
  video.play().catch(() => {});
  $("#modal").classList.add("open");
}

function close() {
  const v = $("#modal-video");
  v.pause();
  v.removeAttribute("src");
  v.load();
  for (const u of blobs.values()) URL.revokeObjectURL(u);
  blobs.clear();
  $("#modal").classList.remove("open");
  openId = null;
}

async function download(id) {
  const rec = await getMeta(id);
  if (!rec) return;
  const blob = rec.blob || await readFile(id);
  if (!blob) { toast("File tidak ditemukan"); return; }

  const a = document.createElement("a");
  a.href = URL.createObjectURL(blob);
  const ext = rec.type?.split("/")[1] || "mp4";
  a.download = `${rec.title}.${ext}`;
  a.click();
  setTimeout(() => URL.revokeObjectURL(a.href), 3000);
}

async function remove(id) {
  const rec = await getMeta(id);
  if (!rec) return;
  if (!confirm(`Hapus "${rec.title}"?`)) return;

  await deleteFile(id);
  await delMeta(id);

  const t = thumbs.get(id);
  if (t) URL.revokeObjectURL(t);
  thumbs.delete(id);

  items = items.filter(v => v.id !== id);
  render();
  toast("Video dihapus");
}

// =====================================================================
//  BACKUP (JSON + file, tanpa library)
// =====================================================================

async function backup() {
  if (!items.length) { toast("Tidak ada data"); return; }
  toast("Menyiapkan backup…");

  const manifest = {
    version: 1,
    exportedAt: new Date().toISOString(),
    videos: items.map(v => ({
      id: v.id, title: v.title, size: v.size, type: v.type,
      createdAt: v.createdAt, duration: v.duration,
    })),
  };

  // gabungkan semua ke satu file .json berisi base64 video
  // (untuk video besar ini boros memori, jadi kita beri peringatan)
  if (!confirm("Backup akan dibuat dalam satu file .json (bisa besar untuk video GB).\nLanjut?")) return;

  const out = { ...manifest, data: {} };
  for (const v of items) {
    const blob = v.blob || await readFile(v.id);
    if (!blob) continue;
    out.data[v.id] = await blobToBase64(blob);
  }

  const json = JSON.stringify(out);
  const a = document.createElement("a");
  a.href = URL.createObjectURL(new Blob([json], { type: "application/json" }));
  a.download = `drive-backup-${new Date().toISOString().slice(0,10)}.json`;
  a.click();
  setTimeout(() => URL.revokeObjectURL(a.href), 5000);
  toast("Backup diunduh");
}

function blobToBase64(blob) {
  return new Promise((res, rej) => {
    const r = new FileReader();
    r.onload = () => res(r.result.split(",")[1]);
    r.onerror = rej;
    r.readAsDataURL(blob);
  });
}

function base64ToBlob(b64, type) {
  const bin = atob(b64);
  const arr = new Uint8Array(bin.length);
  for (let i = 0; i < bin.length; i++) arr[i] = bin.charCodeAt(i);
  return new Blob([arr], { type });
}

// =====================================================================
//  EVENT
// =====================================================================

$("#upload-btn").addEventListener("click", () => $("#file-input").click());
$("#file-input").addEventListener("change", async (e) => {
  if (e.target.files?.length) await upload(e.target.files);
  e.target.value = "";
});

$("#search").addEventListener("input", render);
$("#backup-btn").addEventListener("click", backup);

$("#grid").addEventListener("click", async (e) => {
  const card = e.target.closest(".card");
  if (!card) return;
  const id = card.dataset.id;
  const act = e.target.dataset.act;
  if (act === "download") { e.stopPropagation(); return download(id); }
  if (act === "delete")   { e.stopPropagation(); return remove(id); }
  open(id);
});

$("#modal-close").addEventListener("click", close);
$("#modal-dl").addEventListener("click", () => { if (openId) download(openId); });
$("#modal").addEventListener("click", (e) => { if (e.target.id === "modal") close(); });
document.addEventListener("keydown", (e) => {
  if (e.key === "Escape" && $("#modal").classList.contains("open")) close();
});

// drag & drop
let dragCount = 0;
document.addEventListener("dragenter", (e) => {
  if (e.dataTransfer?.types?.includes("Files")) {
    dragCount++;
    document.body.classList.add("dragover");
  }
});
document.addEventListener("dragleave", () => {
  dragCount = Math.max(0, dragCount - 1);
  if (dragCount === 0) document.body.classList.remove("dragover");
});
document.addEventListener("dragover", (e) => e.preventDefault());
document.addEventListener("drop", async (e) => {
  e.preventDefault();
  dragCount = 0;
  document.body.classList.remove("dragover");
  if (e.dataTransfer?.files?.length) await upload(e.dataTransfer.files);
});

// =====================================================================
//  INIT
// =====================================================================

(async () => {
  try {
    db = await openDB();
    await load();
  } catch (e) {
    console.error(e);
    toast("Gagal membuka IndexedDB");
  }
})();
</script>
</body>
</html>