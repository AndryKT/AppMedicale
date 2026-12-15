import os
import re
import unicodedata
from pathlib import Path

import qrcode
from dotenv import load_dotenv

load_dotenv()


def nettoyer_nom(nom):
    """Transforme le nom en partie de nom de dossier sûre pour Linux."""
    nom = unicodedata.normalize("NFKD", str(nom or "sans_nom"))
    nom = "".join(c for c in nom if not unicodedata.combining(c))
    nom = re.sub(r"[^a-zA-Z0-9_-]+", "_", nom.strip())
    return nom.strip("_") or "sans_nom"


def generer_qrcode(patient_id, nom):
    dossier_base = os.getenv("QR_FOLDER", "/usr/local/patient")
    base_url = os.getenv("APP_URL", "").rstrip("/")

    if not base_url:
        raise ValueError("APP_URL n'est pas renseignée dans le fichier .env")

    dossier_patient = Path(dossier_base) / f"patient_{patient_id}_{nettoyer_nom(nom)}"
    dossier_patient.mkdir(parents=True, exist_ok=True)

    chemin = dossier_patient / "qrcode.png"

    # Ne pas écraser un QR code déjà créé.
    if chemin.exists():
        return str(chemin), "déjà présent (non écrasé)"

    url = f"{base_url}/patient/{patient_id}"

    qr = qrcode.QRCode(
        version=1,
        error_correction=qrcode.constants.ERROR_CORRECT_H,
        box_size=10,
        border=4,
    )
    qr.add_data(url)
    qr.make(fit=True)

    image = qr.make_image(fill_color="black", back_color="white")
    image.save(chemin)

    return str(chemin), "généré"

def generer_qrcode_patient(patient_id, nom):
    dossier_base = os.getenv("QR_FOLDER", "/usr/local/patient")
    base_url = os.getenv("APP_URL", "").rstrip("/")

    dossier_patient = Path(dossier_base) / (
        f"patient_{patient_id}_{nettoyer_nom(nom)}"
    )
    dossier_patient.mkdir(parents=True, exist_ok=True)

    chemin = dossier_patient / "qrcode.png"

    if chemin.exists():
        return str(chemin), "déjà présent"

    url = f"{base_url}/patient/detail?id={patient_id}"

    qr = qrcode.QRCode(
        version=1,
        error_correction=qrcode.constants.ERROR_CORRECT_H,
        box_size=10,
        border=4,
    )

    qr.add_data(url)
    qr.make(fit=True)

    image = qr.make_image(fill_color="black", back_color="white")
    image.save(chemin)

    return str(chemin), "généré"