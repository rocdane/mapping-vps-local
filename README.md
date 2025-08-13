# Accès Sécurisé à un Serveur Local via VPS

## Objectif

Ce projet permet d'exposer de manière sécurisée un serveur local situé derrière un NAT à Internet, en utilisant un VPS comme reverse proxy et point d'entrée. Toutes les communications sont chiffrées via un tunnel SSH persistant.

## Architecture Réseau

- **VPS Public** : Point d'entrée avec reverse proxy Nginx et gestion des certificats SSL
- **Tunnel SSH Persistant** : Connexion chiffrée entre le serveur local et le VPS
- **Serveur Local** : Héberge les services réels (web, mail, etc.) sans exposition directe à Internet

## Prérequis

- Un VPS avec Ubuntu 24.04 et une IP publique
- Un nom de domaine pointant vers le VPS
- Un serveur local avec Ubuntu 24.04 et accès Internet
- Accès root ou sudo sur les deux machines

## Étapes de Mise en Œuvre

1. Configuration initiale des deux machines (mise à jour, paquets de base)
2. Établissement du tunnel SSH persistant avec reconnexion automatique
3. Configuration du reverse proxy Nginx sur le VPS
4. Obtention et configuration des certificats SSL Let's Encrypt
5. (Optionnel) Configuration du relais mail
6. Mise en place des services systemd pour la persistance

## Bonnes Pratiques de Sécurité

- Utiliser exclusivement l'authentification par clé SSH
- Maintenir les systèmes à jour régulièrement
- Limiter les ports ouverts au strict nécessaire
- Utiliser des certificats SSL valides
- Monitorer les journaux système régulièrement
- Changer les ports SSH par défaut

## Maintenance

- Vérifier régulièrement l'état des services systemd
- Renouveler les certificats SSL avant expiration
- Mettre à jour les systèmes et paquets régulièrement
- Sauvegarder les configurations critiques

## Limitations

- La bande passante est limitée par la connexion Internet du serveur local
- Le tunnel SSH introduit une légère latence
- En cas de panne du VPS, les services deviennent inaccessibles
- La configuration initiale peut être complexe
