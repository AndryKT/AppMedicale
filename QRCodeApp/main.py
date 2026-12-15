import json
import os
import pika

from services.qrcode_service import generer_qrcode_patient

QUEUE = "patient.qrcode"


def traiter_message(channel, method, properties, body):
    try:
        message = json.loads(body)

        patient_id = message["patientId"]
        nom = message["nom"]

        chemin, statut = generer_qrcode_patient(patient_id, nom)

        print(
            f"Patient {patient_id} : QR code {statut} - {chemin}"
        )

        # Message traité avec succès
        channel.basic_ack(delivery_tag=method.delivery_tag)

    except Exception as erreur:
        print(f"Erreur de traitement : {erreur}")

        # Le message ne sera pas retraité
        channel.basic_nack(
            delivery_tag=method.delivery_tag,
            requeue=False
        )


def main():
    host = os.getenv("RABBITMQ_HOST", "localhost")

    connection = pika.BlockingConnection(
        pika.ConnectionParameters(host=host)
    )

    channel = connection.channel()

    channel.queue_declare(
        queue=QUEUE,
        durable=True
    )

    channel.basic_qos(prefetch_count=1)

    channel.basic_consume(
        queue=QUEUE,
        on_message_callback=traiter_message
    )

    print(f"Consumer en attente sur la queue '{QUEUE}'...")
    channel.start_consuming()


if __name__ == "__main__":
    main()