import java.net.*;
import java.io.*;
import java.util.Scanner;

public class ServeurProxy {

    public static void main(String[] args) {

        try {

            ServerSocket server =
                new ServerSocket(1026);

            System.out.println(
                "Serveur proxy démarré..."
            );

            while (true) {

                Socket socket =
                    server.accept();

                new Thread(() ->
                    traiterClient(socket)
                ).start();
            }

        } catch (Exception e) {

            System.out.println(e.getMessage());
        }
    }

    static void traiterClient(Socket socket) {

        try {

            Scanner in =
                new Scanner(socket.getInputStream());

            PrintStream out =
                new PrintStream(socket.getOutputStream());

            while (true) {

                String req =
                    in.nextLine();

                // arrêt
                if (req.equals("stop")) {
                    break;
                }

                // GET nomMachine
                if (req.startsWith("GET ")) {

                    String nom =
                        req.substring(4);

                    try {

                        InetAddress adr =
                            InetAddress.getByName(nom);

                        out.println(
                            "IP "
                            + adr.getHostAddress()
                        );

                    } catch (Exception e) {

                        out.println(
                            "ERREUR Machine inconnue"
                        );
                    }
                }
            }

            socket.close();

        } catch (Exception e) {

            System.out.println(
                "Client déconnecté"
            );
        }
    }
}