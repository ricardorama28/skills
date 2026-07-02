# claude-kit

Mis dotfiles de Claude Code: agentes y skills que quiero disponibles **a nivel global** en todos mis proyectos (QuiroLog, TrainTrack y futuros).

## Contenido

```
agents/
  verificador-deploy.md      # verifica con git que un cambio llegó a main/producción
  revisor-plan.md            # audita un plan de implementación antes de ejecutarlo
skills/
  berserk-arquitect/
    SKILL.md                 # fase de arquitectura: pare biblia.md + CLAUDE.md sin solapamiento
    assets/
      biblia.template.md
      CLAUDE.template.md
      modulo.template.md
```

## Instalación en una máquina nueva

```bash
git clone https://github.com/ricardorama28/skills.git ~/skills
~/skills/install.sh
```

Listo: `install.sh` symlinkea `~/.claude/agents` y `~/.claude/skills` al repo,
así que los 2 agentes y la skill quedan globales para todos tus proyectos.
Como son symlinks, cualquier `git pull` posterior se refleja al instante sin recopiar.

> **Importante — qué es `~/.claude/`:**
> `~/.claude/` es el home **real** de tu usuario en la **app de escritorio** de Claude Code
> (en Linux/Mac suele ser `/home/<vos>/.claude` o `/Users/<vos>/.claude`).
> **No** es lo mismo que el `~/.claude/` de una sesión de Claude Code **en la web**: esa corre
> en un contenedor efímero (`/root/.claude/`) que se descarta al terminar, así que lo que
> instales ahí **no persiste**. Para que el kit quede disponible siempre, instalalo en tu
> máquina local con los comandos de arriba.

## Actualizar el kit más adelante

```bash
~/skills/install.sh
```

El script hace `git pull --ff-only` y re-enlaza los symlinks (idempotente).

## Origen de la skill

`berserk-arquitect` proviene del marketplace
[`lucascastro29/berserk-arquitect-marketplace`](https://github.com/lucascastro29/berserk-arquitect-marketplace)
(`plugins/berserk-arquitect/skills/berserk-arquitect/`). Acá se versiona una copia para
tener un único punto de instalación de todo mi kit.
