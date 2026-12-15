Antecedent medical
- prescrire examen
- manao examen
- ...


un patient a un identifiant unique, associé à un qr code (mandeh any @ url(php et non java -> miantso web service mangataka information), de passéen parametre ny id)

rhf mapiditra symptome, 
modele de prediction oe inona le maladie par rapport au symptome et parametre de la personne

# sprint 1
CRUD Patient, utilisation du framework fait maison

# sprint 2:
Qrcode d'un patient 

Le code se trouve dans QrCodeApp/

# sprint 3: Decoupler
MidleWare:
    Message broker: a installer , c'est un logiciel (RABBIT - MQ)
    Miresake aminio tsy par api 

    Producer(producteur message):
        misafidy queue ou il va envoyer le message
    Cosumer (consommer mess):
        misafidy queue ou il vs recuperer

    A demander a faire:
        quand un patient est creer et enregister dans la bdd , ca envoie une message , idPatient etc
        Quand il y a ce message , ca genere le qrcode de ce patient

# sprint 4: Consultation du docteur
Parametre et ordonnance
Consultation []
Fanafody :nom ,  juste posologie et duree
Ordonnace