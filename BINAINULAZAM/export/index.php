
<?php

// Tell the client that the response contains JSON
header('Content-Type: application/json; charset=utf-8');

try {
    // Reuse the existing PDO connection
    require_once '/var/www/cyberquest-config/db.php';

    // Retrieve all questions from MariaDB
    $sql = "SELECT idQuestion, typeQuestion, enonce
            FROM question
            ORDER BY idQuestion";

    $stmt = $pdo->query($sql);
    $questions = $stmt->fetchAll(PDO::FETCH_ASSOC);

    // Retrieve all answers from MariaDB
    $sql = "SELECT questionId, typeReponse, contenu, valide
            FROM reponse
            ORDER BY questionId, idReponse";

    $stmt = $pdo->query($sql);
    $reponses = $stmt->fetchAll(PDO::FETCH_ASSOC);

    // Prepare the JSON structure expected by Java
    $quiz = [];
    $indexQuestions = [];

    // Add each question to the export
    foreach ($questions as $question) {
        $id = (int) $question['idQuestion'];

        $indexQuestions[$id] = count($quiz);

        $quiz[] = [
            'type' => $question['typeQuestion'],
            'enonce' => $question['enonce'],
            'reponses' => []
        ];
    }

    // Attach each answer to its corresponding question
    foreach ($reponses as $reponse) {
        $idQuestion = (int) $reponse['questionId'];

        if (!isset($indexQuestions[$idQuestion])) {
            continue;
        }

        $index = $indexQuestions[$idQuestion];

        $quiz[$index]['reponses'][] = [
            'type' => $reponse['typeReponse'],
            'contenu' => $reponse['contenu'],
            'valide' => (bool) $reponse['valide']
        ];
    }

    // Convert PHP arrays into JSON
    echo json_encode(
        ['quiz' => $quiz],
        JSON_UNESCAPED_UNICODE | JSON_THROW_ON_ERROR
    );

} catch (Throwable $e) {

    // Record errors in the server logs
    error_log($e->getMessage());

    // Return a generic error without exposing database details
    http_response_code(500);

    echo '{"erreur":"Erreur lors de l export JSON."}';
}
