from dao.patient_dao import get_all_patients
from services.qrcode_service import generer_qrcode


def main():
    patients = get_all_patients()
    print(f"Nombre de patients trouvés : {len(patients)}")

    generes = 0
    ignores = 0
    erreurs = 0

    for patient_id, nom in patients:
        try:
            chemin, statut = generer_qrcode(patient_id, nom)
            print(f"Patient {patient_id} ({nom}) : {statut} - {chemin}")
            if statut == "généré":
                generes += 1
            else:
                ignores += 1
        except Exception as erreur:
            print(f"Erreur pour le patient {patient_id} ({nom}) : {erreur}")
            erreurs += 1

    print("\n--- Bilan ---")
    print(f"QR codes générés : {generes}")
    print(f"QR codes déjà présents : {ignores}")
    print(f"Erreurs : {erreurs}")


if __name__ == "__main__":
    main()
