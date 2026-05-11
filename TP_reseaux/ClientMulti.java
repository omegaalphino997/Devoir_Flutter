import java.net.*;
import java.io.*;
import java.util.Scanner;

public class ClientMulti {

    public static void main(String[] args) {

        try {

            Socket socket =
                new Socket("localhost", 1027);

            Scanner clavier =
                new Scanner(System.in);

            Scanner in =
                new Scanner(socket.getInputStream());

            PrintStream out =
                new PrintStream(socket.getOutputStream());

            // première requête
            out.println("Bonjour serveur");

            // THREAD réception
            Thread recevoir = new Thread(() -> {

                try {

                    while (true) {

                        String msg =
                            in.nextLine();

                        System.out.println(
                            "Serveur : " + msg
                        );
                    }

                } catch (Exception e) {
                }
            });

            recevoir.start();

            // lecture clavier
            while (true) {

                String msg =
                    clavier.nextLine();

                if (msg.equals("stop")) {

                    out.println("stop");

                    socket.close();

                    break;
                }
            }

            clavier.close();

        } catch (Exception e) {

            System.out.println(
                e.getMessage()
            );
        }
    }
}