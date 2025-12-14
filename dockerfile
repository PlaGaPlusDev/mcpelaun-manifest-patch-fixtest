FROM debian:testing

# Aceptar instalación sin confirmaciones
RUN echo 'APT::Get::Assume-Yes "true";' > /etc/apt/apt.conf.d/90assumeyes

# Instalar todas las dependencias necesarias para compilar mcpelauncher (rama qt6)
RUN apt-get update && \
    apt-get install -y \
    build-essential \
    clang \
    cmake \
    make \
    git \
    ca-certificates \
    \
    # Qt6 (UI y WebView)
    qt6-base-dev \
    qt6-webengine-dev \
    qt6-declarative-dev \
    qt6-base-dev-tools \
    qt6-tools-dev \
    \
    # Red y crypto
    libcurl4-openssl-dev \
    libssl-dev \
    \
    # Audio
    libpulse-dev \
    libasound2-dev \
    \
    # Gráficos y entrada
    libx11-dev \
    libxi-dev \
    libegl1-mesa-dev \
    libudev-dev \
    libevdev-dev \
    \
    # Imágenes (para iconos, texturas, etc.)
    libpng-dev \
    \
    # Limpieza
    && rm -rf /var/lib/apt/lists/*

WORKDIR /project

CMD ["/bin/bash"]
