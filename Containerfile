FROM ghcr.io/ublue-os/bazzite:stable

# Build-Tools und Kernel-Headers installieren
RUN rpm-ostree install --idempotent git make gcc kernel-devel kernel-headers && \
    # RTL8192EU Treiber kompilieren und installieren
    git clone https://github.com/clnhub/rtl8192eu-linux.git /tmp/rtl8192eu && \
    cd /tmp/rtl8192eu && \
    make && \
    make install && \
    # Generischen Treiber blockieren + eigenen laden
    echo "blacklist rtl8xxxu" > /etc/modprobe.d/rtl8xxxu-blacklist.conf && \
    echo "8192eu" > /etc/modules-load.d/8192eu.conf && \
    # Aufräumen
    rm -rf /tmp/rtl8192eu && \
    rpm-ostree cleanup -m && \
    ostree container commit
