'use strict';
// Maquette locale : données et progression en mémoire, sans compte ni base de données.
const paths = {
  shield: 'M12 3 3 7v5c0 5 9 10 9 10s9-5 9-10V7z M8 12l3 3 5-6',
  shieldalert: 'M12 3 3 7v5c0 5 9 10 9 10s9-5 9-10V7z M12 8v5 M12 16h.01',
  globe:
    'M21 12a9 9 0 1 1-18 0 9 9 0 0 1 18 0 M3 12h18 M12 3c-5 5-5 13 0 18 M12 3c5 5 5 13 0 18',
  lock: 'M5 10h14v11H5z M8 10V7a4 4 0 0 1 8 0v3 M12 14v3',
  key: 'M13 15.5a5.5 5.5 0 1 1-11 0 5.5 5.5 0 0 1 11 0z M21 2l-9.6 9.6 M15.5 7.5l3 3L22 7l-3-3',
  monitor: 'M3 4h18v13H3z M8 21h8 M12 17v4',
  web: 'M3 4h18v16H3z M3 9h18 M7 6.5h.1 M11 6.5h.1 M8 14l3 3 5-5',
  database: 'M21 6c0 4-18 4-18 0s18-4 18 0v12c0 4-18 4-18 0V6 M3 12c0 4 18 4 18 0',
  mail: 'M3 5h18v14H3z m0 0 9 8 9-8',
  bolt: 'm13 2-9 12h7l-1 8 10-13h-7z',
  star: 'm12 2 3 6 7 1-5 5 1 8-6-4-6 4 1-8-5-5 7-1z',
  check: 'm5 12 4 4L19 6',
  arrow: 'M4 12h16 m-6-6 6 6-6 6',
  book: 'M12 5C8 2 3 3 3 3v16s5-1 9 2c4-3 9-2 9-2V3s-5-1-9 2v16',
  cup: 'M7 3h10v8a5 5 0 0 1-10 0z M7 5H3v4c0 3 4 3 4 3 M17 5h4v4c0 3-4 3-4 3 M12 16v5 M8 21h8',
  back: 'M20 12H4 m6-6-6 6 6 6',
  spark: 'm12 2 3 7 7 3-7 3-3 7-3-7-7-3 7-3z',
  home: 'M3 11 12 4l9 7 M5 10v10h14V10 M10 20v-6h4v6',
  map: 'M9 4 3 6v14l6-2 6 2 6-2V4l-6 2z M9 4v14 M15 6v14',
  flag: 'M5 21V4 M5 4h12l-3 4 3 4H5',
  x: 'M6 6l12 12 M18 6 6 18',
  clock: 'M21 12a9 9 0 1 1-18 0 9 9 0 0 1 18 0 M12 7v5l3 2',
  help: 'M21 12a9 9 0 1 1-18 0 9 9 0 0 1 18 0 M9.5 9.5a2.5 2.5 0 1 1 3.5 2.3c-.6.3-1 .8-1 1.5v.7 M12 17h.01',
  split: 'M12 3v6 M12 9 6 15v6 M12 9l6 6v6',
  target: 'M21 12a9 9 0 1 1-18 0 9 9 0 0 1 18 0 M16 12a4 4 0 1 1-8 0 4 4 0 0 1 8 0 M12 12h.01',
};
const icon = (name) =>
  `<svg class="icon" viewBox="0 0 24 24" aria-hidden="true"><path d="${paths[name] || paths.shield}"/></svg>`;

/* ---------- Autocollants : illustrations plates et douces, sans contour ---------- */
const CREAM = '#FFFEF8',
  HONEY = '#E0B44D',
  FOREST = '#2F5E9E',
  LIME = '#CFE0F5',
  LIME2 = '#9DB8DE',
  DARK = '#1F2F4A',
  CHEEK = '#E3906A';
const mix = (h, t, to) => {
  const n = parseInt(h.slice(1), 16);
  return (
    '#' +
    [(n >> 16) & 255, (n >> 8) & 255, n & 255]
      .map((v) =>
        Math.round(v + (to - v) * t)
          .toString(16)
          .padStart(2, '0'),
      )
      .join('')
      .toUpperCase()
  );
};
const drawings = {
  globe: (c, d, l) =>
    `<circle cx="32" cy="32" r="21" fill="${c}"/><path d="M17 26c4-6 10-4 12-9 3 3 2 8-2 10 3 3 1 7-3 7-2-3-5-3-7-8zM38 40c3-3 8-2 10-6 2 6-1 12-8 14-4-1-5-5-2-8z" fill="${l}"/><path d="M14 24a21 21 0 0 1 12-9" stroke="${CREAM}" stroke-width="3" stroke-linecap="round" fill="none" opacity=".7"/><ellipse cx="32" cy="32" rx="29" ry="9" transform="rotate(-24 32 32)" fill="none" stroke="${d}" stroke-width="2.5" stroke-dasharray="2 5" stroke-linecap="round"/><circle cx="55" cy="21" r="4.5" fill="${CREAM}"/><circle cx="55" cy="21" r="2" fill="${d}"/>`,
  bug: (c, d, l) =>
    `<path d="M20 30l-9-5M20 39l-10 1M22 48l-9 6M44 30l9-5M44 39l10 1M42 48l9 6" stroke="${d}" stroke-width="3" stroke-linecap="round" fill="none"/><ellipse cx="32" cy="38" rx="14" ry="17" fill="${c}"/><path d="M32 22v33" stroke="${d}" stroke-width="2.5"/><circle cx="25" cy="34" r="3" fill="${d}"/><circle cx="39" cy="42" r="3" fill="${d}"/><circle cx="26" cy="46" r="2.2" fill="${d}"/><circle cx="32" cy="19" r="8" fill="${d}"/><path d="M27 12l-3-5M37 12l3-5" stroke="${d}" stroke-width="2.5" stroke-linecap="round"/><circle cx="29" cy="18" r="2" fill="${CREAM}"/><circle cx="35" cy="18" r="2" fill="${CREAM}"/><path d="M24 30c1-5 4-8 8-9" stroke="${CREAM}" stroke-width="2.5" stroke-linecap="round" fill="none" opacity=".6"/>`,
  key: (c, d, l) =>
    `<circle cx="22" cy="23" r="15" fill="${c}"/><circle cx="22" cy="23" r="6" fill="${CREAM}"/><path d="M33 34l21 21" stroke="${c}" stroke-width="9" stroke-linecap="round"/><path d="M45 46l6-6M51 52l6-6" stroke="${d}" stroke-width="6" stroke-linecap="round"/><path d="M12 15a14 14 0 0 1 8-7" stroke="${CREAM}" stroke-width="3" stroke-linecap="round" fill="none" opacity=".7"/><path d="M52 8v8M48 12h8" stroke="${HONEY}" stroke-width="3" stroke-linecap="round"/>`,
  laptop: (c, d, l) =>
    `<rect x="12" y="13" width="40" height="29" rx="5" fill="${d}"/><rect x="16" y="17" width="32" height="21" rx="2.5" fill="${l}"/><path d="M32 20l7 3v5c0 4-7 7-7 7s-7-3-7-7v-5z" fill="${c}"/><path d="M29 28l2.2 2.2L35.5 26" stroke="${CREAM}" stroke-width="2.2" stroke-linecap="round" stroke-linejoin="round" fill="none"/><path d="M5 45h54l-4 8a3 3 0 0 1-3 2H12a3 3 0 0 1-3-2z" fill="${c}"/><rect x="26" y="46" width="12" height="2.5" rx="1.2" fill="${l}"/>`,
  browser: (c, d, l) =>
    `<rect x="7" y="11" width="50" height="42" rx="8" fill="${CREAM}" stroke="${l}" stroke-width="1.5"/><path d="M15 11h34a8 8 0 0 1 8 8v4H7v-4a8 8 0 0 1 8-8z" fill="${c}"/><circle cx="14" cy="17" r="2" fill="${CREAM}"/><circle cx="20" cy="17" r="2" fill="${CREAM}" opacity=".8"/><circle cx="26" cy="17" r="2" fill="${CREAM}" opacity=".6"/><rect x="13" y="29" width="14" height="3" rx="1.5" fill="${l}"/><rect x="13" y="36" width="10" height="3" rx="1.5" fill="${l}"/><rect x="13" y="43" width="14" height="3" rx="1.5" fill="${l}"/><circle cx="43" cy="39" r="10" fill="${c}"/><path d="M38.5 39l3.3 3.3 6-6.8" stroke="${CREAM}" stroke-width="3" stroke-linecap="round" stroke-linejoin="round" fill="none"/>`,
  database: (c, d, l) =>
    `<path d="M12 16v30c0 5 9 8 20 8s20-3 20-8V16z" fill="${c}"/><path d="M12 28c0 5 9 8 20 8s20-3 20-8M12 38c0 5 9 8 20 8s20-3 20-8" stroke="${d}" stroke-width="2.5" fill="none" opacity=".55"/><ellipse cx="32" cy="16" rx="20" ry="8" fill="${l}"/><path d="M45 44v-4a6 6 0 0 1 12 0v4" stroke="${d}" stroke-width="3" fill="none" stroke-linecap="round"/><rect x="42" y="44" width="18" height="14" rx="4" fill="${HONEY}"/><circle cx="51" cy="50.5" r="2" fill="#7A5A12"/>`,
  mail: (c, d, l) =>
    `<rect x="6" y="15" width="46" height="33" rx="6" fill="${c}"/><path d="M8 19l21 15 21-15" stroke="${l}" stroke-width="3.5" stroke-linecap="round" stroke-linejoin="round" fill="none"/><path d="M48 31l10 4v7c0 6-10 10-10 10s-10-4-10-10v-7z" fill="${CREAM}"/><path d="M44.5 42l2.8 2.8 5-5.5" stroke="${d}" stroke-width="2.4" stroke-linecap="round" stroke-linejoin="round" fill="none"/>`,
  trophy: (c, d, l) =>
    `<path d="M18 14H9v5c0 8 6 11 11 11M46 14h9v5c0 8-6 11-11 11" stroke="${d}" stroke-width="3.5" fill="none" stroke-linecap="round"/><path d="M19 8h26v18a13 13 0 0 1-26 0z" fill="${c}"/><rect x="29" y="38" width="6" height="8" fill="${d}"/><path d="M20 55h24l-2-9H22z" fill="${c}"/><path d="M32 13l2.4 4.9 5.4.8-3.9 3.8.9 5.4-4.8-2.5-4.8 2.5.9-5.4-3.9-3.8 5.4-.8z" fill="${CREAM}"/>`,
  shield: (c, d, l) =>
    `<path d="M32 6l22 8v16c0 14-10 24-22 28C20 54 10 44 10 30V14z" fill="${c}"/><path d="M32 6l22 8v16c0 14-10 24-22 28z" fill="${d}" opacity=".25"/><path d="M22 32l8 8 13-15" stroke="${CREAM}" stroke-width="5" stroke-linecap="round" stroke-linejoin="round" fill="none"/>`,
  bolt: (c, d, l) =>
    `<path d="M37 5L13 36h15l-4 23 27-33H35z" fill="${c}"/><path d="M33 13L21 30" stroke="${CREAM}" stroke-width="3" stroke-linecap="round" opacity=".7"/>`,
  quiz: (c, d, l) =>
    `<path d="M12 11h40a6 6 0 0 1 6 6v22a6 6 0 0 1-6 6H29l-11 9v-9h-6a6 6 0 0 1-6-6V17a6 6 0 0 1 6-6z" fill="${c}"/><path d="M26.5 24a5.5 5.5 0 1 1 8 5c-2 1-2.5 2-2.5 4" stroke="${CREAM}" stroke-width="3.5" stroke-linecap="round" fill="none"/><circle cx="32" cy="38.5" r="2.2" fill="${CREAM}"/>`,
  star: (c, d, l) =>
    `<path d="M32 5l7.5 15.5 17 2.5-12.3 12 2.9 17L32 43.8 16.9 52l2.9-17L7.5 23l17-2.5z" fill="${c}"/><path d="M26 18l-6 12" stroke="${CREAM}" stroke-width="3" stroke-linecap="round" opacity=".6"/>`,
};
const alias = {
  spark: 'star',
  shieldalert: 'bug',
  cup: 'trophy',
  target: 'quiz',
  monitor: 'laptop',
  web: 'browser',
  lock: 'shield',
  help: 'quiz',
};
const art = (ic, color) =>
  (drawings[alias[ic] || ic] || drawings.shield)(
    color,
    mix(color, 0.3, 0),
    mix(color, 0.7, 255),
  );
const emblem = (ic, color, cls = '', pulse = false) =>
  `<span class="emb ${cls}" aria-hidden="true"><svg viewBox="0 0 64 64">${pulse ? '<circle class="ring" cx="32" cy="32" r="30"/>' : ''}<g class="art">${art(ic, color)}</g></svg></span>`;

/* ---------- Locki, la mascotte : un cadenas-robot ---------- */
function mascotInner(mood = 'happy') {
  const eye = (x, y, dx = 0, dy = 0) =>
    `<circle cx="${x + dx}" cy="${y + dy}" r="5" fill="${DARK}"/><circle cx="${x + dx + 1.7}" cy="${y + dy - 1.7}" r="1.6" fill="${CREAM}"/>`;
  const eyes = {
    happy: `<g class="eyes">${eye(46, 74) + eye(74, 74)}</g>`,
    wave: `<g class="eyes">${eye(46, 74) + eye(74, 74)}</g>`,
    cheer: `<path d="M40 77q6-9 12 0M68 77q6-9 12 0" fill="none" stroke="${DARK}" stroke-width="3.4" stroke-linecap="round"/>`,
    oops:
      eye(46, 76) +
      eye(74, 76) +
      `<path d="M38 64l12 4M82 64l-12 4" stroke="${DARK}" stroke-width="3" stroke-linecap="round"/>`,
    think: `<g class="eyes">${eye(46, 74, 2, -2) + eye(74, 74, 2, -2)}</g>`,
    sleep: `<path d="M40 74q6 5 12 0M68 74q6 5 12 0" fill="none" stroke="${DARK}" stroke-width="3.4" stroke-linecap="round"/>`,
  }[mood];
  const mouth = {
    happy: `<path d="M52 86q8 7 16 0" fill="none" stroke="${DARK}" stroke-width="3.4" stroke-linecap="round"/>`,
    wave: `<path d="M52 86q8 7 16 0" fill="none" stroke="${DARK}" stroke-width="3.4" stroke-linecap="round"/>`,
    cheer: `<path d="M50 83h20q0 12-10 12t-10-12z" fill="${DARK}"/><path d="M55 91q5-4 10 0q-5 4-10 0z" fill="${CHEEK}"/>`,
    oops: `<path d="M51 90q4.5-4.5 9 0t9 0" fill="none" stroke="${DARK}" stroke-width="3" stroke-linecap="round"/>`,
    think: `<path d="M54 88h12" stroke="${DARK}" stroke-width="3.4" stroke-linecap="round"/>`,
    sleep: `<ellipse cx="60" cy="88" rx="3.4" ry="2.8" fill="${DARK}"/>`,
  }[mood];
  const hand = (x, y) => `<circle cx="${x}" cy="${y}" r="6.5" fill="${LIME2}"/>`;
  const stub = (d, x, y) =>
    `<path d="${d}" fill="none" stroke="${FOREST}" stroke-width="10" stroke-linecap="round"/>${hand(x, y)}`;
  const armL =
    mood === 'cheer' ? stub('M20 80Q3 74 7 54', 7, 51) : stub('M20 84Q5 88 7 104', 7, 106);
  const armR =
    mood === 'cheer'
      ? stub('M100 80Q117 74 113 54', 113, 51)
      : mood === 'wave'
        ? `<g class="wave-arm">${stub('M100 80Q117 76 114 56', 114, 53)}</g>`
        : stub('M100 84Q115 88 113 104', 113, 106);
  const extra = {
    cheer: `<path d="M8 30v10M3 35h10M110 20v8M106 24h8" fill="none" stroke="${HONEY}" stroke-width="3.4" stroke-linecap="round"/>`,
    oops: `<path d="M98 50q6 9 0 13q-6-4 0-13z" fill="#8ECFE6"/>`,
    think: `<circle cx="106" cy="30" r="13" fill="${CREAM}" stroke="${LIME2}" stroke-width="2"/><text x="106" y="36" text-anchor="middle" font-family="Georgia,serif" font-weight="700" font-size="18" fill="${DARK}">?</text>`,
    sleep: `<text x="98" y="40" font-family="Georgia,serif" font-weight="700" font-size="16" fill="${DARK}">z</text><text x="108" y="26" font-family="Georgia,serif" font-weight="700" font-size="12" fill="${DARK}">z</text>`,
    happy: '',
    wave: '',
  }[mood];
  return `${armL}${armR}<path d="M38 52V36a22 22 0 0 1 44 0v16" fill="none" stroke="${LIME2}" stroke-width="10" stroke-linecap="round"/><rect x="34" y="118" width="20" height="10" rx="5" fill="#1F4580"/><rect x="66" y="118" width="20" height="10" rx="5" fill="#1F4580"/><rect x="18" y="46" width="84" height="74" rx="24" fill="${FOREST}"/><rect x="28" y="58" width="64" height="38" rx="16" fill="${LIME}"/><ellipse cx="36" cy="87" rx="5.5" ry="3.5" fill="${CHEEK}" opacity=".75"/><ellipse cx="84" cy="87" rx="5.5" ry="3.5" fill="${CHEEK}" opacity=".75"/>${eyes}${mouth}<circle cx="60" cy="107" r="4.2" fill="${HONEY}"/><rect x="58.2" y="108" width="3.6" height="7" rx="1.5" fill="${HONEY}"/>${extra}`;
}
const mascot = (mood = 'happy', cls = '') =>
  `<svg class="mascot ${cls}" viewBox="0 0 120 150" aria-hidden="true">${mascotInner(mood)}</svg>`;
const logo = `<svg viewBox="4 4 88 84" aria-hidden="true"><path d="M8 66 L26 46 L50 40 L70 46 L88 66 L78 84 L22 84 Z" fill="#7FA3D4"/><path d="M8 60 L26 40 L50 34 L70 40 L88 60 L78 78 L22 78 Z" fill="#BCD3F0" stroke="#FFFFFF" stroke-width="3" stroke-linejoin="round"/><path d="M48 8 L66 15 V32 C66 44 58 50 48 55 C38 50 30 44 30 32 V15 Z" fill="#2F5E9E"/><circle cx="48" cy="29" r="5" fill="#FDFEFF"/><rect x="45.5" y="31" width="5" height="11" rx="2" fill="#FDFEFF"/><path d="M80 18 v10 M75 23 h10" stroke="#E0B44D" stroke-width="3" stroke-linecap="round"/></svg>`;
const orbit = (n) =>
  `<span class="orbit-fx" aria-hidden="true"><i class="halo"></i>${Array.from({ length: n }, (_, k) => `<b class="os" style="--a:${(k * 360) / n}deg"><svg viewBox="0 0 24 24"><path d="m12 2 3 6.5 7 1-5 5 1.2 7.2L12 18.2 5.8 21.7 7 14.5 2 9.5l7-1z"/></svg></b>`).join('')}<em class="sp s1">✦</em><em class="sp s2">✦</em></span>`;
const places = [
  [16, 27],
  [47, 22],
  [81, 28],
  [30, 53],
  [65, 56],
  [15, 81],
  [82, 83],
];
/* Ponts entre les mondes voisins : décor de la carte, tous les mondes restent libres d’accès. */
const BRIDGES = [
  [0, 1],
  [1, 2],
  [0, 3],
  [3, 4],
  [2, 4],
  [3, 5],
  [4, 6],
];
const bridgePath = ([a, b]) => {
  const [x1, y1] = places[a],
    [x2, y2] = places[b],
    mx = (x1 + x2) / 2,
    my = (y1 + y2) / 2,
    dx = x2 - x1,
    dy = y2 - y1,
    k = 0.12;
  return `M${x1} ${y1} Q${(mx - dy * k).toFixed(1)} ${(my + dx * k).toFixed(1)} ${x2} ${y2}`;
};
const cloud = (x, y, w, d) =>
  `<span class="deco cloud" style="left:${x}%;top:${y}%;width:${w}px;--d:${d}s"><svg viewBox="0 0 90 44"><path class="cl" d="M14 38a12 12 0 0 1 2-23 16 16 0 0 1 30-4 14 14 0 0 1 26 8 10 10 0 0 1 2 19z"/><rect x="38" y="20" width="14" height="11" rx="3" fill="#7FB2EE"/><path d="M41 20v-3a4 4 0 0 1 8 0v3" stroke="#7FB2EE" stroke-width="2.5" fill="none" stroke-linecap="round"/></svg></span>`;
const drone = (x, y, d) =>
  `<span class="deco drone" style="left:${x}%;top:${y}%;--d:${d}s"><svg viewBox="0 0 60 40"><path d="M24 26l-3 7M36 26l3 7" stroke="#8FB4E3" stroke-width="2.5" stroke-linecap="round"/><path d="M12 11v4M48 11v4M12 15h36" stroke="#8FB4E3" stroke-width="2.5" stroke-linecap="round"/><rect x="20" y="14" width="20" height="12" rx="6" fill="#4F86C6"/><circle cx="30" cy="20" r="3.6" fill="#E0B44D"/><ellipse class="rotor" cx="12" cy="10" rx="10" ry="2.6" fill="#9DB8DE"/><ellipse class="rotor" cx="48" cy="10" rx="10" ry="2.6" fill="#9DB8DE"/></svg></span>`;
const pad =
  '<ellipse cx="40" cy="52" rx="34" ry="8" fill="#17335E"/><ellipse cx="40" cy="50" rx="28" ry="6" fill="#1E4278"/>';
const islet = (x, y, kind) => {
  const art = {
    server:
      '<rect x="26" y="6" width="28" height="42" rx="5" fill="#3A6BAE"/>' +
      [0, 1, 2]
        .map(
          (k) =>
            `<rect x="30" y="${12 + k * 12}" width="20" height="8" rx="3" fill="#16294D"/><circle cx="35" cy="${16 + k * 12}" r="1.8" fill="${k === 1 ? '#E0B44D' : '#7FD6A0'}"/><rect x="40" y="${15 + k * 12}" width="7" height="2.4" rx="1.2" fill="#7FB2EE"/>`,
        )
        .join(''),
    dish: '<path d="M40 48V34" stroke="#8FB4E3" stroke-width="3.5" stroke-linecap="round"/><path d="M20 22Q40 46 60 22Z" fill="#DCE9F8" stroke="#8FB4E3" stroke-width="2.5" stroke-linejoin="round" transform="rotate(-18 40 30)"/><path d="M40 30L54 12" stroke="#8FB4E3" stroke-width="2.5" stroke-linecap="round"/><circle cx="54" cy="11" r="3.5" fill="#E0B44D"/>',
    tower:
      '<path d="M40 8L30 48M40 8L50 48M33 34h14M36 22h8" stroke="#8FB4E3" stroke-width="3" fill="none" stroke-linecap="round" stroke-linejoin="round"/><circle cx="40" cy="7" r="4" fill="#E0B44D"/><path class="sig" d="M28 6q-7 5 0 11M52 6q7 5 0 11M23 2q-11 8 0 19M57 2q11 8 0 19" stroke="#7FB2EE" stroke-width="2.4" fill="none" stroke-linecap="round"/>',
  }[kind];
  return `<span class="deco islet" style="left:${x}%;top:${y}%"><svg viewBox="0 0 80 60">${pad}${art}</svg></span>`;
};
const bin = (x, y, t) => `<span class="deco bin" style="left:${x}%;top:${y}%">${t}</span>`;
const CIRCUIT = [
  'M4 8H22L26 12H44',
  'M96 12H84L80 17V31',
  'M2 62H10L14 66H25',
  'M98 72H90L86 76V90',
  'M38 96H52L56 92H70',
  'M53 52V63L57 67H66',
];
const scenery = () =>
  `<svg class="circuit" viewBox="0 0 100 100" preserveAspectRatio="none" aria-hidden="true">${CIRCUIT.map((d) => `<path d="${d}"/>`).join('')}${[
    [4, 8],
    [44, 12],
    [96, 12],
    [80, 31],
    [2, 62],
    [25, 66],
    [98, 72],
    [86, 90],
    [38, 96],
    [70, 92],
    [53, 52],
    [66, 67],
  ]
    .map(([x, y]) => `<path class="via" d="M${x} ${y}h.01"/>`)
    .join(
      '',
    )}</svg><svg class="bridges" viewBox="0 0 100 100" preserveAspectRatio="none" aria-hidden="true">${BRIDGES.map((b) => `<path class="br-rail" d="${bridgePath(b)}"/><path class="br-deck" d="${bridgePath(b)}"/><path class="br-data" d="${bridgePath(b)}"/>`).join('')}</svg><div class="scenery" aria-hidden="true"><i class="scan"></i><span class="hud"><i></i>Réseau CyberQuest · ${completed()} / 7 nœuds en ligne</span>${cloud(4, 7, 96, 26)}${cloud(60, 4, 110, 34)}${cloud(90, 42, 80, 30)}${cloud(34, 93, 90, 28)}${drone(47, 41, 5)}${drone(90, 64, 6.5)}${drone(3, 58, 7)}${islet(52, 71, 'server')}${islet(41, 82, 'dish')}${islet(93, 14, 'tower')}${bin(6, 45, '01101 0011')}${bin(58, 36, '1100 101')}${bin(60, 72, '0101 1101')}${bin(30, 17, '10011 01')}${bin(92, 92, '0110')}<svg class="radar" viewBox="-40 -40 80 80"><circle r="36"/><circle r="24"/><circle r="12"/><path d="M-36 0h72M0-36v72"/><g class="sweep"><path d="M0 0L36 0A36 36 0 0 0 31-18Z"/></g><circle class="dot" cx="14" cy="-18" r="2.6"/></svg></div>`;

function islandArt(w) {
  return `<svg class="island" viewBox="0 0 240 145" aria-hidden="true"><path class="island-shadow" d="M13 80 44 38 96 23 134 36 170 23 218 58 227 99 182 128 99 134 40 116Z"/><path class="island-land" d="M13 64 44 22 96 7 134 20 170 7 218 42 227 83 182 112 99 118 40 100Z"/><path class="island-rim" d="m29 65 24-32 43-13 38 14 36-14 36 29 7 28-37 24-75 6-51-16Z"/><path class="island-detail" d="m40 66 20-25 17 22m93 6 16-23 18 25M73 94l18-9 18 8m51-60 9 8"/><circle cx="52" cy="80" r="4"/><circle cx="183" cy="87" r="3"/></svg>`;
}
/* Cercle de progression d’un sujet : 4 parts, une par quiz (le nombre n’est pas écrit). */
function ring4(n, next = false) {
  const arc = (i) => {
    const a0 = ((-90 + i * 90 + 11) * Math.PI) / 180,
      a1 = ((-90 + (i + 1) * 90 - 11) * Math.PI) / 180,
      r = 46,
      pt = (a) => `${(50 + r * Math.cos(a)).toFixed(1)} ${(50 + r * Math.sin(a)).toFixed(1)}`;
    return `<path class="${i < n ? 'on' : next && i === n ? 'next' : ''}" style="--i:${i}" d="M${pt(a0)} A${r} ${r} 0 0 1 ${pt(a1)}"/>`;
  };
  return `<svg class="ring4" viewBox="0 0 100 100" aria-hidden="true">${[0, 1, 2, 3].map(arc).join('')}</svg>`;
}
const pathX = [26, 42, 32, 20, 34, 46, 32];
function road() {
  let d = `M${pathX[0]} 48`;
  for (let i = 1; i < 7; i++)
    d += ` C${pathX[i - 1]} ${i * 96} ${pathX[i]} ${i * 96} ${pathX[i]} ${48 + i * 96}`;
  return `<svg class="road" viewBox="0 0 100 672" preserveAspectRatio="none" aria-hidden="true"><path d="${d}"/></svg>`;
}
