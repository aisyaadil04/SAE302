'use strict';

// Parcours du joueur : startQuiz ouvre une série, submitAnswer corrige une réponse,
// puis finishQuiz attribue les points et affiche le bilan.

/* ---------- Règles de la version 2 (voir le TP1) ----------
   Monde : 5 sujets dans l’ordre → examen blanc (facultatif) et vrai examen débloqués ensemble.
   Sujet : 4 quiz dans l’ordre facile, moyen, difficile, expert (le joueur ne choisit pas).
   Quiz : 2 essais par question, validé à 50 %. Examens : 1 essai, corrections à la fin, réussite à 70 %.
   Le nombre de questions par quiz est illustratif ; les questions sont réutilisées (banque de démonstration). */
const LEVELS = [
  { label: 'Facile', questionCount: 2, xp: [10, 5] },
  { label: 'Moyen', questionCount: 3, xp: [15, 8] },
  { label: 'Difficile', questionCount: 4, xp: [20, 10] },
  { label: 'Expert', questionCount: 5, xp: [30, 15] },
];
const EXAMS = {
  blanc: { label: 'Examen blanc', perAnswer: 5 },
  reel: { label: 'Vrai examen', perAnswer: 20, bonus: 100 },
};
const BADGE_NAMES = [
  'Explorateur du Web',
  'Détecteur de menaces',
  'Maître des mots de passe',
  'Protecteur du matériel',
  'Navigateur prudent',
  'Gardien des données',
  'Chasseur de phishing',
];

// learn[monde][sujet] compte les niveaux validés (0 à 4).
// Un score d’examen à null indique que le joueur ne l’a pas encore passé.
// Ce profil de démonstration est recréé à chaque ouverture de la page.

const demo = () => ({
  xp: 340,
  learn: [
    [4, 4, 4, 4, 4],
    [4, 4, 4, 4, 4],
    [4, 2, 0, 0, 0],
    [0, 0, 0, 0, 0],
    [0, 0, 0, 0, 0],
    [0, 0, 0, 0, 0],
    [0, 0, 0, 0, 0],
  ],
  blanc: [90, null, null, null, null, null, null],
  real: [100, 80, null, null, null, null, null],
  first: [true, true, false, false, false, false, false],
});
const state = Object.assign({ world: 2, topic: 0, examKind: 'reel', page: 'map' }, demo());

/* ---------- Chargement des questions depuis MariaDB ---------- */
async function chargerQuestionsBDD() {
  const response = await fetch('/api/questions.php', {
    cache: 'no-store',
  });

  if (!response.ok) {
    throw new Error(`Erreur HTTP ${response.status}`);
  }

  const data = await response.json();

  if (!Array.isArray(data.questions) || data.questions.length !== 280) {
    throw new Error('La banque de questions est incomplète.');
  }

  const nouveauxTopics = topics.map((monde) =>
    monde.map(() => [])
  );

  for (const question of data.questions) {
    const monde = question.monde - 1;
    const sujet = question.sujet - 1;

    if (
      !nouveauxTopics[monde]?.[sujet] ||
      !Number.isInteger(question.niveau) ||
      question.niveau < 1 ||
      question.niveau > 4 ||
      !Array.isArray(question.answers) ||
      question.answers.length !== 4 ||
      !Number.isInteger(question.correct) ||
      question.correct < 0 ||
      question.correct >= 4
    ) {
      throw new Error('Une question contient des données invalides.');
    }

    nouveauxTopics[monde][sujet].push({
      id: question.id,
      niveau: question.niveau,
      enonce: question.enonce,
      answers: question.answers,
      correct: question.correct,
      explanation: question.explanation,
    });
  }

  // Verify every subject before replacing demonstration data
  topics.forEach((monde, m) => {
    monde.forEach((sujet, s) => {
      if (nouveauxTopics[m][s].length !== 8) {
        throw new Error('Nombre de questions incorrect pour un sujet.');
      }
    });
  });

  // Preserve the existing worlds, subjects and icons
  topics.forEach((monde, m) => {
    monde.forEach((sujet, s) => {
      sujet.questions = nouveauxTopics[m][s];
    });
  });

  console.log('280 questions chargées depuis MariaDB.');
}

/* ---------- Règles de déblocage ---------- */
const sujetDone = (w, t) => state.learn[w][t] >= 4;
const sujetOpen = (w, t) => t === 0 || sujetDone(w, t - 1);
const doneSujets = (w) => state.learn[w].filter((v) => v >= 4).length;
const nextSujet = (w) => {
  const i = state.learn[w].findIndex((v) => v < 4);
  return i < 0 ? 4 : i;
};
const examsOpen = (w) => doneSujets(w) === 5;
const worldDone = (w) => state.real[w] !== null && state.real[w] >= 70;
const completed = () => worlds.filter((x) => worldDone(x.id)).length;

function starsOf(worldIndex) {
  const score = state.real[worldIndex];
  if (score === null || score < 70) return 0;
  if (score >= 90) return 3;
  if (score >= 80) return 2;
  return 1;
}

const totalStars = () => worlds.reduce((a, x) => a + starsOf(x.id), 0);
const quizCount = () => state.learn.flat().reduce((a, v) => a + v, 0);
const badgeDefs = () => [
  {
    name: 'Premier pas',
    art: 'spark',
    color: '#E0B44D',
    cond: 'Valider ton premier quiz',
    got: quizCount() > 0,
  },
  ...worlds.map((x, i) => ({
    name: BADGE_NAMES[i],
    art: x.art,
    color: x.color,
    cond: `Réussir le vrai examen du monde ${i + 1}`,
    got: worldDone(i),
  })),
  {
    name: 'Cyber Guardian',
    art: 'trophy',
    color: '#8CA060',
    cond: 'Terminer les sept mondes',
    got: completed() === 7,
  },
];
const gotBadges = () =>
  badgeDefs()
    .filter((b) => b.got)
    .map((b) => b.name);

/* ---------- Navigation ---------- */
const canonical = (page) =>
  ['world', 'exam', 'quiz', 'result', 'achievements', 'guide'].includes(page) ? page : 'map';
function route(page) {
  if (page === 'exam') return `exam/${state.world + 1}/${state.examKind}`;
  return ['world', 'quiz', 'result'].includes(page) ? `${page}/${state.world + 1}` : page;
}
function goto(page) {
  const target = canonical(page),
    hash = '#' + route(target);
  if (location.hash === hash) {
    state.page = target;
    render();
    scrollTo(0, 0);
    $('#main').focus({ preventScroll: true });
  } else location.hash = hash;
}
function readRoute() {
  const [page, id, sub] = location.hash.slice(1).split('/');
  state.page = canonical(page);
  if (id && /^[1-7]$/.test(id)) state.world = +id - 1;
  if (page === 'exam' && ['blanc', 'reel'].includes(sub)) state.examKind = sub;
}

/* ---------- Quiz et examens ---------- */
let quiz = null;

// Les niveaux longs continuent dans le sujet suivant et reviennent au premier en fin de monde.
function questionsForLevel(worldIndex, topicIndex, levelIndex) {
  const worldTopics = topics[worldIndex];
  const questions = [];
  const niveau = levelIndex + 1;

  // Select questions from the requested difficulty only
  for (let offset = 0; offset < worldTopics.length; offset++) {
    const index = (topicIndex + offset) % worldTopics.length;

    const questionsNiveau = worldTopics[index].questions.filter(
      (question) => question.niveau === niveau
    );

    questions.push(...questionsNiveau);
  }

  return questions.slice(0, LEVELS[levelIndex].questionCount);
}
function startQuiz(kind = 'quiz', topicIndex = state.topic, levelIndex = 0) {
  const worldIndex = state.world;
  const isLesson = kind === 'quiz';
  if (
    isLesson &&
    (!sujetOpen(worldIndex, topicIndex) || levelIndex > state.learn[worldIndex][topicIndex])
  ) {
    modal(
      'Une étape à la fois.',
      'Les quiz se font dans l’ordre. Termine le quiz précédent pour continuer.',
    );
    return;
  }
  if (!isLesson && !examsOpen(worldIndex)) {
    modal('Pas encore !', 'Termine les cinq sujets pour débloquer les deux examens.');
    return;
  }
  const questions = isLesson
    ? questionsForLevel(worldIndex, topicIndex, levelIndex)
    : topics[worldIndex].flatMap((topic) => topic.questions);
  quiz = {
    world: worldIndex,
    kind,
    topic: topicIndex,
    level: levelIndex,
    questions,
    index: 0,
    selected: null,
    attempt: 1,
    feedback: null,
    done: false,
    xp: 0,
    correct: 0,
    review: [],
    applied: false,
    replay: isLesson && state.learn[worldIndex][topicIndex] > levelIndex,
  };
  goto('quiz');
}

function nextQuestion() {
  if (quiz.index === quiz.questions.length - 1) {
    finishQuiz();
    return;
  }
  quiz.index++;
  quiz.selected = null;
  quiz.attempt = 1;
  quiz.feedback = null;
  quiz.done = false;
  render();
  $('#main').focus();
  scrollTo(0, 0);
}

function submitAnswer() {
  if (!quiz || quiz.selected === null || quiz.feedback || quiz.applied) return;
  const question = quiz.questions[quiz.index];
  const isCorrect = quiz.selected === question.correct;
  const isExam = quiz.kind !== 'quiz';
  if (isCorrect) {
    quiz.correct++;
    if (!isExam && !quiz.replay) {
      quiz.xp += LEVELS[quiz.level].xp[quiz.attempt - 1];
    }
  }
  quiz.done = isCorrect || quiz.attempt === 2 || isExam;
  if (quiz.done && !isCorrect) quiz.review.push(question);
  // En examen, le joueur découvre ses erreurs sur l’écran de résultat.
  if (isExam) {
    nextQuestion();
    return;
  }
  quiz.feedback = isCorrect ? 'correct' : 'wrong';
  render();
  $('.feedback')?.scrollIntoView({ block: 'nearest', behavior: 'smooth' });
}

function scoreLesson() {
  quiz.need = Math.ceil(quiz.questions.length / 2);
  quiz.passed = quiz.correct >= quiz.need;
  if (quiz.passed && !quiz.replay) {
    state.learn[quiz.world][quiz.topic] = quiz.level + 1;
  }
}

function scoreExam() {
  const worldIndex = quiz.world;
  quiz.passed = quiz.score >= 70;
  quiz.xp = quiz.correct * EXAMS[quiz.kind].perAnswer;
  if (quiz.kind === 'blanc') {
    state.blanc[worldIndex] = Math.max(state.blanc[worldIndex] ?? 0, quiz.score);
    return;
  }
  state.real[worldIndex] = Math.max(state.real[worldIndex] ?? 0, quiz.score);
  if (quiz.passed && !state.first[worldIndex]) {
    state.first[worldIndex] = true;
    quiz.bonus = EXAMS.reel.bonus;
    quiz.xp += quiz.bonus;
  }
}

function finishQuiz() {
  // Un double clic sur « Continuer » ne doit créditer la partie qu’une fois.
  if (quiz.applied) return;
  quiz.applied = true;
  const previousBadges = gotBadges();
  quiz.score = Math.round((quiz.correct / quiz.questions.length) * 100);
  if (quiz.kind === 'quiz') {
    scoreLesson();
  } else {
    scoreExam();
  }
  state.xp += quiz.xp;
  quiz.newBadges = badgeDefs().filter(
    (badge) => badge.got && !previousBadges.includes(badge.name),
  );
  goto('result');
}

// Les boutons portent un attribut data-* qui indique l’action à effectuer.

document.addEventListener('click', (event) => {
  if (event.target.closest('.skip')) {
    event.preventDefault();
    $('#main').focus();
    return;
  }
  const button = event.target.closest('button');
  if (!button) return;
  if (button.dataset.go) goto(button.dataset.go);
  if (button.hasAttribute('data-world')) {
    state.world = +button.dataset.world;
    goto('world');
  }
  if (button.hasAttribute('data-topic')) {
    const topicIndex = +button.dataset.topic;
    if (!sujetOpen(state.world, topicIndex))
      modal('Une étape à la fois.', `Termine le sujet ${topicIndex} pour ouvrir celui-ci.`);
    else {
      state.topic = topicIndex;
      const levelIndex = state.learn[state.world][topicIndex];
      startQuiz('quiz', topicIndex, levelIndex >= 4 ? 0 : levelIndex);
    }
  }
  if (button.hasAttribute('data-exam')) {
    state.examKind = button.dataset.exam;
    if (!examsOpen(state.world))
      modal(
        'Pas encore !',
        'Les deux examens se débloquent quand les cinq sujets sont terminés.',
      );
    else goto('exam');
  }
  if (button.hasAttribute('data-start-exam')) startQuiz(state.examKind);
  if (button.hasAttribute('data-replay') && quiz) startQuiz(quiz.kind, quiz.topic, quiz.level);
  if (button.hasAttribute('data-next-quiz') && quiz)
    startQuiz('quiz', quiz.topic, quiz.level + 1);
  if (button.hasAttribute('data-answer') && quiz && !quiz.feedback && !quiz.applied) {
    quiz.selected = +button.dataset.answer;
    render();
    $(`[data-answer="${quiz.selected}"]`)?.focus();
  }
  if (button.hasAttribute('data-submit')) submitAnswer();
  if (button.hasAttribute('data-retry') && quiz) {
    quiz.attempt = 2;
    quiz.selected = null;
    quiz.feedback = null;
    render();
    $('.answer')?.focus();
  }
  if (button.hasAttribute('data-next') && quiz?.done && !quiz.applied) nextQuestion();
  if (button.hasAttribute('data-quit'))
    modal(
      'Faire une pause ?',
      `${quiz.kind === 'quiz' ? 'Ce quiz' : 'Cet examen'} sera à recommencer.`,
      true,
    );
  if (button.hasAttribute('data-close')) $('#dialog').close();
  if (button.hasAttribute('data-confirm-quit')) {
    $('#dialog').close();
    quiz = null;
    goto('world');
  }
});
window.addEventListener('hashchange', () => {
  readRoute();
  render();
  scrollTo(0, 0);
  $('#main').focus({ preventScroll: true });
});
// Start the website only after loading real questions
async function initialiserApplication() {
  try {
    await chargerQuestionsBDD();

    readRoute();
    render();

  } catch (error) {
    console.error('Erreur de chargement des questions :', error);

    document.querySelector('#app').textContent =
      'Impossible de charger les questions. Veuillez réessayer plus tard.';
  }
}

initialiserApplication();
