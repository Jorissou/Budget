# Budget

Application de budget mensuel (PWA) : fonctionne hors connexion, installable sur l'écran d'accueil, synchronisée entre appareils via Supabase.

- `index.html` : toute l'application
- `config.js` : URL et clé publique Supabase
- `supabase.sql` : table et règles de sécurité à exécuter une fois
- Aucune donnée personnelle dans ce dépôt : elles restent sur l'appareil et dans ta base Supabase.

## Appli Camion (`camion/`)

Suivi du matériel du camion, installable à part (`/camion/`), avec le même compte Supabase que Budget.

- `camion/index.html` : l'appli (articles enregistrés dans `budget_docs`, `coll = 'camion'`)
- `camion/supabase-camion.sql` : tables du rappel et réveil de 6h45 (à exécuter une fois)
- `camion/rappel-fonction.ts` : fonction Supabase `camion-rappel` qui envoie la notification
