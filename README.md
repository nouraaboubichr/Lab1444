# TP 14 — Automatisation et déploiement Spring Boot avec Bash
Java 17+, Maven, Spring Boot 3.2.1, Spring Data JPA, H2, Actuator. Port : 8085.
Linux ou WSL recommandé (Bash, curl, flock, tar, /proc, OpenSSH pour le transfert distant).

## Construction standard
```bash
chmod +x scripts/*.sh
mvn clean package
./scripts/run.sh
./scripts/healthcheck.sh
./scripts/logs.sh
./scripts/stop.sh
./scripts/deploy.sh
```
Lancer http://localhost:8085 pour consulter l'état du service, ou http://localhost:8085/actuator/health.
Le JAR Maven est target/springbash-1.0.0.jar. Le déploiement standard compile et teste avant d'arrêter la version précédente.

## Lancement sans Maven
Un véritable JAR exécutable Spring Boot est fourni dans dist/springbash.jar, compilé avec ECJ et assemblé au format Spring Boot (Java 17).
`./scripts/run.sh` utilise ce JAR si target est absent. `./scripts/deploy.sh --prebuilt` déploie explicitement ce JAR sans prétendre relancer Maven.

## Scripts
- run.sh : nohup, PID dédié, attente du healthcheck et logs/app.log.
- stop.sh : SIGTERM sur le seul processus du projet vérifié via /proc, attente de l'arrêt.
- logs.sh : 30 dernières lignes ; option --follow.
- deploy.sh : build Maven, arrêt, démarrage, logs/deploy.log.
- healthcheck.sh : contrôle Actuator, code de sortie non nul si indisponible.
- archive-logs.sh : archive tar.gz des fichiers .log.
- deploy-remote.sh utilisateur@serveur:/opt/apps/ : transfert SCP facultatif vers un serveur fourni explicitement ; aucun serveur distant n'est configuré.

Les données H2 sont en mémoire et disparaissent à l'arrêt. Le script vérifie le PID et évite kill -9. Le test local utilise le JAR fourni ; Maven n'a pas pu télécharger ses dépendances dans l'environnement de validation à cause d'un certificat TLS. Le transfert distant n'a pas été testé.

## Test local reproductible
Lancer `./tests/smoke.sh` lorsque le port 8085 est libre. Les sorties de la validation locale sont dans tests/results.txt.
<img width="687" height="229" alt="image" src="https://github.com/user-attachments/assets/be4e833b-a808-47b2-99b3-8cae25e3c55f" />
