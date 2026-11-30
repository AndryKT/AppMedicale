from config.database import get_connection


def get_all_patients():
    """Retourne les patients sous forme de couples (id, nom).

    Adaptez la requête si votre table ou vos colonnes portent d'autres noms.
    """
    conn = get_connection()
    try:
        with conn.cursor() as cursor:
            cursor.execute(
                """
                SELECT id, nom
                FROM patients
                ORDER BY id
                """
            )
            return cursor.fetchall()
    finally:
        conn.close()
