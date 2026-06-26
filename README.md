# CS Linux Lab

Containerimage voor les 1 van CS Basics: Linux Basics en File Permissions.

Het image bevat een lokale Linux-labomgeving met:

- gebruiker `student`;
- labmap `/lab`;
- voorbeeldlogbestand `/lab/logs/auth.log`;
- zichtbaar bestand `/lab/evidence/zichtbaar.txt`;
- verborgen vlag `/lab/.hidden/.flag_hidden`;
- restricted vlag `/lab/restricted/flag.txt` met bewust beperkte permissies.

## Gebruik door studenten

```bash
docker pull ghcr.io/windesheim-hbo-ict/cs-linux-lab:les1
docker run --rm -d --name cs-linux-lab ghcr.io/windesheim-hbo-ict/cs-linux-lab:les1
docker exec -it --user student --workdir /home/student cs-linux-lab bash
```

Opruimen:

```bash
exit
docker stop cs-linux-lab
```

## Lokaal bouwen

```bash
docker build -t ghcr.io/windesheim-hbo-ict/cs-linux-lab:les1 .
```

## Publicatie

De GitHub Actions workflow in `.github/workflows/publish-ghcr.yml` publiceert automatisch naar GitHub Container Registry:

```text
ghcr.io/windesheim-hbo-ict/cs-linux-lab:les1
```

De workflow bouwt voor:

- `linux/amd64`
- `linux/arm64`

