import java.net.InetAddress;
import java.util.Scanner;

public class TP4Exo1 {

    public static void main(String[] args) {

        try {

            // Adresse de la machine locale
            InetAddress local =
                InetAddress.getLocalHost();

            System.out.println("Nom de la machine : "
                    + local.getHostName());

            System.out.println("Adresse IP locale : "
                    + local.getHostAddress());

            Scanner clavier =
                new Scanner(System.in);

            while (true) {

                System.out.print("\nEntrez un nom de machine : ");

                String nom =
                    clavier.nextLine();

                // arrêt
                if (nom.equals("stop")) {
                    break;
                }

                try {

                    // Recherche adresse IP
                    InetAddress adresse =
                        InetAddress.getByName(nom);

                    System.out.println(
                        "Adresse IP : "
                        + adresse.getHostAddress()
                    );

                } catch (Exception e) {

                    System.out.println(
                        "Machine inconnue."
                    );
                }
            }

            clavier.close();

            System.out.println("Programme terminé.");

        } catch (Exception e) {

            System.out.println(
                "Erreur : " + e.getMessage()
            );
        }
    }
}