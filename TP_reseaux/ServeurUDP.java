import java.net.*;

public class ServeurUDP {

    public static void main(String[] args) {

        try {

            // Socket UDP sur le port 9876
            DatagramSocket socket =
                new DatagramSocket(9876);

            System.out.println("Serveur UDP en attente...");

            // Buffer de réception
            byte[] buffer = new byte[1024];

            // Paquet UDP
            DatagramPacket packet =
                new DatagramPacket(buffer, buffer.length);

            // Réception du message
            socket.receive(packet);

            // Conversion en chaîne
            String message = new String(
                packet.getData(),
                0,
                packet.getLength()
            );

            // Affichage
            System.out.println("Message reçu : " + message);

            socket.close();

        } catch (Exception e) {

            System.out.println("Erreur : " + e.getMessage());
        }
    }
}