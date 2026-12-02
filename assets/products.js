'use strict';
// Adds every Labs project (labs/projects.json) to the Products grid. Text only, never HTML.
fetch('labs/projects.json').then((r) => (r.ok ? r.json() : [])).then((projects) => {
  const grid = document.getElementById('product-grid');
  if (!grid || !Array.isArray(projects)) return;
  for (const p of projects) {
    if (!p || !/^[a-z0-9-]+$/.test(String(p.slug))) continue;
    const card = document.createElement('article');
    card.className = 'card';
    const h = document.createElement('h3');
    const a = document.createElement('a');
    a.href = 'labs/' + p.slug + '/';
    a.textContent = p.name;
    h.append(a);
    const d = document.createElement('p');
    d.textContent = p.summary + (p.status ? ' ' + p.status.charAt(0).toUpperCase() + p.status.slice(1) + '.' : '');
    card.append(h, d);
    grid.append(card);
  }
}).catch(() => {});
