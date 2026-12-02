# QRCodeApp

Application Python indépendante qui lit les patients dans PostgreSQL et génère un QR code par patient.

## Prérequis
- Python 3.10+
- PostgreSQL accessible depuis la machine qui exécute le script

## Installation

```bash
cd QRCodeApp
python3 -m venv venv
source venv/bin/activate
pip install -r requirements.txt
```

## Configuration

Copier `.env.example` vers `.env`, puis renseigner les paramètres PostgreSQL et l'URL de l'application médicale.

```bash
cp .env.example .env
```

Exemple :
```env
DB_HOST=localhost
DB_PORT=5432
DB_NAME=appmedicale
DB_USER=postgres
DB_PASSWORD=mot_de_passe

APP_URL=http://192.168.1.10:7777/AppMedicale
QR_FOLDER=/usr/local/patient
```

`APP_URL` est l'adresse de base de l'application Java. Le QR code contiendra par exemple :
`http://192.168.1.10:7777/AppMedicale/patient/1`

**Important :** `localhost` dans un QR code désigne le téléphone qui le scanne. Pour scanner depuis un téléphone, utilisez l'adresse IP ou le nom DNS du serveur accessible depuis ce téléphone.

## Structure attendue de la table

Le code fourni suppose une table PostgreSQL `patient` avec au minimum :
- `id` : identifiant du patient
- `nom` : nom du patient

Si les noms sont différents dans votre base, adaptez la requête dans `dao/patient_dao.py`.

## Lancement

```bash
python main.py
```

Le script crée un dossier par patient :
```text
/usr/local/patient/
  patient_1_Rakoto/
    qrcode.png
  patient_2_Rabe/
    qrcode.png
```

Par défaut, un QR code déjà présent n'est **pas écrasé**. Le script l'ignore. Pour forcer sa régénération, supprimez le fichier `qrcode.png` du patient concerné avant de relancer le programme.

## Permissions Linux

```bash
sudo mkdir -p /usr/local/patient
sudo chown -R "$USER":"$USER" /usr/local/patient
```

## Sécurité et données médicales

Le QR code contient uniquement une URL et l'identifiant du patient, pas ses informations médicales. Protégez la page patient avec une authentification et des contrôles d'autorisation adaptés.
