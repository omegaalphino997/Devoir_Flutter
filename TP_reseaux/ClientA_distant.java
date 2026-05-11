import java.net.*;
import java.io.*;
import java.util.Scanner;

public class ClientA_distant {

    public static void main(String[] args) {

        try {

            // Connexion au serveur (machine B)
            Socket socket = new Socket("192.168.1.10", 1027);

            System.out.println("Connecté au serveur");

            Scanner clavier = new Scanner(System.in);

            PrintStream out = new PrintStream(socket.getOutputStream());

            while (true) {

                System.out.print("Message : ");
                String msg = clavier.nextLine();

                // envoi au serveur
                out.println(msg);

                // arrêt si stop
                if (msg.equals("stop")) {
                    break;
                }
            }

            out.close();
            clavier.close();
            socket.close();

            System.out.println("Client arrêté");

        } catch (Exception e) {
            System.out.println("Erreur : " + e.getMessage());
        }
    }
}