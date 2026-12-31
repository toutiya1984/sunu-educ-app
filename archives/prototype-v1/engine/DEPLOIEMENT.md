# SUNU ÉDUC — préparation du déploiement

Le moteur actuel est un prototype local, non destiné à une exposition publique.

## Validation locale

```sh
python -m pip install -r engine/requirements-documents.txt
python -m unittest discover -s engine -v
python engine/server.py
```

Ouvrir http://127.0.0.1:8765 sur la machine qui exécute le serveur. Les appels IA restent désactivés par défaut. Ne pas ouvrir le port 8765 sur Internet.

## Conditions de publication

- Authentification et autorisation par utilisateur, sessions sécurisées.
- Serveur applicatif adapté à la production, HTTPS et contrôle des origines.
- Quotas, limites de concurrence, isolation des parseurs documentaires et journalisation sans contenu privé.
- Clés IA exclusivement côté serveur, budget plafonné et autorisation préalable.
- Tests navigateur Android/iOS, tests de sécurité et validation pédagogique.

GitHub Pages peut servir les pages statiques mais ne peut pas exécuter ce serveur Python. Aucun hébergement payant ni appel IA ne doit être activé sans accord distinct.

## Livraison progressive

- LE PÉDAGOGIQUES : interface statique, recherche externe et préparation manuelle assistée. Ne pas présenter cette version comme un moteur IA intégré.
- SUNU ÉDUC : moteur Python de recherche et production, à héberger séparément après validation des conditions de publication.

## Critères de réception du pilote

- Vérifier l'ouverture de l'interface sur Android, iOS et ordinateur.
- Vérifier la recherche en arabe et français, l'impression et la sauvegarde locale.
- Pour le moteur complet, vérifier le contrôle d'accès, la recherche documentaire, le consentement et l'export DOCX.
- Confirmer les résultats CI du dernier commit avant publication.
- Aucun document personnel ni clé API dans le dépôt public.

Les URL publiques doivent être vérifiées avant annonce. La disponibilité de GitHub Pages ne démontre pas celle du moteur Python.
