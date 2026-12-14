(async () => {
    const panel = document.querySelector("[data-graph]");
    if (!panel) return;
    try {
        const endpoint = new URL(panel.dataset.graph, document.baseURI);
        if (endpoint.origin !== location.origin) return;
        const response = await fetch(endpoint, {credentials:"omit",cache:"no-store",mode:"same-origin"});
        if (!response.ok || !response.headers.get("content-type")?.includes("json")) return;
        const {error,data} = await response.json();
        if (error || !data || !["outgoing","backlinks","related"].every(key => Array.isArray(data[key]))) return;
        panel.querySelector(".isolated").hidden = data.outgoing.length + data.backlinks.length > 0;
        for (const group of panel.querySelectorAll("[data-group]")) {
            for (const item of data[group.dataset.group]) {
                const address = new URL(item.url, document.baseURI);
                if (address.origin !== location.origin) continue;
                const link = document.createElement("a");
                link.textContent = item.title;
                link.href = address.href;
                const li = document.createElement("li");
                li.append(link);
                group.querySelector("ul").append(li);
                group.hidden = false;
            }
        }
        panel.hidden = false;
    } catch {
        // The public links endpoint is optional on older installations.
    }
})();
