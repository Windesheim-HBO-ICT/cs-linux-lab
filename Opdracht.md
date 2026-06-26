# Opdracht: Les 1 - Linux Basics en File Permissions

## Praktijkopdracht

In deze praktijkopdracht werk je met een veilige lokale Linux-labomgeving in Docker. Je oefent met basisvaardigheden die je in cybersecurity voortdurend nodig hebt: navigeren door mappen, bestanden bekijken, zoeken in tekst, verborgen bestanden vinden en rechten analyseren met `chmod` en `chown`.

De opdracht is CTF-achtig opgebouwd. Je zoekt aan het einde een vlag die bewust verstopt is in de labomgeving. Om die vlag te vinden moet je niet alleen commando's uitvoeren, maar ook begrijpen wat Linux-rechten betekenen. Dat is relevant voor cybersecurity, omdat verkeerde bestandsrechten kunnen leiden tot datalekken, privilege escalation of onbetrouwbare logging.

Je werkt stap voor stap. In het begin krijg je veel voorbeelden met `TODO`-stukken die je aanvult. Naarmate de opdracht vordert, moet je steeds zelfstandiger handelen.

# 1. Scope

Je mag alleen werken in de lokale Docker-container met de naam:

```text
cs-linux-lab
```

Je mag alleen bestanden bekijken en aanpassen binnen:

```text
/lab
/home/student
```

Je mag niet:

- systemen of containers van anderen benaderen;
- netwerkpoorten scannen;
- bestanden buiten de labcontainer aanpassen;
- echte wachtwoorden, tokens of persoonsgegevens gebruiken;
- commando's uitvoeren waarvan je het effect niet kunt uitleggen.

Als je twijfelt of een actie binnen scope valt, voer je die niet uit en vraag je de docent.

# 2. Start De Omgeving / Benodigdheden

Je gebruikt Docker Desktop of een Linux/WSL-omgeving met Docker. Controleer eerst of Docker werkt:

```bash
docker version
docker ps
```

| Onderdeel | Uitleg |
|---|---|
| `docker version` | Toont of de Docker-client en Docker-engine beschikbaar zijn. |
| `docker ps` | Toont draaiende containers. |
| Geen foutmelding | Betekent dat Docker waarschijnlijk goed gestart is. |

Haal daarna het labimage op van GitHub Container Registry:

```bash
docker pull ghcr.io/windesheim-hbo-ict/cs-linux-lab:les1
```

| Onderdeel | Uitleg |
|---|---|
| `docker pull` | Downloadt een Docker-image uit een registry. |
| `ghcr.io` | GitHub Container Registry. |
| `windesheim-hbo-ict/cs-linux-lab` | De organisatienaam en packagenaam. |
| `les1` | De tag voor deze specifieke lesomgeving. |

Start daarna de labcontainer:

```bash
docker run --rm -d --name cs-linux-lab ghcr.io/windesheim-hbo-ict/cs-linux-lab:les1
```

| Onderdeel | Uitleg |
|---|---|
| `docker run` | Start een nieuwe container. |
| `--rm` | Verwijdert de container automatisch zodra je hem stopt. |
| `-d` | Start de container op de achtergrond. |
| `--name cs-linux-lab` | Geeft de container een vaste naam. |
| `ghcr.io/windesheim-hbo-ict/cs-linux-lab:les1` | Gebruikt het labimage uit GitHub Container Registry. |

Controleer of de labcontainer draait:

```bash
docker ps --filter name=cs-linux-lab
```

| Onderdeel | Uitleg |
|---|---|
| `docker ps` | Toont draaiende containers. |
| `--filter name=cs-linux-lab` | Toont alleen containers waarvan de naam past bij `cs-linux-lab`. |

De labbestanden, gebruiker `student`, logbestanden en vlagbestanden zitten al in het image. Je hoeft ze dus niet meer handmatig aan te maken.

Ga als gewone gebruiker de container in:

```bash
docker exec -it --user student --workdir /home/student cs-linux-lab bash
```

| Onderdeel | Uitleg |
|---|---|
| `docker exec` | Voert een commando uit in een bestaande container. |
| `-it` | Start een interactieve terminal. |
| `--user student` | Je werkt als gewone gebruiker, niet als `root`. |
| `--workdir /home/student` | Start in de homefolder van `student`. |
| `bash` | Opent een Bash-shell. |

Verwachte situatie: je prompt verandert en je zit nu in de container.

Controlevragen:

1. Waarom werken we in een lokale container in plaats van op een echt systeem?
2. Wat is het verschil tussen `docker run` en `docker exec`?
3. Waarom is het didactisch nuttig dat je als gewone gebruiker `student` werkt?

# 3. Stap 1: Oriënteren In De Linux-Omgeving

Je begint met basisoriëntatie. Vul de `TODO`'s aan.

```bash
whoTODO
pTODO
iTODO
hostname
```

Je gebruikt de volgende commando's:

| Commando | Doel |
|---|---|
| `whoami` | Toont als welke gebruiker je werkt. |
| `pwd` | Toont in welke map je staat. |
| `id` | Toont je user ID, group ID en groepslidmaatschappen. |
| `hostname` | Toont de naam van het systeem of de container. |

Verwachte output:

- `whoami` toont `student`;
- `pwd` toont `/home/student`;
- `id` toont onder andere `uid` en `gid`;
- `hostname` toont een container-ID of containernaam.

Schrijf de output van `whoami` en `pwd` over in je aantekeningen.

Controlevragen:

1. Waarom is `whoami` belangrijk voordat je rechten gaat aanpassen?
2. Wat vertelt `pwd` je dat je niet uit de prompt moet gokken?
3. Wat is het verschil tussen een gebruiker en een groep?

# 4. Stap 2: Navigeren En Mappen Maken

Je gaat naar de labmap en maakt een eigen werkmap.

Vul de `TODO`'s aan:

```bash
cd /TODO
pwd
ls
mkdir TODO
cd TODO
pwd
```

Gebruik:

```bash
cd /lab
pwd
ls
mkdir mijn_onderzoek
cd mijn_onderzoek
pwd
```

| Commando | Uitleg |
|---|---|
| `cd /lab` | Gaat naar de labmap. |
| `pwd` | Controleert waar je nu staat. |
| `ls` | Toont zichtbare bestanden en mappen. |
| `mkdir mijn_onderzoek` | Maakt een nieuwe map aan. |
| `cd mijn_onderzoek` | Gaat naar je nieuwe map. |

Verwachte output:

```text
/lab/mijn_onderzoek
```

Maak nu een kort notitiebestand:

```bash
echo "Onderzoek gestart door $(whoami)" > notities.txt
cat notities.txt
```

| Onderdeel | Uitleg |
|---|---|
| `echo` | Print tekst naar de terminal. |
| `$(whoami)` | Voert `whoami` uit en plaatst de output in de tekst. |
| `>` | Schrijft output naar een bestand en overschrijft bestaande inhoud. |
| `cat` | Toont de inhoud van een tekstbestand. |

Controlevragen:

1. Wat is het verschil tussen `/lab` en `/home/student`?
2. Wat doet `>` als `notities.txt` al bestaat?
3. Waarom controleer je met `pwd` voordat je bestanden aanmaakt?

# 5. Stap 3: Zichtbare En Verborgen Bestanden Vinden

In Linux beginnen verborgen bestanden en mappen meestal met een punt. Je gaat onderzoeken wat `ls` wel en niet toont.

Ga terug naar `/lab`:

```bash
cd /lab
```

Voer eerst uit:

```bash
ls
```

Voer daarna uit en vul de ontbrekende flag aan:

```bash
ls -TODO
```

Gebruik:

```bash
ls -la
```

| Onderdeel | Uitleg |
|---|---|
| `ls` | Toont zichtbare bestanden en mappen. |
| `-l` | Toont details zoals rechten, eigenaar, groep en grootte. |
| `-a` | Toont ook verborgen bestanden en mappen. |
| `ls -la` | Combineert gedetailleerde output met verborgen bestanden. |

Verwachte observatie:

- met `ls` zie je `.hidden` niet;
- met `ls -la` zie je `.hidden` wel.

Bekijk de verborgen map:

```bash
ls -la /lab/.hidden
cat /lab/.hidden/.flag_hidden
```

| Commando | Uitleg |
|---|---|
| `ls -la /lab/.hidden` | Toont de inhoud van de verborgen map. |
| `cat /lab/.hidden/.flag_hidden` | Leest het verborgen vlagbestand. |

Noteer de vlag die je vindt.

Controlevragen:

1. Waarom is `ls` alleen niet genoeg bij forensisch onderzoek?
2. Wat betekent de punt aan het begin van `.hidden`?
3. Is een verborgen bestand hetzelfde als een beveiligd bestand? Waarom wel of niet?

# 6. Stap 4: Tekstbestanden Lezen En Doorzoeken

Je gaat een klein logbestand bekijken. Ga naar de logmap:

```bash
cd /lab/logs
ls -l
```

Lees het bestand:

```bash
cat auth.log
```

| Commando | Uitleg |
|---|---|
| `cd /lab/logs` | Gaat naar de map met logbestanden. |
| `ls -l` | Toont rechten, eigenaar, groep en bestandsnaam. |
| `cat auth.log` | Toont het hele logbestand. |

Zoek nu naar mislukte loginpogingen. Vul de `TODO` aan:

```bash
grep "TODO" auth.log
```

Gebruik:

```bash
grep "Failed password" auth.log
```

| Onderdeel | Uitleg |
|---|---|
| `grep` | Zoekt tekstpatronen in bestanden. |
| `"Failed password"` | Zoekterm voor mislukte SSH-loginpogingen. |
| `auth.log` | Bestand waarin je zoekt. |

Verwachte output:

```text
2026-06-25 09:14:01 sshd[101]: Failed password for root from 10.10.10.5
2026-06-25 09:17:33 sshd[155]: Failed password for admin from 10.10.10.5
```

Zoek nu zelfstandig naar succesvolle logins met `grep`.

Controlevragen:

1. Waarom is `grep` nuttig bij loganalyse?
2. Welke bron-IP zie je bij de mislukte loginpogingen?
3. Waarom moet je bij loganalyse altijd controleren in welk bestand je zoekt?

# 7. Stap 5: Bestandsrechten Begrijpen

Je gaat de rechten van bestanden analyseren.

Voer uit:

```bash
ls -l /lab/logs/auth.log
ls -l /lab/restricted/flag.txt
```

Voorbeeld van output:

```text
-rw-r----- 1 root student 248 Jun 25 09:00 /lab/logs/auth.log
---------- 1 root root     31 Jun 25 09:00 /lab/restricted/flag.txt
```

| Deel | Betekenis |
|---|---|
| Eerste teken | Type, bijvoorbeeld `-` voor bestand of `d` voor map. |
| `rw-` positie 1-3 | Rechten voor eigenaar. |
| `r--` positie 4-6 | Rechten voor groep. |
| `---` positie 7-9 | Rechten voor anderen. |
| `root student` | Eigenaar is `root`, groep is `student`. |
| `----------` | Niemand heeft lees-, schrijf- of uitvoerrechten. |

Probeer het restricted vlagbestand te lezen:

```bash
cat /lab/restricted/flag.txt
```

Verwachte output:

```text
Permission denied
```

Dat is goed. Je bent nu tegen een rechtenprobleem aangelopen dat je moet analyseren.

Controlevragen:

1. Waarom kun je `auth.log` wel lezen als gewone gebruiker?
2. Waarom kun je `flag.txt` nog niet lezen?
3. Wat betekent `----------` in de output van `ls -l`?

# 8. Stap 6: Rechten Aanpassen Met chmod

Als gewone gebruiker mag je niet zomaar rechten aanpassen op een bestand van `root`. Test dat eerst:

```bash
chmod 400 /lab/restricted/flag.txt
```

Verwachte output:

```text
Operation not permitted
```

| Onderdeel | Uitleg |
|---|---|
| `chmod` | Wijzigt bestandsrechten. |
| `400` | Geeft alleen de eigenaar leesrecht. |
| `/lab/restricted/flag.txt` | Het bestand dat je probeert aan te passen. |
| `Operation not permitted` | Je bent niet de eigenaar en hebt onvoldoende rechten. |

Open nu in een tweede terminal een rootcommando vanaf je host. Je blijft dus niet als `student` werken, maar voert als Docker-beheerder één herstelactie uit:

```bash
docker exec cs-linux-lab chmod 400 /lab/restricted/flag.txt
```

| Onderdeel | Uitleg |
|---|---|
| `docker exec cs-linux-lab` | Voert een commando uit in de container. |
| `chmod 400` | Geeft alleen de eigenaar leesrecht. |
| Geen `--user student` | Het commando draait als root in de container. |

Ga terug naar je studentterminal en controleer:

```bash
ls -l /lab/restricted/flag.txt
cat /lab/restricted/flag.txt
```

Waarschijnlijk kun je het bestand nog steeds niet lezen. Dat is logisch: de eigenaar is nog steeds `root`, en alleen de eigenaar heeft leesrecht.

Controlevragen:

1. Waarom lost `chmod 400` het probleem nog niet op voor gebruiker `student`?
2. Wat is het verschil tussen eigenaarrechten en groepsrechten?
3. Waarom is het gevaarlijk om bij twijfel gewoon `chmod 777` te gebruiken?

# 9. Stap 7: Eigenaarschap Aanpassen Met chown

Je gaat nu het eigenaarschap aanpassen. Doe dit vanaf je hostterminal:

```bash
docker exec cs-linux-lab chown student:student /lab/restricted/flag.txt
```

| Onderdeel | Uitleg |
|---|---|
| `chown` | Wijzigt eigenaar en groep van een bestand. |
| `student:student` | Maakt gebruiker `student` eigenaar en groep `student` groepseigenaar. |
| `/lab/restricted/flag.txt` | Het bestand waarvan je eigenaarschap wijzigt. |

Controleer in je studentterminal:

```bash
ls -l /lab/restricted/flag.txt
cat /lab/restricted/flag.txt
```

Verwachte output:

```text
FLAG{rechten_correct_hersteld}
```

Noteer de vlag.

Maak daarna de rechten iets netter:

```bash
chmod 600 /lab/restricted/flag.txt
ls -l /lab/restricted/flag.txt
```

| Onderdeel | Uitleg |
|---|---|
| `chmod 600` | Eigenaar mag lezen en schrijven, niemand anders heeft rechten. |
| `ls -l` | Controleert of de wijziging klopt. |
| `rw-------` | Verwachte rechten na `chmod 600`. |

Controlevragen:

1. Waarom heb je voor `chown` rootrechten nodig?
2. Wat is veiliger voor een gevoelig bestand: `600` of `644`? Waarom?
3. Welke twee voorwaarden moesten kloppen voordat `student` het bestand kon lezen?

# 10. Stap 8: Mini-onderzoek Naar Verdachte Bestanden

Vanaf deze stap krijg je minder code. Je onderzoekt zelf de labmap en legt je aanpak vast.

Doel: vind alle bestanden in `/lab` die het woord `FLAG` bevatten.

Je mag deze bouwstenen gebruiken:

```bash
find /lab -type f
grep -R "FLAG" /lab
ls -la
cat <bestand>
```

| Commando | Uitleg |
|---|---|
| `find /lab -type f` | Zoekt alle gewone bestanden onder `/lab`. |
| `grep -R "FLAG" /lab` | Zoekt recursief naar het woord `FLAG`. |
| `ls -la` | Toont details en verborgen bestanden. |
| `cat <bestand>` | Leest een tekstbestand. |

Let op: sommige bestanden kun je misschien niet lezen zonder juiste rechten. Noteer dan:

- welk bestand je probeerde te lezen;
- welke foutmelding je kreeg;
- welke rechten het bestand had;
- welke wijziging nodig was.

Controlevragen:

1. Waarom is `find` handig als je de mappenstructuur nog niet kent?
2. Waarom kan `grep -R` foutmeldingen geven bij mappen of bestanden zonder rechten?
3. Waarom moet je bij een CTF-vlag ook kunnen uitleggen hoe je die gevonden hebt?

# 11. Eindopdracht

Maak zelfstandig een kort Linux security-baselineonderzoek van de container.

Je eindproduct bestaat uit commando-output en een korte analyse. Gebruik geen voorgekauwde code uit deze sectie, maar combineer wat je eerder hebt geleerd.

Je moet minimaal aantonen:

- welke gebruiker je bent;
- in welke map je onderzoek hebt uitgevoerd;
- welke zichtbare mappen en bestanden onder `/lab` bestaan;
- welke verborgen mappen of bestanden onder `/lab` bestaan;
- welke rechten, eigenaar en groep horen bij minimaal drie relevante bestanden;
- welke logregels wijzen op mislukte loginpogingen;
- welke bestanden een vlag bevatten;
- welke rechtenwijziging nodig was om de restricted vlag te lezen.

Maak in `/home/student` een bestand:

```text
les1_linux_baseline.txt
```

In dat bestand noteer je per onderdeel:

- het commando dat je hebt gebruikt;
- de relevante output;
- je korte interpretatie.

Je mag output kopiëren vanuit de terminal, maar plak geen overbodige volledige schermen. Kies bewijs dat je conclusie ondersteunt.

# 12. Rapportage

Lever naast je baselinebestand een korte rapportage in. Gebruik per bevinding dit format:

```text
Bevinding:
Commando:
Relevante output:
Technische uitleg:
Risico:
Advies:
```

Gebruik minimaal drie bevindingen:

1. Een bevinding over verborgen bestanden.
2. Een bevinding over mislukte loginpogingen in `auth.log`.
3. Een bevinding over verkeerde of ontbrekende bestandsrechten.

Voorbeeld:

```text
Bevinding: Restricted vlagbestand was niet leesbaar voor student.
Commando: ls -l /lab/restricted/flag.txt
Relevante output: ---------- 1 root root ... /lab/restricted/flag.txt
Technische uitleg: Het bestand had geen lees-, schrijf- of uitvoerrechten voor eigenaar, groep of anderen.
Risico: In een echte omgeving kan verkeerde permissie beschikbaarheid verstoren of onderzoek blokkeren. Te ruime permissie kan juist gevoelige data lekken.
Advies: Stel eigenaarschap en minimale rechten bewust in, bijvoorbeeld eigenaar student en rechten 600 voor een persoonlijk gevoelig bestand.
```

# 13. Reflectievragen

Beantwoord na afloop:

1. Waarom is kennis van Linux-bestandsrechten belangrijk voor cybersecurity?
2. Wat is het verschil tussen een verborgen bestand en een bestand zonder leesrechten?
3. Waarom is `chmod 777` meestal een slecht advies?
4. Wanneer gebruik je `chmod` en wanneer gebruik je `chown`?
5. Hoe helpt `grep` bij loganalyse?
6. Waarom moet je bij securityonderzoek altijd je scope vastleggen?
7. Welke stap uit deze opdracht lijkt het meest op werk dat je in een echte organisatie zou uitvoeren?

## Opruimen

Als je klaar bent, verlaat je de container:

```bash
exit
```

Stop daarna de labcontainer vanaf je host:

```bash
docker stop cs-linux-lab
```

| Onderdeel | Uitleg |
|---|---|
| `exit` | Sluit je shellsessie in de container. |
| `docker stop cs-linux-lab` | Stopt de labcontainer. |
| `--rm` uit stap 2 | Zorgt dat de container na stoppen wordt verwijderd. |
