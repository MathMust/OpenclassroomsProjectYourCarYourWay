# Your Car Your Way - Chat PoC

## Objectif

Ce repository contient une preuve de concept (PoC) permettant de
valider la faisabilité technique d'une fonctionnalité de chat en
temps réel entre un client et le service client de Your Car Your Way.

Le PoC s'inscrit dans l'architecture définie dans l'Architecture
Definition Document (ADD).

## Périmètre

Le PoC couvre uniquement :

- l'établissement d'une connexion WebSocket ;
- l'envoi de messages ;
- la réception de messages en temps réel ;
- la communication bidirectionnelle entre deux utilisateurs.

Le PoC ne couvre pas :

- la gestion complète des utilisateurs ;
- l'authentification ;
- les réservations ;
- les paiements ;
- la gestion des véhicules ;
- la gestion des agences ;
- la persistance des messages ;
- la visioconférence.

## Architecture technique

### Frontend

- Angular 14
- TypeScript
- @stomp/stompjs

### Backend

- Java 17
- Spring Boot
- Spring WebSocket
- STOMP

### Communication

- WebSocket
- STOMP
- JSON

## Architecture

```text
Client Angular
      |
      | WebSocket / STOMP
      v
Spring Boot
      |
      v
STOMP Message Broker
      |
      v
Autres clients connectés