import java.net.*;
import java.io.*;
import java.util.Scanner;

public class ServeurB_distant {

    public static void main(String[] args) {

        try {

            // Serveur sur le port 1027
            ServerSocket server = new ServerSocket(1027);

            System.out.println("Serveur en attente de connexion...");

            Socket socket = server.accept();

            System.out.println("Client connecté");

            // Lecture des messages envoyés par A
            Scanner in = new Scanner(socket.getInputStream());

            while (true) {

                String msg = in.nextLine();

                System.out.println("A : " + msg);

                // arrêt si stop
                if (msg.equals("stop")) {
                    break;
                }
            }

            in.close();
            socket.close();
            server.close();

            System.out.println("Serveur arrêté");

        } catch (Exception e) {
            System.out.println("Erreur : " + e.getMessage());
        }
    }
}