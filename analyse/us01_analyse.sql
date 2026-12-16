/*
=================================================
PROJET KARI - US-01
ANALYSE DES DONNEES
=================================================

Fichier source : clients_brut.csv
Entite : CLIENTS

1. ATTRIBUTS ET TYPES SQL PROPOSES
-------------------------------------------------
- ref_carnet : VARCHAR(10)
- nom : VARCHAR(100)
- prenom : VARCHAR(100)
- telephone : VARCHAR(10)
- email : VARCHAR(150)
- ville : VARCHAR(100)
- date_permis : DATE
- source : VARCHAR(50)
- remarque : TEXT

2. CONTRAINTES METIER
-------------------------------------------------
- Le telephone doit etre unique.
- Le nom est obligatoire.
- Le prenom est obligatoire.
- Le telephone est obligatoire.
- L'email est facultatif.
- La date_permis doit respecter le format AAAA-MM-JJ.

3. ANOMALIES DETECTEES
-------------------------------------------------
- C03b est un doublon probable de C03.
- Le telephone de C03b contient des espaces.
- Le nom et le prenom de C03b ont une difference de majuscules/minuscules.

4. DECISIONS DE NETTOYAGE
-------------------------------------------------
- Conserver C03.
- Exclure C03b du jeu de donnees nettoye.
- Normaliser les numeros de telephone.
- Conserver le fichier brut original.

5. REGLES DE GESTION
-------------------------------------------------
- Le telephone identifie un client de maniere unique.
- ref_carnet est une reference du carnet et non une cle primaire.
- Chaque client peut effectuer plusieurs reservations.

=================================================
FIN ANALYSE CLIENTS
=================================================
*/



/*
=================================================
2.  ANALYSE DE L'ENTITE ENTRETIENS
=================================================

Fichier source : entretiens_brut.csv

1. ATTRIBUTS ET TYPES SQL PROPOSES
-------------------------------------------------
- ref : VARCHAR(10)
- immatriculation : VARCHAR(20)
- type : VARCHAR(100)
- date_prevue : DATE
- date_realisee : DATE NULL
- cout_centimes : INT
- detail : TEXT NULL

2. CONTRAINTES
-------------------------------------------------
- immatriculation obligatoire.
- type obligatoire.
- date_prevue obligatoire.
- date_realisee facultative.
- cout_centimes doit etre superieur ou egal a 0.
- immatriculation reference un vehicule existant.

3. ANOMALIES DETECTEES
-------------------------------------------------
- E10 : assurance, categorie a verifier.
- E10 : cout egal a 0, valeur autorisee.
- E02 et E03 : date_realisee differente de date_prevue.
- E06 a E09 : date_realisee absente car entretien non termine.
- ref est une reference du carnet et non une cle primaire.

4. DECISIONS
-------------------------------------------------
- Conserver les entretiens avec date_realisee NULL.
- Autoriser un cout egal a 0.
- Verifier si assurance doit etre conservee comme entretien.
- Conserver le fichier brut original.

5. REGLES DE GESTION
-------------------------------------------------
- Chaque entretien concerne un seul vehicule.
- Un vehicule peut avoir plusieurs entretiens.
- La date de realisation peut rester NULL tant que
  l'entretien n'est pas termine.

=================================================
FIN ANALYSE ENTRETIENS
=================================================
*/



/*
=================================================
3.  ANALYSE DE L'ENTITE VEHICULES
=================================================

Fichier source : vehicules_brut.csv

1. ATTRIBUTS ET TYPES SQL PROPOSES
-------------------------------------------------
- immatriculation : VARCHAR(20)
- marque : VARCHAR(50)
- modele : VARCHAR(100)
- annee : SMALLINT
- carburant : VARCHAR(20)
- couleur : VARCHAR(30) NULL
- prix_jour_centimes : INT
- kilometrage : INT

2. CONTRAINTES
-------------------------------------------------
- immatriculation obligatoire et unique.
- marque obligatoire.
- modele obligatoire.
- annee obligatoire.
- carburant obligatoire.
- prix_jour_centimes entre 20000 et 80000.
- kilometrage superieur ou egal a 0.

3. ANOMALIES DETECTEES
-------------------------------------------------
- Aucune immatriculation en double.
- Aucune valeur manquante detectee.
- Les six immatriculations sont differentes.
- Les prix respectent la fourchette autorisee.
- Les kilometrages sont positifs.

4. DECISIONS
-------------------------------------------------
- Conserver les six vehicules.
- Utiliser immatriculation comme identifiant unique.
- Conserver les prix en centimes.
- Conserver le kilometrage en entier.

5. REGLES DE GESTION
-------------------------------------------------
- Chaque vehicule possede une immatriculation unique.
- Un vehicule peut avoir plusieurs reservations.
- Un vehicule peut avoir plusieurs entretiens.
- La suppression d'un vehicule ne doit pas supprimer
  son historique de reservations.

=================================================
FIN ANALYSE VEHICULES
=================================================



/*
=================================================
4.  ANALYSE DE L'ENTITE RESERVATIONS
=================================================

Fichier source : reservations_brut.csv

1. ATTRIBUTS ET TYPES SQL PROPOSES
-------------------------------------------------
- ref : VARCHAR(10)
- telephone_client : VARCHAR(10)
- immatriculation : VARCHAR(20)
- date_debut : DATE
- date_fin : DATE
- prix_jour_centimes : INT
- caution_centimes : INT
- statut : VARCHAR(20)
- note : TEXT NULL

2. CONTRAINTES
-------------------------------------------------
- Chaque reservation concerne un client existant.
- Chaque reservation concerne un vehicule existant.
- date_debut et date_fin sont obligatoires.
- date_fin doit etre superieure a date_debut.
- prix_jour_centimes entre 20000 et 80000.
- caution_centimes entre 0 et 500000.
- Le statut doit appartenir aux valeurs autorisees.
- Le statut par defaut est en_attente.
- Un client ne peut pas avoir deux reservations
  avec la meme date_debut.
- Un vehicule ne peut pas avoir deux reservations
  qui se chevauchent, sauf reservations annulees.

3. ANOMALIES DETECTEES
-------------------------------------------------
- R023 : doublon probable de R014.
- R024 : chevauchement avec R016 pour le meme vehicule.
- R025 : format de date incorrect pour date_debut.
- R025 : date_fin anterieure a date_debut.

4. DECISIONS DE NETTOYAGE
-------------------------------------------------
- Verifier R023 avant de l'exclure du jeu nettoye.
- Verifier le conflit entre R016 et R024.
- Corriger ou exclure R025 apres verification.
- Conserver les reservations annulees dans l'historique.
- Conserver le prix journalier copie au moment
  de la reservation.
- Conserver le fichier brut original.

5. REGLES DE GESTION
-------------------------------------------------
- Un client peut effectuer plusieurs reservations.
- Un vehicule peut avoir plusieurs reservations
  au cours du temps.
- Une reservation appartient a un seul client.
- Une reservation concerne un seul vehicule.
- Une reservation peut avoir plusieurs paiements.
- Les reservations annulees ne bloquent pas
  la disponibilite du vehicule.

=================================================
FIN ANALYSE RESERVATIONS
=================================================
*/




/*
=================================================
5.  ANALYSE DE L'ENTITE PAIEMENTS
=================================================

Fichier source : paiements_brut.csv

1. ATTRIBUTS ET TYPES SQL PROPOSES
-------------------------------------------------
- ref : VARCHAR(10)
- ref_reservation : VARCHAR(10)
- date_paiement : DATE
- montant : INT
- mode : VARCHAR(20)

2. CONTRAINTES
-------------------------------------------------
- Chaque paiement est lie a une reservation existante.
- date_paiement est obligatoire.
- montant doit etre strictement superieur a 0.
- Le mode doit etre :
  especes, carte ou virement.
- Une reservation peut avoir plusieurs paiements.

3. ANOMALIES DETECTEES
-------------------------------------------------
- P018 : montant contient du texte (400 DH).
- Les autres montants sont numeriques.
- Les references des paiements sont differentes.
- Les references de reservations utilisees
  correspondent a des reservations existantes.

4. DECISIONS DE NETTOYAGE
-------------------------------------------------
- Convertir P018 : 400 DH en 40000 centimes.
- Conserver les paiements P001 a P018.
- Conserver les montants en centimes.
- Conserver le fichier brut original.

5. REGLES DE GESTION
-------------------------------------------------
- Un paiement appartient a une seule reservation.
- Une reservation peut recevoir plusieurs paiements.
- Le chiffre d'affaires mensuel est calcule
  selon la date de paiement.
- La suppression d'une reservation entraine
  la suppression de ses paiements.

=================================================
FIN ANALYSE PAIEMENTS
=================================================
*/

