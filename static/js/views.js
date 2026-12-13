(() => {
  if (!document.body.classList.contains("post")) return;
  const dateEl = document.querySelector("#post-info #date");
  if (!dateEl) return;

  const slug = location.pathname.split("/").filter(Boolean).pop();
  if (!slug) return;

  const endpoint = "https://blog-api.yuanting-mao.workers.dev/api/views";
  const key = `viewed:${slug}`;
  const seen = sessionStorage.getItem(key) === "1";

  fetch(`${endpoint}?slug=${encodeURIComponent(slug)}`, {
    method: seen ? "GET" : "POST",
  })
    .then((resp) => (resp.ok ? resp.json() : null))
    .then((data) => {
      if (!data || typeof data.views !== "number") return;
      if (!seen) sessionStorage.setItem(key, "1");
      const sep = document.createTextNode(" · ");
      const span = document.createElement("span");
      span.id = "views";
      span.textContent = `${data.views} views`;
      dateEl.append(sep, span);
    })
    .catch(() => {});
})();
