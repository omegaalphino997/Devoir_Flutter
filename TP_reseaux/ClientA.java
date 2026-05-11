//Code Java (même machine)

//Programme A(Serveur)
import java.io.*;
import java.net.*;
import java.util.Scanner;

public class ClientA {

    public static void main(String[] args) {

        try {

            // Connexion au serveur
            Socket socket = new Socket("localhost", 1027);

            System.out.println("Connecté au serveur.");

            // Lecture clavier
            Scanner clavier = new Scanner(System.in);

            // Flux d'envoi
            PrintStream out = new PrintStream(socket.getOutputStream());

            while (true) {

                System.out.print("Entrez un message : ");

                String message = clavier.nextLine();

                // Envoi au serveur
                out.println(message);

                // Arrêt si stop
                if (message.equals("stop")) {
                    break;
                }
            }

            // Fermeture
            out.close();
            clavier.close();
            socket.close();

            System.out.println("Client arrêté.");

        } catch (Exception e) {

            System.out.println("Erreur : " + e.getMessage());
        }
    }
}