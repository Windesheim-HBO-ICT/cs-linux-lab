FROM ubuntu:24.04

LABEL org.opencontainers.image.title="CS Linux Lab"
LABEL org.opencontainers.image.description="Lokale Linux-labomgeving voor les 1: mappen, verborgen bestanden, logs en bestandsrechten."
LABEL org.opencontainers.image.source="https://github.com/Windesheim-HBO-ICT/cs-linux-lab"

RUN useradd -m -s /bin/bash student \
    && mkdir -p /lab/logs /lab/evidence /lab/restricted /lab/.hidden \
    && echo "Welkom in de Linux security labomgeving." > /lab/README.txt \
    && printf "2026-06-25 09:14:01 sshd[101]: Failed password for root from 10.10.10.5\n2026-06-25 09:15:44 sshd[102]: Accepted password for student from 10.10.10.8\n2026-06-25 09:16:12 sudo[140]: student : command not allowed\n2026-06-25 09:17:33 sshd[155]: Failed password for admin from 10.10.10.5\n" > /lab/logs/auth.log \
    && echo "Dit bestand is zichtbaar." > /lab/evidence/zichtbaar.txt \
    && echo "FLAG{verborgen_bestand_gevonden}" > /lab/.hidden/.flag_hidden \
    && echo "FLAG{rechten_correct_hersteld}" > /lab/restricted/flag.txt \
    && chown root:root /lab/restricted/flag.txt \
    && chmod 000 /lab/restricted/flag.txt \
    && chown root:student /lab/logs /lab/logs/auth.log \
    && chmod 750 /lab/logs \
    && chmod 640 /lab/logs/auth.log \
    && chown -R student:student /lab/evidence /lab/.hidden \
    && chmod 750 /lab/.hidden

WORKDIR /home/student

CMD ["sleep", "infinity"]
