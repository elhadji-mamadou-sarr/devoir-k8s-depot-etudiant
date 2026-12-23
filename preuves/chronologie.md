# Exercice 7 - Chronologie (exercice commencé, non terminé)

Matricule 411242125 - namespace ex-411242125 - nœud docker-desktop.

| Heure | Action | Commande | Résultat observé |
|---|---|---|---|
| 21:13:26 | Préparation : 2 PDB (maxUnavailable 0), preStop 5 s, sondes plus tolérantes, maxSurge 1 / maxUnavailable 0 sur api et front | `kubectl apply -f k8s/60-expert.yaml` | api-pdb et front-pdb créés, api et front reconfigurés (déploiement progressif) |
| 21:19:44 | Attente de la fin du déploiement | `kubectl rollout status deploy/api` | très lent : machine saturée (sondes en timeout, Pods Pending ~30 s) |
| 21:22:00 | Mise à jour api VERSION=3 | `kubectl set env deploy/api VERSION=3` | déploiement progressif en cours, anciens Pods conservés jusqu'à ce que les nouveaux soient prêts |
| - | Générateur de charge, redémarrage du front, drain, uncordon | - | non réalisés : exercice arrêté faute de temps et de ressources sur le poste |

Pas de preuves/charge.log : le générateur de charge n'a pas été lancé.
