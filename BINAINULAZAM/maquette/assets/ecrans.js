'use strict';

// Ces fonctions construisent les écrans à partir de la progression et du quiz en cours.

/* ---------- Petits composants ---------- */
const $ = (s) => document.querySelector(s);
const iconButton = (text, action, kind = '') =>
  `<button class="btn ${kind}" ${action}>${text}</button>`;

const emb = (w, cls = '') => emblem(w.art, w.color, cls);

const confetti = () =>
  `<div class="confetti" aria-hidden="true">${Array.from({ length: 22 }, (_, i) => `<i style="--x:${(i * 37 + 5) % 100}%;--d:${(i % 8) * 0.11}s;--r:${(i * 53) % 360}deg;--c:${['#E0B44D', '#8CA060', '#9A8CC9', '#D9825B', '#6FA8B8'][i % 5]};--s:${0.8 + (i % 3) * 0.3}"></i>`).join('')}</div>`;
const starRow = (n, big = '') =>
  `<span class="stars ${big}" role="img" aria-label="${n} étoile${n > 1 ? 's' : ''} sur 3">${[0, 1, 2].map((i) => `<span class="${i < n ? 'on' : ''}" aria-hidden="true">★</span>`).join('')}</span>`;

function shell(content) {
  const inQuiz = state.page === 'quiz';
  $('#app').innerHTML =
    `${
      inQuiz
        ? ''
        : `<header class="topbar"><a class="brand" href="#map" aria-label="CyberQuest, carte des mondes">${logo}` +
          `<span>Cyber<em>Quest</em><i>.</i></span></a>` +
          `<nav aria-label="Navigation principale"><a href="#map" ${state.page !== 'achievements' ? 'class="active" aria-current="page"' : ''}>${icon('map')}` +
          `<span>Les mondes</span></a><a href="#achievements" ${state.page === 'achievements' ? 'class="active" aria-current="page"' : ''}>${icon('cup')}` +
          `<span>Ma progression</span></a></nav>` +
          `<div class="xp-counter" aria-label="${state.xp} points d’expérience">${icon('bolt')}<b>${state.xp}</b>` +
          `<span>XP</span></div></header>`
    }` +
    `<main id="main" class="page-${state.page}" tabindex="-1">${content}</main>${inQuiz ? '' : `<footer><span>CyberQuest · Maquette TP2</span><a href="#guide">À propos</a></footer>`}`;
}

/* ---------- Carte libre : sept mondes, tous ouverts ---------- */
const lit = (i) =>
  Math.min(
    1,
    (state.learn[i].reduce((a, v) => a + v, 0) / 20) * 0.85 + (worldDone(i) ? 0.15 : 0),
  );

function map() {
  return (
    `<div class="map-heading">` +
    `<div>` +
    `<h1>À toi de choisir.</h1>` +
    `<p>7 mondes, tous ouverts. Explore-les dans l’ordre que tu veux.</p></div>` +
    `<div class="head-side">` +
    `<span class="world-count">${icon('check')} ${completed()} / 7 terminés</span>${mascot('wave', 'head-mascot')}</div></div>` +
    `<section class="atlas" aria-label="Carte des sept mondes, tous accessibles">${scenery()}${worlds
      .map(
        (w, i) =>
          `<button class="island-world ${worldDone(i) ? 'completed' : lit(i) === 0 ? 'lit-0' : 'lit-part'}" data-world="${i}" style="--lit:${lit(i).toFixed(2)};--c:${w.color};--l:${w.l};--d:${w.d};--x:${places[i][0]}%;--y:${places[i][1]}%;--delay:${i * -0.45}s" aria-label="${w.name}, ${worldDone(i) ? 'monde terminé' : doneSujets(i) ? doneSujets(i) + ' sujets sur 5 terminés' : 'explorer ce monde'}">${islandArt(w)}` +
          `<span class="world-sticker">${emb(w, 'xl')}${worldDone(i) ? `<span class="island-seal">${icon('check')}</span>` : ''}</span>${worldDone(i) ? orbit(starsOf(i)) : ''}` +
          `<span class="island-label">` +
          `<strong>${w.name}</strong>` +
          `<small>${worldDone(i) ? '✓ Monde terminé' : doneSujets(i) ? `${doneSujets(i)} / 5 sujets terminés` : 'Explorer →'}</small></span></button>`,
      )
      .join('')}</section>`
  );
}

/* ---------- Un monde : 5 sujets, examen blanc, vrai examen ---------- */

function nextStepCard(w) {
  const n = doneSujets(w.id),
    next = nextSujet(w.id);
  let label, title, sub, btn;
  if (n < 5) {
    const l = state.learn[w.id][next];
    label = 'Ta prochaine étape';
    title = topics[w.id][next].name;
    sub = `Sujet ${next + 1} · Quiz ${LEVELS[l].label.toLowerCase()}`;
    btn = iconButton(`Continuer ${icon('arrow')}`, `data-topic="${next}"`);
  } else if (!worldDone(w.id)) {
    label = 'Les examens sont ouverts';
    title = 'Le vrai examen';
    sub = '10 questions · 70 % pour réussir';
    btn = iconButton(`Passer le vrai examen ${icon('arrow')}`, 'data-exam="reel"');
  } else {
    label = 'Monde terminé';
    title = w.name;
    sub = `Vrai examen réussi : ${state.real[w.id]} %`;
    btn = iconButton('Rejouer le vrai examen', 'data-exam="reel"', 'secondary');
  }
  return (
    `<section class="resume-card" style="--c:${w.color}">` +
    `<span class="eyebrow">${label}</span>` +
    `<div class="resume-art" aria-hidden="true"><i class="orbit"></i>${emb(w, 'xl')}` +
    `<span class="spark s1">✦</span>` +
    `<span class="spark s2">✧</span></div>` +
    `<h2>${title}</h2>` +
    `<p>${sub}</p>${btn}</section>`
  );
}
function detail() {
  const w = worlds[state.world],
    n = doneSujets(w.id),
    open = examsOpen(w.id);
  const examStep = (kind, i, ic, small, name, status) =>
    `<li style="--x:${pathX[i]}%;--c:var(--gold)" class="world-step exam-step ${open ? (kind === 'reel' && worldDone(w.id) ? 'done' : 'available') : 'locked'}">` +
    `<button data-exam="${kind}" aria-label="${name}${open ? '' : ', verrouillé : termine les cinq sujets'}">` +
    `<span class="world-disc">${icon(ic)}${!open ? `<span class="seal">${icon('lock')}</span>` : kind === 'reel' && worldDone(w.id) ? `<span class="seal">${icon('check')}</span>` : ''}</span>` +
    `<span class="world-label">` +
    `<small>${small}</small>` +
    `<strong>${name}</strong>` +
    `<span class="next-label">${status}</span></span></button></li>`;
  return (
    `<button class="back" data-go="map">${icon('back')} Tous les mondes</button>` +
    `<div class="map-heading world-heading">` +
    `<div>` +
    `<span class="eyebrow">Monde ${w.id + 1}</span>` +
    `<h1>${w.name}</h1>` +
    `<p>${worldDone(w.id) ? 'Monde terminé. Reviens quand tu veux.' : '5 sujets, puis les deux examens. À ton rythme.'}</p></div>` +
    `<span class="world-count">${icon(worldDone(w.id) ? 'check' : 'book')} ${n} / 5 sujets</span></div>` +
    `<div class="exam-shortcut">${icon(open ? 'check' : 'lock')}` +
    `<span>${open ? 'Examens débloqués ! L’examen blanc est facultatif : tu peux passer directement au vrai examen.' : 'Les deux examens se débloquent quand les cinq sujets sont terminés.'}</span></div>` +
    `<div class="journey-layout">` +
    `<section class="journey topic-journey" aria-label="Les cinq sujets et les deux examens">${road()}` +
    `<ol class="world-path">${topics[w.id]
      .map((t, i) => {
        const done = sujetDone(w.id, i),
          ok = sujetOpen(w.id, i),
          cur = ok && !done && i === nextSujet(w.id),
          l = state.learn[w.id][i];
        return (
          `<li style="--x:${pathX[i]}%;--c:${w.color};--l:${w.l};--d:${w.d}" class="world-step sujet ${done ? 'done' : ok ? 'available' : 'locked'} ${cur ? 'current' : ''}">` +
          `<button data-topic="${i}" aria-label="Sujet ${i + 1} : ${t.name}, ${done ? 'terminé, rejouer' : cur ? 'en cours, continuer' : ok ? 'commencer' : 'verrouillé : termine le sujet précédent'}">` +
          `<span class="world-disc">${ring4(l, cur)}${icon(t.icon)}${done ? `<span class="seal">${icon('check')}</span>` : !ok ? `<span class="seal">${icon('lock')}</span>` : ''}</span>` +
          `<span class="world-label">` +
          `<small>Sujet ${i + 1}</small>` +
          `<strong>${t.name}</strong>` +
          `<span class="next-label">${done ? '✓ Terminé' : cur ? (l === 0 ? 'Commencer →' : 'Continuer →') : ''}</span></span></button></li>`
        );
      })
      .join(
        '',
      )}${examStep('blanc', 5, 'target', 'Facultatif', 'Examen blanc', !open ? '' : state.blanc[w.id] !== null ? `✓ Fait · ${state.blanc[w.id]} %` : 'Pour s’entraîner')}${examStep('reel', 6, 'cup', 'Pour valider le monde', 'Vrai examen', !open ? '' : worldDone(w.id) ? `✓ Réussi · ${state.real[w.id]} %` : state.real[w.id] !== null ? `Meilleur score : ${state.real[w.id]} %` : 'À toi de jouer')}</ol></section>` +
    `<aside class="journey-aside">${nextStepCard(w)}</aside></div>`
  );
}

/* ---------- Examens ---------- */
function examPage() {
  const w = worlds[state.world],
    kind = state.examKind,
    reel = kind === 'reel',
    open = examsOpen(w.id);
  return (
    `<div class="lesson-view">` +
    `<button class="back" data-go="world">${icon('back')} ${w.name}</button>` +
    `<section class="lesson-card exam-intro">${emblem(reel ? 'cup' : 'target', reel ? '#E0B44D' : '#6B7FB8', 'xl')}` +
    `<span class="eyebrow">${w.name}</span>` +
    `<h1>${EXAMS[kind].label}</h1>` +
    `<p>${reel ? 'L’épreuve qui valide ce monde. Obtiens au moins 70 % pour le terminer.' : 'Un entraînement dans les conditions du vrai examen. Facultatif : rien ne se débloque.'}</p>` +
    `<div class="exam-facts">` +
    `<div><b>10</b>` +
    `<span>questions</span></div>` +
    `<div><b>1</b>` +
    `<span>essai</span></div>` +
    `<div><b>${reel ? '70 %' : '—'}</b>` +
    `<span>${reel ? 'pour réussir' : 'score indicatif'}</span></div></div>` +
    `<p class="exam-xp">${reel ? '+20 XP par bonne réponse · +100 XP à la première réussite · 1 à 3 étoiles' : '+5 XP par bonne réponse · aucun badge'}</p>${open ? iconButton('Commencer l’examen', 'data-start-exam') : `<button class="btn" disabled>${icon('lock')} Termine les 5 sujets</button>`}${reel && open && state.blanc[w.id] === null ? `<button class="text-button center-link" data-exam="blanc">Envie de t’entraîner ? Faire l’examen blanc →</button>` : ''}${!open ? '<span class="lesson-note">Les deux examens se débloquent ensemble.</span>' : '<span class="lesson-note">Les corrections s’affichent à la fin.</span>'}</section></div>`
  );
}

function quizPage() {
  if (!quiz) return detail();
  const q = quiz.questions[quiz.index],
    f = quiz.feedback,
    isExam = quiz.kind !== 'quiz',
    total = quiz.questions.length,
    L = LEVELS[quiz.level],
    w = worlds[quiz.world];
  const eyebrow = isExam
    ? `${EXAMS[quiz.kind].label} · ${w.name}`
    : `Sujet ${quiz.topic + 1} · ${topics[quiz.world][quiz.topic].name} · Quiz ${L.label.toLowerCase()}`;
  const gain = quiz.replay ? '' : `<span>+${L.xp[quiz.attempt - 1]} XP</span>`;
  return (
    `<div class="quiz">` +
    `<div class="quiz-top">` +
    `<button class="icon-btn" data-quit aria-label="Quitter ${isExam ? 'l’examen' : 'le quiz'}">${icon('x')}</button>` +
    `<div class="progress" role="progressbar" aria-valuenow="${quiz.index}" aria-valuemin="0" aria-valuemax="${total}" aria-label="Questions terminées">` +
    `<span style="width:${(quiz.index / total) * 100}%"></span></div>` +
    `<span class="question-count">${quiz.index + 1} / ${total}</span></div>` +
    `<span class="eyebrow">${eyebrow}</span>` +
    `<h1>${q.enonce}</h1>` +
    `<div class="answers" role="group" aria-label="Choisis une réponse">${q.answers
      .map(
        (a, i) =>
          `<button class="answer ${quiz.selected === i ? 'selected' : ''} ${quiz.done && !isExam && i === q.correct ? 'correct' : ''} ${f && quiz.selected === i && i !== q.correct ? 'wrong' : ''}" data-answer="${i}" aria-pressed="${quiz.selected === i}" ${f ? 'disabled' : ''}>` +
          `<span class="letter">${quiz.done && !isExam && i === q.correct ? icon('check') : f && quiz.selected === i && i !== q.correct ? icon('x') : String.fromCharCode(65 + i)}</span>` +
          `<span>${a}</span></button>`,
      )
      .join('')}</div>${
      f
        ? `<section class="feedback ${f === 'correct' ? 'good' : quiz.done ? 'reveal' : 'retry'}" role="status">${mascot(f === 'correct' ? 'cheer' : quiz.done ? 'think' : 'oops', 'fb-mascot')}` +
          `<div class="fb-body">` +
          `<h2>${f === 'correct' ? `Bien joué ! ${gain}` : quiz.done ? 'On apprend aussi en se trompant.' : 'Essaie encore !'}</h2>` +
          `<p>${quiz.done ? q.explanation : 'Il te reste un essai.'}</p>${iconButton(quiz.done ? 'Continuer' : 'Réessayer', quiz.done ? 'data-next' : 'data-retry', f === 'correct' ? 'green' : '')}</div></section>`
        : `<div class="quiz-bottom">${iconButton(isExam && quiz.index === total - 1 ? 'Terminer l’examen' : 'Valider', `data-submit ${quiz.selected === null ? 'disabled' : ''}`)}</div>`
    }</div>`
  );
}

function result() {
  if (!quiz || !quiz.applied)
    return `<div class="empty">${mascot('sleep', 'empty-mascot')}<h1>Ton prochain quiz t’attend.</h1>${iconButton('Voir les mondes', 'data-go="map"')}</div>`;
  const w = worlds[quiz.world],
    isExam = quiz.kind !== 'quiz',
    reel = quiz.kind === 'reel',
    l = quiz.level,
    t = quiz.topic;
  let title, text, actions;
  if (!isExam) {
    const last = l === 3;
    title = quiz.passed ? (last ? 'Sujet terminé !' : 'Quiz validé !') : 'On réessaie ?';
    text = quiz.passed
      ? quiz.replay
        ? 'Quiz déjà validé : pas d’XP en rejeu.'
        : last
          ? t < 4
            ? `Le sujet ${t + 2} est débloqué.`
            : 'Les deux examens sont débloqués !'
          : `Le quiz ${LEVELS[l + 1].label.toLowerCase()} est débloqué.`
      : `Il faut ${quiz.need} bonnes réponses sur ${quiz.questions.length}. Relis les explications et rejoue.`;
    actions = quiz.passed
      ? last
        ? iconButton('Continuer', 'data-go="world"')
        : iconButton(`Quiz suivant ${icon('arrow')}`, 'data-next-quiz') +
          '<button class="back result-back" data-go="world">Retour au monde</button>'
      : iconButton('Rejouer ce quiz', 'data-replay') +
        '<button class="back result-back" data-go="world">Retour au monde</button>';
  } else if (reel) {
    title = quiz.passed ? 'Monde terminé !' : 'Pas encore…';
    text = quiz.passed
      ? `${w.name} : vrai examen réussi.`
      : 'Il faut 70 % pour valider ce monde. Relis les corrections, révise, puis réessaie.';
    actions = quiz.passed
      ? iconButton(`Choisir un autre monde ${icon('arrow')}`, 'data-go="map"') +
        '<button class="back result-back" data-go="world">Retour au monde</button>'
      : iconButton('Réessayer le vrai examen', 'data-replay') +
        '<button class="back result-back" data-exam="blanc">Faire l’examen blanc</button><button class="back result-back" data-go="world">Réviser les sujets</button>';
  } else {
    title = 'Examen blanc terminé';
    text =
      'Un bon entraînement. Rien ne se débloque : tu peux passer au vrai examen quand tu veux.';
    actions =
      iconButton(`Passer au vrai examen ${icon('arrow')}`, 'data-exam="reel"') +
      '<button class="back result-back" data-replay>Refaire l’examen blanc</button>';
  }
  const good = isExam ? (reel ? quiz.passed : true) : quiz.passed;
  const stars = reel && quiz.passed ? (quiz.score >= 90 ? 3 : quiz.score >= 80 ? 2 : 1) : 0;
  return (
    `<section class="result">${good ? confetti() : ''}${mascot(good ? 'cheer' : 'think', 'result-mascot')}` +
    `<h1>${title}</h1>` +
    `<p>${text}</p>${isExam ? `<div class="exam-score ${quiz.passed ? 'passed' : ''}">${quiz.score} %</div>` : ''}${reel && quiz.passed ? starRow(stars, 'big') : ''}` +
    `<div class="result-numbers">` +
    `<div>` +
    `<span>Bonnes réponses</span>` +
    `<strong>${quiz.correct}` +
    `<small> / ${quiz.questions.length}</small></strong></div>` +
    `<div>` +
    `<span>XP gagnés</span>` +
    `<strong class="gold">+${quiz.xp}</strong>${quiz.bonus ? `<small class="bonus">dont ${quiz.bonus} XP de bonus</small>` : ''}</div></div>${quiz.newBadges.map((b) => `<div class="new-badge">${emblem(b.art, b.color, 'lg')}<div><span class="eyebrow">Nouveau badge</span><strong>${b.name}</strong><small>${b.cond}</small></div></div>`).join('')}${actions}${
      quiz.review.length
        ? `<details class="review">` +
          `<summary>${isExam ? 'Corrections' : 'Revoir mes erreurs'} (${quiz.review.length})</summary>${quiz.review.map((q) => `<article><h2>${q.enonce}</h2><p><b>${q.answers[q.correct]}</b></p><p>${q.explanation}</p></article>`).join('')}</details>`
        : ''
    }</section>`
  );
}

function achievements() {
  const badges = badgeDefs(),
    got = badges.filter((b) => b.got).length;
  return (
    `<div class="map-heading">` +
    `<div>` +
    `<h1>Ma progression</h1>` +
    `<p>${got} badges sur ${badges.length} · ${completed()} mondes sur 7 terminés</p></div>` +
    `<span class="world-count">${icon('bolt')} ${state.xp} XP</span></div>` +
    `<div class="strip">${[
      [state.xp, 'XP total'],
      [`${completed()} / 7`, 'Mondes terminés'],
      [totalStars(), 'Étoiles'],
      [`${worlds.reduce((a, x) => a + doneSujets(x.id), 0)} / 35`, 'Sujets terminés'],
    ]
      .map((x) => `<div class="stat"><strong>${x[0]}</strong><span>${x[1]}</span></div>`)
      .join('')}</div>` +
    `<h2 class="section-title">Mes mondes</h2>` +
    `<ul class="world-rows">${worlds
      .map(
        (x) =>
          `<li class="world-row">` +
          `<span class="row-emb">${emb(x)}</span>` +
          `<div class="row-main">` +
          `<strong>${x.name}</strong>` +
          `<div class="progress" role="progressbar" aria-label="Sujets terminés" aria-valuenow="${doneSujets(x.id)}" aria-valuemin="0" aria-valuemax="5">` +
          `<span style="width:${(doneSujets(x.id) / 5) * 100}%"></span></div>` +
          `<small>${doneSujets(x.id)} / 5 sujets · Examen blanc : ${state.blanc[x.id] === null ? '—' : state.blanc[x.id] + ' %'} · Vrai examen : ${state.real[x.id] === null ? '—' : state.real[x.id] + ' %'} ${state.real[x.id] !== null && worldDone(x.id) ? starRow(starsOf(x.id)) : ''}</small></div>` +
          `<button class="btn secondary small" data-world="${x.id}">Ouvrir</button></li>`,
      )
      .join('')}</ul>` +
    `<h2 class="section-title">Mes badges</h2>` +
    `<div class="badges">${badges.map((b) => `<article class="badge ${b.got ? '' : 'locked'}">${emblem(b.art, b.color, b.got ? 'lg' : 'lg off')}<h2>${b.name}</h2><p>${b.got ? '✓ Obtenu' : b.cond}</p></article>`).join('')}</div></section>`
  );
}
function guide() {
  return (
    `<div class="guide">` +
    `<button class="back" data-go="map">${icon('back')} Les mondes</button>` +
    `<h1>Ton monde, ton rythme.</h1>` +
    `<p>Tous les mondes sont ouverts. Choisis celui qui t’intéresse.</p>` +
    `<details open>` +
    `<summary>Comment terminer un monde ?</summary>` +
    `<p>Chaque monde a cinq sujets, à faire dans l’ordre. Dans un sujet, les quiz arrivent naturellement, de plus en plus difficiles : facile, moyen, difficile puis expert. Quand ils sont tous validés, le sujet suivant s’ouvre.</p>` +
    `<p>Quand les cinq sujets sont terminés, l’examen blanc et le vrai examen s’ouvrent ensemble. L’examen blanc est facultatif : tu peux passer directement au vrai examen. Il faut 70 % pour le réussir : le monde est alors terminé et tu gagnes un badge.</p></details>` +
    `<details>` +
    `<summary>XP, étoiles et badges</summary>` +
    `<p>Un quiz rapporte 10, 15, 20 ou 30 XP par bonne réponse au premier essai selon son niveau, et un peu moins au second. Le vrai examen rapporte 20 XP par bonne réponse, plus 100 XP la première fois que tu le réussis. Tu gagnes 1 à 3 étoiles selon ton score.</p></details>` +
    `<details>` +
    `<summary>À propos de la maquette</summary>` +
    `<p>Projet SAÉ 3.02 — IUT Nice Côte d’Azur. PHP, HTML, CSS et JavaScript. Les questions sont une banque de démonstration réutilisée entre les quiz ; le nombre de questions, les seuils et les gains d’XP sont à confirmer. La progression se réinitialise au rechargement : le vrai site la gardera avec un cookie et MariaDB. Aucun compte ni base de données dans la maquette.</p></details></div>`
  );
}
function render() {
  state.page = canonical(state.page);
  if (state.page === 'quiz' && !quiz) state.page = 'world';
  const pages = {
    map,
    world: detail,
    exam: examPage,
    quiz: quizPage,
    result,
    achievements,
    guide,
  };
  shell(pages[state.page]());
}
function modal(title, text, quit = false) {
  const d = $('#dialog');
  d.innerHTML =
    `${mascot(quit ? 'think' : 'happy', 'dialog-mascot')}` +
    `<h2 id="dialog-title">${title}</h2>` +
    `<p>${text}</p>${iconButton(quit ? 'Continuer' : 'Compris', 'data-close')}${quit ? '<button class="back" data-confirm-quit>Quitter</button>' : ''}`;
  d.showModal();
}
