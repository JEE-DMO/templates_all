Objet : [PROD] ap75273 – VIP F5 55.72.14.189 : connexion refusée sur le port 443
Bonjour,
L'UI Airflow de production ap75273 est inaccessible : la VIP F5 55.72.14.189 (8fba8506-bbe1-4e9b-bae5-e9d4d8180b0c.dlb-cld.fr.net.adc.fr.net.intra) refuse les connexions sur le port 443.
Tous les nœuds du cluster iks-ap75273-prod-82d11555 ont été remplacés il y a 5 jours (upgrade IKS 1.36). Testés en direct sur le NodePort 32334, les 9 nœuds actuels répondent correctement (HTTP 302 vers la page de login).
Nous suspectons que le pool F5 référence encore les anciens nœuds. Pouvez-vous vérifier :
• les membres du pool et leur statut, et les mettre à jour si besoin ;
• que les flux du F5 vers les nouveaux nœuds sont bien ouverts ?
Nœuds actuels : 10.26.163.51, 10.26.163.54, 10.26.163.62, 10.26.164.70, 10.26.164.73, 10.26.164.79, 10.26.165.73, 10.26.165.76, 10.26.165.81
NodePorts : 443 → 32334, 80 → 31560
Merci d'avance.
