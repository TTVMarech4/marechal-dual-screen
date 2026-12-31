# MDS — Marechal Dual Screen v1.0.2

> **Proprietary Closed-Source Software — All Rights Reserved**
>
> **Aviso Legal (PT-BR):** Este software é **100% código fechado e proprietário**. É estritamente proibida a cópia, replicação, redistribuição, descompilação, engenharia reversa ou extração de código/lógica por humanos ou ferramentas de Inteligência Artificial. Consulte [LICENSE](LICENSE) e [EULA.md](EULA.md).
>
> **Legal Notice (EN-US):** This software is **100% closed-source proprietary software**. Copying, replication, redistribution, decompilation, reverse engineering, or extraction of code/logic by humans or AI tools is strictly prohibited. See [LICENSE](LICENSE) and [EULA.md](EULA.md).

---

## O que é o MDS v1.0.2? / What is MDS v1.0.2?

**MDS (Marechal Dual Screen)** é o launcher Linux definitivo para jogar **Co-op Local em 2 Monitores (Dual-Screen)** ou **Tela Dividida (Split-Screen)** no mesmo PC usando o **MDS-Coop Native Engine v0.7.2** — **100% nativo em C++20 via memória compartilhada lock-free (`SHM`)**, sem depender de servidores externos ou FasterMP.

**MDS (Marechal Dual Screen)** is the native Linux launcher for **2-Monitor Local Co-op (Dual-Screen)** or **Split-Screen** on a single PC powered by the **MDS-Coop Native Engine v0.7.2** — **100% native C++20 over lock-free Shared Memory (`SHM`)**, with zero external servers or FasterMP dependency.

### Principais Recursos da v1.0.2 / Key Features in v1.0.2
- **Motor Nativo MDS-Coop v0.7.2 (100% Independente):** Mundo único sincronizado em tempo real via memória compartilhada (`/dev/shm`), sem FasterMP e sem lag de rede.
- **Tunagem & Roupas em Tempo Real:** Sincronização completa de todos os **198 slots de tunagem de veículos** (pintura, rodas, bodykits, neons, performance) e até **128 peças de roupa/cabelo** (Jason & Lucia completos em tempo real).
- **Dual-Zone Inteligente (Zero Carros Fantasmas):** Quando P1 e P2 se afastam, ambos os mundos geram tráfego local com motoristas NPC reais e **Escudo de Segurança Dinâmico (TTC 3.5s)** para evitar spawns na frente do carro ao se aproximarem.
- **Blip Permanente do Parceiro:** Marcador no minimapa com debounce anti-flicker (não some quando selecionado no GPS).
- **Conectividade com Mods (P1 ↔ P2):** Suporte integrado para mods instalados em ambos os jogadores (incluindo sincronização automática de veículos/assets de Kerosene e ExtendedShops via hardlinks sem gastar espaço extra).
- **Desempenho Máximo Sem Perder Gráfico:**
  - **CPU Core Pinning (`taskset`)** automático separando núcleos físicos para P1 e P2.
  - **Orçamento de Tráfego Co-op** selecionável (`Leve / Equilibrado / Alto`).
  - **Limpeza Inteligente de Cache + RAM Pre-Warm + Perfis de FPS/Frame Gen por tela**.
  - **Áudio isolado por tela** (PipeWire/PulseAudio) e **controles isolados via Bubblewrap (`bwrap`)**.
- **Distribuição Blindada (Código Fechado):** Binário nativo ELF x86_64 com verificação criptográfica **SHA-256 anti-tamper** e cofre autenticado **AES-256-GCM**.
- **Idiomas / Languages:** Português (BR) & English (US) selecionáveis na primeira abertura.

---

## Instalação Rápida (1 Clique) / Quick Install (1-Click)

### Requisitos / Requirements (Linux x86_64)
- Linux 64-bit (Linux Mint, Ubuntu, Arch, CachyOS, Fedora, Pop!_OS, etc.)
- `python3`, `python3-gi` (`gir1.2-gtk-4.0`, `gir1.2-adw-1`), `bubblewrap` (`bwrap`), `xrandr`, `pactl`
- **PengVIn** instalado + mod **VISE** ativo

### Instalar via terminal / Install via terminal

```bash
curl -fsSL https://raw.githubusercontent.com/TTVMarech4/marechal-dual-screen/main/install.sh | bash
```

Ou baixe diretamente o pacote oficial em [**Releases → v1.0.2**](https://github.com/TTVMarech4/marechal-dual-screen/releases/latest), verifique o `SHA256SUMS.txt`, extraia e execute `./install.sh`.

Or download the official binary archive from [**Releases → v1.0.2**](https://github.com/TTVMarech4/marechal-dual-screen/releases/latest), verify `SHA256SUMS.txt`, extract, and run `./install.sh`.

---

## Como Executar / How to Run

Após instalar, abra **MDS — Marechal Dual Screen** no menu de aplicativos do Linux ou execute:

```bash
~/.local/bin/mds
```

---

## Copyright & License

**Copyright (c) 2026 Marechal Dual Screen (TTVMarech4). All Rights Reserved.**

Unauthorized copying, reproduction, modification, reverse engineering, decompilation, redistribution, or AI-assisted extraction is strictly prohibited. See [LICENSE](LICENSE) and [EULA.md](EULA.md).
