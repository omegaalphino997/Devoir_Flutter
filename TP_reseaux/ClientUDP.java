import java.net.*;
import java.util.Scanner;

public class ClientUDP {

    public static void main(String[] args) {

        try {

            Scanner clavier = new Scanner(System.in);

            // Création socket UDP
            DatagramSocket socket =
                new DatagramSocket();

            // Lecture clavier
            System.out.print("Message : ");
            String message = clavier.nextLine();

            // Conversion en bytes
            byte[] data = message.getBytes();

            // Adresse du serveur
            InetAddress adresse =
                InetAddress.getByName("localhost");

            // Création du paquet UDP
            DatagramPacket packet =
                new DatagramPacket(
                    data,
                    data.length,
                    adresse,
                    9876
                );

            // Envoi
            socket.send(packet);

            System.out.println("Message envoyé.");

            socket.close();
            clavier.close();

        } catch (Exception e) {

            System.out.println("Erreur : " + e.getMessage());
        }
    }
}