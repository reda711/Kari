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
SELECT   MONTH(date_paiement) AS mois,
         SUM(montant) AS total
FROM     paiement
GROUP BY MONTH(date_paiement);

-- 04. clients sans réservation avec LEFT JOIN
SELECT client.id,
       client.nom,
       client.prenom
FROM   client
       LEFT OUTER JOIN
       reservation
       ON client.id = reservation.client_id
WHERE  reservation.id IS NULL;

-- 05. Quels véhicules ont un prix journalier supérieur à la moyenne ?
SELECT marque,
       modele,
       prix_jour
FROM   vehicule
WHERE  prix_jour > (SELECT AVG(prix_jour)
                    FROM   vehicule);

-- 06. Combien y a-t-il de réservations pour chaque statut ?
SELECT   statut,
         COUNT(*) AS combien
FROM     reservation
GROUP BY statut;

-- 07. Quels clients ont plus de deux réservations ?
SELECT   reservation.client_id,
         COUNT(*) AS nombre_reservations
FROM     reservation
         INNER JOIN
         client
         ON reservation.client_id = client.id
GROUP BY reservation.client_id
HAVING   COUNT(*) > 2;

-- 08.  total encaissé par véhicule
SELECT vehicule.marque,
       vehicule.modele,
       vehicule.immatriculation,
       sum(montant) AS total
FROM   vehicule
       INNER JOIN
       reservation
       ON vehicule.id = reservation.vehicule_id
       INNER JOIN
       paiement
       ON reservation.id = paiement.reservation_id
       GROUP BY vehicule.id;

-- 09. entretiens prévus dans 30 jours
SELECT vehicule.immatriculation, entretien.type, entretien.date_prevue
FROM vehicule
JOIN entretien
ON vehicule.id = entretien.vehicule_id
WHERE entretien.date_prevue >= CURRENT_DATE
  AND entretien.date_prevue <= DATE_ADD(CURRENT_DATE, INTERVAL 30 DAY)
  AND entretien.date_realisee IS NULL;

-- 10.  Top 3 des véhicules les plus loués avec LIMIT
SELECT vehicule.marque,
       vehicule.modele,
       vehicule.immatriculation,
       sum(montant) AS total
FROM   vehicule
       INNER JOIN
       reservation
       ON vehicule.id = reservation.vehicule_id
       INNER JOIN
       paiement
       ON reservation.id = paiement.reservation_id
       GROUP BY vehicule.id
       ORDER BY total DESC
       LIMIT 3;