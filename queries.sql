-- 01. Quels véhicules sont disponibles aujourd'hui ?
SELECT vehicule.*
FROM   vehicule
WHERE  NOT EXISTS (SELECT vehicule_id
                   FROM   reservation
                   WHERE  vehicule.id = reservation.vehicule_id
                          AND reservation.date_debut <= CURRENT_DATE
                          AND reservation.date_fin > CURRENT_DATE
                          AND reservation.statut != 'annulee');

-- 02. Réservations d'un client avec modèle et immatriculation
SELECT client.nom,
       client.prenom,
       vehicule.immatriculation,
       vehicule.modele,
       reservation.date_debut,
       reservation.date_fin
FROM   vehicule
       INNER JOIN
       reservation
       ON vehicule.id = reservation.vehicule_id
       INNER JOIN
       client
       ON client.id = reservation.client_id
WHERE  client.id = 3;

-- 03. Chiffre d'affaires par mois
SELECT MONTH(date_paiement) AS mois, SUM(montant) AS total
FROM paiement 
GROUP BY MONTH(date_paiement);

-- 04. clients sans réservation avec LEFT JOIN
SELECT client.id, client.nom, client.prenom
FROM client
        LEFT JOIN reservation
        ON client.id = reservation.client_id 
        WHERE reservation.id IS NULL;  

-- 05. Quels véhicules ont un prix journalier supérieur à la moyenne ?
SELECT marque, modele, prix_jour 
FROM vehicule
        WHERE prix_jour > (SELECT AVG(prix_jour) FROM vehicule);

