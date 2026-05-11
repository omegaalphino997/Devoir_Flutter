//Code Java (même machine)

//Programme B (Serveur)
import java.io.*;
import java.net.*;
import java.util.Scanner;

public class ServeurB {

    public static void main(String[] args) {

        try {

            // Création du serveur sur le port 1027
            ServerSocket serveur = new ServerSocket(1027);

            System.out.println("Serveur en attente...");

            // Attente de connexion
            Socket socket = serveur.accept();

            System.out.println("Client connecté.");

            // Flux de lecture
            Scanner in = new Scanner(socket.getInputStream());

            while (true) {

                String message = in.nextLine();

                System.out.println("Message reçu : " + message);

                // Arrêt si stop
                if (message.equals("stop")) {
                    break;
                }
            }

            // Fermeture
            in.close();
            socket.close();
            serveur.close();

            System.out.println("Serveur arrêté.");

        } catch (Exception e) {

            System.out.println("Erreur : " + e.getMessage());
        }
    }
}