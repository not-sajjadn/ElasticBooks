const $ = id => document.getElementById(id);
const filters = $("filters"), form = $("book-form");
const categories = ["Uncategorized", "Fiction", "Fantasy", "Romance", "Horror", "History", "Philosophy", "Psychology", "Engineering", "Art", "Science"];
const pageSize = 12;
let page = 1, editingId = null, latest = 0;

const isOwner = () => location.hash === "#owner";

function el(tag, props = {}, ...children) {
  const node = Object.assign(document.createElement(tag), props);
  node.append(...children);
  return node;
}

async function api(url, options) {
  const response = await fetch(url, options);
  if (!response.ok) {
    const problem = await response.json().catch(() => ({}));
    throw new Error(problem.detail || problem.title || `Request failed (${response.status})`);
  }
  return response.status === 204 ? null : response.json();
}

async function load() {
  const request = ++latest;
  const params = new URLSearchParams(new FormData(filters));
  params.set("page", page);
  params.set("pageSize", pageSize);
  $("status").textContent = "Searching…";
  try {
    const data = await api(`/api/books/search?${params}`);
    if (request !== latest) return;
    const pages = Math.max(1, Math.ceil(data.totalCount / pageSize));
    $("status").textContent = data.totalCount ? `${data.totalCount} books` : "No books match. Try fewer filters.";
    $("page").textContent = `Page ${page} of ${pages}`;
    $("prev").disabled = page <= 1;
    $("next").disabled = page >= pages;
    $("results").replaceChildren(...data.items.map(card));
  } catch (error) {
    if (request !== latest) return;
    $("results").replaceChildren();
    $("status").textContent = error.message;
  }
}

function card(book) {
  const cover = el("button", { className: "cover", onclick: () => showDetails(book.id) },
    el("strong", { textContent: book.title }),
    el("span", { textContent: book.author || "Unknown author" }));
  cover.style.setProperty("--hue", (categories.indexOf(book.category) + 1) * 33 + 180);
  const item = el("li", {}, cover);
  if (isOwner()) {
    item.append(el("div", { className: "owner-actions" },
      el("button", { className: "ghost", textContent: "Edit", onclick: () => edit(book.id) }),
      el("button", { className: "danger", textContent: "Delete", onclick: () => remove(book) })));
  }
  return item;
}

async function showDetails(id) {
  try {
    const book = await api(`/api/books/${id}`);
    const files = book.files.map(file => el("a", { className: "button", href: `/api/books/${id}/files/${file.id}`, textContent: `Download ${file.format}` }));
    const facts = [["Author", book.author], ["Category", book.category], ["Published", book.publishedOn], ["ISBN", book.isbn]]
      .filter(([, value]) => value)
      .map(([name, value]) => el("div", { textContent: `${name}: ${value}` }));
    $("details").replaceChildren(
      el("h2", { textContent: book.title }), ...facts,
      el("p", { textContent: book.description || "No description yet." }),
      el("div", { className: "actions" }, ...files,
        el("button", { className: "ghost", textContent: "Close", onclick: () => $("details").close() })));
    $("details").showModal();
  } catch (error) {
    $("status").textContent = error.message;
  }
}

function openEditor(book) {
  form.reset();
  editingId = book?.id ?? null;
  $("editor-title").textContent = book ? "Edit book" : "Add book";
  $("form-error").textContent = "";
  for (const name of ["title", "author", "category", "isbn", "publishedOn", "description"]) {
    if (book?.[name]) form.elements[name].value = book[name];
  }
  $("editor").showModal();
}

async function edit(id) {
  try {
    openEditor(await api(`/api/books/${id}`));
  } catch (error) {
    $("status").textContent = error.message;
  }
}

async function remove(book) {
  if (!confirm(`Delete "${book.title}"?`)) return;
  try {
    await api(`/api/owner/books/${book.id}`, { method: "DELETE" });
    setTimeout(load, 1100);
  } catch (error) {
    $("status").textContent = error.message;
  }
}

form.onsubmit = async event => {
  event.preventDefault();
  const data = new FormData(form);
  const file = data.get("file");
  data.delete("file");
  const body = Object.fromEntries([...data].map(([key, value]) => [key, value || null]));
  const save = event.submitter;
  save.disabled = true;
  try {
    const book = await api(editingId ? `/api/owner/books/${editingId}` : "/api/owner/books", {
      method: editingId ? "PUT" : "POST",
      headers: { "Content-Type": "application/json" },
      body: JSON.stringify(body)
    });
    editingId = book.id;
    if (file.size) {
      const upload = new FormData();
      upload.append("file", file);
      await api(`/api/owner/books/${book.id}/files`, { method: "POST", body: upload });
    }
    $("editor").close();
    setTimeout(load, 1100);
  } catch (error) {
    $("form-error").textContent = error.message;
  } finally {
    save.disabled = false;
  }
};

function route() {
  $("heading").textContent = isOwner() ? "Manage your library" : "Find your next book";
  $("add").hidden = !isOwner();
  $("nav-owner").className = isOwner() ? "active" : "";
  $("nav-search").className = isOwner() ? "" : "active";
  page = 1;
  load();
}

for (const select of [filters.elements.category, form.elements.category]) {
  select.append(...categories.map(name => el("option", { textContent: name })));
}
filters.onsubmit = event => { event.preventDefault(); page = 1; load(); };
$("prev").onclick = () => { page--; load(); };
$("next").onclick = () => { page++; load(); };
$("add").onclick = () => openEditor();
$("cancel").onclick = () => $("editor").close();
window.onhashchange = route;
route();
