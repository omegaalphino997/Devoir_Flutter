import java.util.Scanner;

public class LectureChaines {
    public static void main(String[] args) {

        Scanner scanner = new Scanner(System.in);
        String texte;

        // Boucle infinie
        while (true) {

            System.out.print("Entrez une chaine : ");
            texte = scanner.nextLine();

            // Vérifie si l'utilisateur tape "stop"
            if (texte.equals("stop")) {
                break;
            }

            // Affichage de la chaine
            System.out.println("Vous avez saisi : " + texte);
        }

        System.out.println("Programme arrêté.");
        scanner.close();
    }
}