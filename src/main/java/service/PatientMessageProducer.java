package service;

import com.rabbitmq.client.Channel;
import com.rabbitmq.client.Connection;
import com.rabbitmq.client.ConnectionFactory;
import java.nio.charset.StandardCharsets;

public class PatientMessageProducer {

    private static final String QUEUE = "patient.qrcode";

    public static void envoyer(Long patientId, String nom) throws Exception {
        ConnectionFactory factory = new ConnectionFactory();
        factory.setHost("localhost");
        factory.setPort(5672);
        factory.setUsername("guest");
        factory.setPassword("guest");

        try (Connection connection = factory.newConnection();
             Channel channel = connection.createChannel()) {

            channel.queueDeclare(QUEUE, true, false, false, null);

            String message = """
                    {"patientId": %d, "nom": "%s"}
                    """.formatted(patientId, echapperJson(nom));

            channel.basicPublish(
                    "",
                    QUEUE,
                    null,
                    message.getBytes(StandardCharsets.UTF_8)
            );
        }
    }

    private static String echapperJson(String valeur) {
        return valeur == null ? "" : valeur.replace("\\", "\\\\").replace("\"", "\\\"");
    }
}
