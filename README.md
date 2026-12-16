# Écran Double — iPhone 16 Pro Max

Une app, deux zones : **Claude** (claude.ai) et **GitHub** (github.com) dans deux WebViews.
- Portrait : zones haut / bas. Paysage : zones côte à côte.
- Poignée centrale : glisser pour redimensionner, boutons pour agrandir une zone ou revenir à 50/50.
- Chaque zone a : retour, accueil, recharger. Les connexions sont conservées.

## Installer sans compte développeur payant

1. Créer un dépôt GitHub (privé) et y pousser ce dossier.
2. Onglet **Actions → Build IPA → Run workflow**. Télécharger l'artifact `EcranDouble-ipa` (contient `EcranDouble.ipa`, non signé).
3. Installer avec **Sideloadly** (Windows ou Mac) ou **AltStore** : brancher l'iPhone, glisser l'.ipa, se connecter avec un Apple ID gratuit (Sideloadly signe l'app).
4. Sur l'iPhone : Réglages → Confidentialité et sécurité → **Mode développeur** (activer, redémarrer), puis Réglages → Général → VPN et gestion de l'appareil → faire confiance à votre Apple ID.

Limites d'un Apple ID gratuit : l'app expire au bout de **7 jours** (la réinstaller, ou AltStore la renouvelle automatiquement) et 3 apps sideloadées maximum.

Avec un Mac : `brew install xcodegen && xcodegen generate`, ouvrir `EcranDouble.xcodeproj`, choisir votre iPhone et votre Apple ID dans *Signing*, puis Run.

## Limites connues
- Connexion Google : refusée dans les WebViews. Utiliser le lien par e-mail pour Claude, et identifiant/mot de passe ou passkey pour GitHub.
- Ce sont les versions web, pas les apps natives (Apple interdit de les intégrer).
- Changer les sites : modifier les deux URL en haut de `Sources/ContentView.swift`.
