# VLC on Corner

Ao sair do VLC com um vídeo tocando, ele continua em uma miniatura sempre visível no canto.
Vale para trocar de janela, minimizar ou mudar de área de trabalho. Feito para LXQt em X11.

## Requisitos

- Sessão X11 (não funciona em Wayland)
- VLC 3, com a interface padrão (Qt) e o controle por D-Bus ativo, como já vem no Ubuntu
- Python 3 com PyGObject, dbus-python, GTK 3 e Wnck 3
- LXQt, para o atalho de teclado e o início automático
- Opcional: um compositor, como o picom, para o esmaecimento

No Ubuntu, Lubuntu ou Debian:

```
sudo apt install vlc python3-gi python3-dbus gir1.2-gtk-3.0 gir1.2-wnck-3.0 picom
```

Testado no Lubuntu 26.04 com LXQt, Openbox 3.6, VLC 3.0.23 e Python 3.14.

## Instalação

```
./instalar.sh
```

## Uso

| Ação | Como |
|---|---|
| Cancelar (pausa e minimiza o VLC) | botão ✕ ou `Ctrl+Alt+V` |
| Criar ou recuperar a miniatura | `Ctrl+Alt+V` de novo |
| Voltar ao tamanho original | botão ⤢, duplo clique ou VLC na barra de tarefas |
| Pausar ou continuar | botão ⏸ |
| Mover | arrastar |

Os botões aparecem ao passar o mouse. O atalho pode ser trocado em Teclas de atalho, no LXQt.
Vídeo pausado e música não viram miniatura.

## Ajustes

Tamanho: acrescente `--largura 640` ao `Exec` de `~/.config/autostart/vlc-on-corner.desktop`.
O mínimo é 485, limite do próprio VLC. Reinstalar desfaz esse ajuste.

Transição: os tempos estão em `SUMIR`, `SURGIR` e `DESLIZE`, no início de `vlc-on-corner`; edite e
reinstale. O esmaecimento precisa de um compositor (picom); sem ele, a miniatura só desliza.

```
pkill -f bin/vlc-on-corner                      # desligar até o próximo login
rm ~/.config/autostart/vlc-on-corner.desktop    # não iniciar mais no login
```

## Limites

- "Mostrar área de trabalho" (Meta+D) esconde também a miniatura.
- Se o vídeo terminar em miniatura, o próximo aberto na mesma janela começa em tela cheia.

## Licença

[MIT](LICENSE)
