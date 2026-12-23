# Exercice 7 - Chronologie de la maintenance sans coupure

Matricule 411242125 - namespace ex-411242125 - nœud docker-desktop.
Générateur de charge (terminal 2) : une requête toutes les 200 ms sur http://127.0.0.1:30225/api/hostname, sortie dans preuves/charge.log.

| Heure | Action | Commande | Résultat observé |
|---|---|---|---|
| HH:MM:SS | Préparation : PDB, preStop, sondes | `kubectl apply -f k8s/60-expert.yaml` | |
| HH:MM:SS | État AVANT (C20) | `kubectl get pods,pdb` | |
| HH:MM:SS | Démarrage du générateur de charge | boucle curl (terminal 2) | |
| HH:MM:SS | Mise à jour api VERSION=3 | `kubectl set env deploy/api VERSION=3` | |
| HH:MM:SS | Redémarrage du front | `kubectl rollout restart deploy/front` | |
| HH:MM:SS | Maintenance : drain sélectif | `kubectl drain $NOEUD --pod-selector='app in (api,front)' ...` | |
| HH:MM:SS | État PENDANT (C20) | `kubectl get nodes,pods,pdb` | |
| HH:MM:SS | Retour : uncordon | `kubectl uncordon $NOEUD` | |
| HH:MM:SS | État APRÈS (C20) | `kubectl get nodes,pods,pdb` | |
| HH:MM:SS | Arrêt du générateur | Ctrl+C (terminal 2) | |
| HH:MM:SS | Résumé des codes HTTP (C21) | `awk '{print $NF}' preuves/charge.log \| sort \| uniq -c` | |
