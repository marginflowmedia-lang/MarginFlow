/* MarginFlow Link Hub — static frontend, supports large JSON/CSV directories. */
const PAGE_SIZE = 30;
let allLinks = [];
let visibleCount = PAGE_SIZE;
let activeCategory = "all";

const $ = (id) => document.getElementById(id);
const normalize = (value) => String(value ?? "").trim().toLowerCase();

function safeUrl(value) {
  try {
    const url = new URL(value);
    return ["http:", "https:"].includes(url.protocol) ? url.href : null;
  } catch { return null; }
}

function escapeHTML(value) {
  return String(value ?? "").replace(/[&<>"']/g, c => ({
    "&":"&amp;","<":"&lt;",">":"&gt;",'"':"&quot;","'":"&#39;"
  }[c]));
}

async function loadLinks() {
  try {
    const response = await fetch("data/links.json");
    if (!response.ok) throw new Error("Could not load data/links.json");
    const data = await response.json();
    allLinks = Array.isArray(data) ? data : (data.links || []);
  } catch (error) {
    console.error(error);
    allLinks = [];
  }
  allLinks = allLinks.map((item, index) => ({
    id: item.id || `link-${index + 1}`,
    title: item.title || item.name || "Untitled resource",
    url: item.url || item.href || "",
    category: item.category || "Other",
    description: item.description || "",
    featured: Boolean(item.featured),
    createdAt: item.createdAt || ""
  })).filter(item => safeUrl(item.url));
  $("link-count").textContent = allLinks.length.toLocaleString();
  renderCategories();
  render();
}

function getCategories() {
  return [...new Set(allLinks.map(x => x.category))].sort((a,b) => a.localeCompare(b));
}

function renderCategories() {
  const categories = getCategories();
  $("category-filter").innerHTML = '<option value="all">All categories</option>' +
    categories.map(c => `<option value="${escapeHTML(c)}">${escapeHTML(c)}</option>`).join("");
  $("category-chips").innerHTML = ["all", ...categories].map(c =>
    `<button class="chip ${activeCategory === c ? "active" : ""}" data-category="${escapeHTML(c)}">${c === "all" ? "All" : escapeHTML(c)}</button>`
  ).join("");
}

function filteredLinks() {
  const query = normalize($("search").value);
  const category = $("category-filter").value;
  const sort = $("sort-filter").value;
  let result = allLinks.filter(item => {
    const categoryMatch = category === "all" && activeCategory === "all"
      || (category !== "all" ? item.category === category : item.category === activeCategory);
    const text = normalize(`${item.title} ${item.description} ${item.category} ${item.url}`);
    return categoryMatch && (!query || text.includes(query));
  });
  if (sort === "az") result.sort((a,b) => a.title.localeCompare(b.title));
  if (sort === "newest") result.sort((a,b) => String(b.createdAt).localeCompare(String(a.createdAt)));
  if (sort === "featured") result.sort((a,b) => Number(b.featured) - Number(a.featured) || a.title.localeCompare(b.title));
  return result;
}

function render() {
  const results = filteredLinks();
  const page = results.slice(0, visibleCount);
  $("link-grid").innerHTML = page.map(item => `
    <a class="link-card" href="${escapeHTML(safeUrl(item.url))}" target="_blank" rel="noopener noreferrer">
      <div>
        <div class="card-top"><span class="card-title">${escapeHTML(item.title)}</span>${item.featured ? '<span aria-label="Featured">✦</span>' : ""}</div>
        <p class="card-desc">${escapeHTML(item.description || "Explore this MarginFlow resource.")}</p>
      </div>
      <div class="card-bottom"><span>${escapeHTML(item.category)}</span><span class="arrow">↗</span></div>
    </a>`).join("");
  $("empty-state").classList.toggle("hidden", results.length !== 0);
  $("load-more").classList.toggle("hidden", results.length <= page.length);
}

$("search").addEventListener("input", () => { visibleCount = PAGE_SIZE; render(); });
$("category-filter").addEventListener("change", e => {
  activeCategory = e.target.value; visibleCount = PAGE_SIZE; renderCategories(); render();
});
$("sort-filter").addEventListener("change", render);
$("category-chips").addEventListener("click", e => {
  const button = e.target.closest("[data-category]");
  if (!button) return;
  activeCategory = button.dataset.category;
  $("category-filter").value = activeCategory;
  visibleCount = PAGE_SIZE; renderCategories(); render();
});
$("load-more").addEventListener("click", () => { visibleCount += PAGE_SIZE; render(); });
$("year").textContent = new Date().getFullYear();

loadLinks();
