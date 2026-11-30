import java.io.BufferedReader;
import java.io.InputStreamReader;
import java.net.URL;
import java.net.URLConnection;
import org.json.JSONArray;
import org.json.JSONObject;

public static void main (String args[]){
  public void importQR(String urlDuSite) {
        try {
            // 1. Création de l'URL (Page 18 du cours)
            URL u;
            try{
                u = new URL(urlDuSite);
            } catch (MalformedURLException e) {
                e.printStackTrace();
                u = null;
            }

            // 2. Ouverture de la connexion (Page 17 du cours)
            try {
                URLConnection c = u.openConnection();
                c.setConnectTimeout(60000); // Temps max pour se connecter
                c.setReadTimeout(60000);    // Temps max pour lire
                System.out.println("Connexion JAVA réussie");
            }
            // 3. Lecture du flux (Page 16 du cours)
            BufferedReader in = new BufferedReader(
                new InputStreamReader(c.getInputStream(), "UTF-8")
            );

            // 4. On lit la réponse et on la met dans un StringBuilder (Page 3 du cours)
            StringBuilder sb = new StringBuilder();
            String inputLine;
            while ((inputLine = in.readLine()) != null) {
                sb.append(inputLine);
            }
            in.close(); // Il faut bien fermer le flux de lecture (Page 16)

            // 5. On transforme le texte en objet JSON (Page 10 du cours)
            String jsonText = sb.toString();
            System.out.println("jsonText");
        }
    importQR("https://www.example.com")
}
