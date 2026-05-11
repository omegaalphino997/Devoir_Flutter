import java.net.*;
import java.io.*;
import java.util.Scanner;

public class ServeurMulticli {

    public static void main(String[] args) {

        try {

            ServerSocket server =
                new ServerSocket(1027);

            System.out.println("Serveur démarré...");

            while (true) {

                Socket socket = server.accept();

                System.out.println("Nouveau client connecté");

                // un thread par client
                new Thread(() -> gererClient(socket)).start();
            }

        } catch (Exception e) {

            System.out.println(e.getMessage());
        }
    }

    static void gererClient(Socket socket) {

        try {

            Scanner in =
                new Scanner(socket.getInputStream());

            PrintStream out =
                new PrintStream(socket.getOutputStream());

            // attendre première requête
            String req = in.nextLine();

            System.out.println(
                "Requête client : " + req
            );

            int compteur = 1;

            while (true) {

                // vérifier si client veut quitter
                if (in.hasNextLine()) {

                    String msg = in.nextLine();

                    if (msg.equals("stop")) {

                        System.out.println(
                            "Client déconnecté"
                        );

                        break;
                    }
                }

                // envoyer message régulier
                out.println(
                    "Message serveur numéro "
                    + compteur
                );

                compteur++;

                // pause 2 secondes
                Thread.sleep(2000);
            }

            socket.close();

        } catch (Exception e) {

            System.out.println(
                "Connexion interrompue"
            );
        }
    }
}