
<?php

// Return JSON data to the website
header('Content-Type: application/json; charset=utf-8');

try {
    // Reuse the existing database connection
    require_once '/var/www/cyberquest-config/db.php';

    // Retrieve questions with their theme, subject and difficulty
    $sql = "SELECT
                q.idQuestion,
                q.enonce,
                q.niveau,
                q.explication,
                t.ordre AS monde,
                t.nomTheme,
                s.ordre AS sujet,
                s.nomSujet
            FROM question q
            JOIN sujet s ON q.sujetId = s.idSujet
            JOIN theme t ON s.themeId = t.idTheme
            ORDER BY t.ordre, s.ordre, q.niveau, q.idQuestion";

    $stmt = $pdo->query($sql);
    $questionsBDD = $stmt->fetchAll(PDO::FETCH_ASSOC);

    // Retrieve the answers
    $sql = "SELECT
                questionId,
                contenu,
                valide
            FROM reponse
            ORDER BY questionId, idReponse";

    $stmt = $pdo->query($sql);
    $reponses = $stmt->fetchAll(PDO::FETCH_ASSOC);

    $questions = [];
    $indexQuestions = [];

    // Convert questions into the website's format
    foreach ($questionsBDD as $question) {
        $id = (int) $question['idQuestion'];

        $indexQuestions[$id] = count($questions);

        $questions[] = [
            'id' => $id,
            'monde' => (int) $question['monde'],
            'nomTheme' => $question['nomTheme'],
            'sujet' => (int) $question['sujet'],
            'nomSujet' => $question['nomSujet'],
            'niveau' => (int) $question['niveau'],
            'enonce' => $question['enonce'],
            'answers' => [],
            'correct' => null,
            'explanation' => $question['explication']
        ];
    }

    // Attach answers and identify the correct answer
    foreach ($reponses as $reponse) {
        $id = (int) $reponse['questionId'];

        if (!isset($indexQuestions[$id])) {
            continue;
        }

        $index = $indexQuestions[$id];
        $position = count($questions[$index]['answers']);

        $questions[$index]['answers'][] = $reponse['contenu'];

        if ((bool) $reponse['valide']) {
            $questions[$index]['correct'] = $position;
        }
    }

    // Return the result as JSON
    echo json_encode(
        ['questions' => $questions],
        JSON_UNESCAPED_UNICODE | JSON_THROW_ON_ERROR
    );

} catch (Throwable $e) {

    error_log($e->getMessage());

    http_response_code(500);

    echo '{"erreur":"Impossible de charger les questions."}';
}
