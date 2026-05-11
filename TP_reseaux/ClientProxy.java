import java.net.*;
import java.io.*;
import java.util.Scanner;

public class ClientProxy {

    public static void main(String[] args) {

        try {

            Socket socket =
                new Socket("localhost", 1026);

            Scanner clavier =
                new Scanner(System.in);

            Scanner in =
                new Scanner(socket.getInputStream());

            PrintStream out =
                new PrintStream(socket.getOutputStream());

            while (true) {

                System.out.print(
                    "Nom machine : "
                );

                String nom =
                    clavier.nextLine();

                // arrêt
                if (nom.equals("stop")) {

                    out.println("stop");

                    break;
                }

                // requête
                out.println("GET " + nom);

                // réponse
                String rep =
                    in.nextLine();

                System.out.println(
                    "Serveur : " + rep
                );
            }

            socket.close();
            clavier.close();

        } catch (Exception e) {

            System.out.println(
                e.getMessage()
            );
        }
    }
}