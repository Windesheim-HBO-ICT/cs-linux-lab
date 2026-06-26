# Beheer: image publiceren via GHCR

Deze map bevat de bestanden voor het containerimage van les 1:

```text
ghcr.io/windesheim-hbo-ict/cs-linux-lab:les1
```

Studenten bouwen het image niet zelf. Zij gebruiken:

```bash
docker pull ghcr.io/windesheim-hbo-ict/cs-linux-lab:les1
docker run --rm -d --name cs-linux-lab ghcr.io/windesheim-hbo-ict/cs-linux-lab:les1
```

## Aanbevolen repository

Maak in de GitHub-organisatie `Windesheim-HBO-ICT` een repository aan:

```text
cs-linux-lab
```

Plaats in de root van die repository minimaal deze bestanden:

```text
Dockerfile
.dockerignore
.github/workflows/publish-ghcr.yml
README.md
```

De workflow publiceert naar:

```text
ghcr.io/windesheim-hbo-ict/cs-linux-lab:les1
```

Let op: Docker/GHCR image-referenties worden lowercase gebruikt. Daarom staat in de image-URL `windesheim-hbo-ict`, ook al heet de GitHub-organisatie zichtbaar `Windesheim-HBO-ICT`.

## Lokaal testen voor publicatie

Start Docker Desktop en bouw lokaal:

```bash
docker build -t ghcr.io/windesheim-hbo-ict/cs-linux-lab:les1 .
```

Start een testcontainer:

```bash
docker run --rm -d --name cs-linux-lab-test ghcr.io/windesheim-hbo-ict/cs-linux-lab:les1
docker exec -it --user student --workdir /home/student cs-linux-lab-test bash
```

Controleer in de container:

```bash
whoami
ls -la /lab
cat /lab/logs/auth.log
ls -l /lab/restricted/flag.txt
```

Verwacht:

- `whoami` toont `student`;
- `/lab` bevat `README.txt`, `logs`, `evidence`, `restricted` en `.hidden`;
- `/lab/logs/auth.log` is leesbaar voor `student`;
- `/lab/restricted/flag.txt` heeft geen rechten.

Opruimen:

```bash
exit
docker stop cs-linux-lab-test
```

## Publiceren via GitHub Actions

De workflow staat in:

```text
.github/workflows/publish-ghcr.yml
```

De workflow draait bij:

- push naar `main`;
- tags die beginnen met `v`;
- handmatige start via `workflow_dispatch`.

De workflow:

- logt in op `ghcr.io` met `GITHUB_TOKEN`;
- bouwt multi-arch images voor `linux/amd64` en `linux/arm64`;
- publiceert tags `les1`, Git-tags en `sha-...`.

Daarmee werkt hetzelfde image op Intel/AMD-laptops en Apple Silicon.

## Package zichtbaar maken voor studenten

Na de eerste succesvolle workflow-run bestaat het package in GitHub Packages. Controleer daarna in GitHub:

1. Ga naar de organisatie `Windesheim-HBO-ICT`.
2. Open `Packages`.
3. Open package `cs-linux-lab`.
4. Zet de visibility op public, tenzij studenten allemaal geauthenticeerd toegang krijgen.
5. Controleer of `ghcr.io/windesheim-hbo-ict/cs-linux-lab:les1` zonder login gepulld kan worden.

Test zonder expliciete login:

```bash
docker logout ghcr.io
docker pull ghcr.io/windesheim-hbo-ict/cs-linux-lab:les1
```

## Handmatig publiceren als fallback

Als je zonder GitHub Actions wilt publiceren, gebruik dan een GitHub Personal Access Token met package-rechten.

Login:

```bash
echo "<GITHUB_TOKEN>" | docker login ghcr.io -u <GITHUB_GEBRUIKERSNAAM> --password-stdin
```

Multi-arch build en push:

```bash
docker buildx create --name cs-builder --use
docker buildx build \
  --platform linux/amd64,linux/arm64 \
  -t ghcr.io/windesheim-hbo-ict/cs-linux-lab:les1 \
  --push .
```

Controleer het image:

```bash
docker buildx imagetools inspect ghcr.io/windesheim-hbo-ict/cs-linux-lab:les1
```

In de output moeten minimaal deze platforms zichtbaar zijn:

```text
linux/amd64
linux/arm64
```

## Nieuwe versie publiceren

Als de opdracht of het image inhoudelijk verandert, publiceer dan bij voorkeur een nieuwe tag:

```text
ghcr.io/windesheim-hbo-ict/cs-linux-lab:les1-v2
```

Werk daarna `Opdracht.md` bij zodat studenten dezelfde tag gebruiken.

