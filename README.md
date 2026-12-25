# vlc-flutuante

Ao sair do VLC com um vídeo tocando, ele continua em uma miniatura sempre visível no canto.
Vale para trocar de janela, minimizar ou mudar de área de trabalho. Feito para LXQt em X11.

```
./instalar.sh
```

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

Tamanho: acrescente `--largura 640` ao `Exec` de `~/.config/autostart/vlc-flutuante.desktop`.
O mínimo é 485, limite do próprio VLC. Reinstalar desfaz esse ajuste.

Transição: os tempos estão em `SUMIR`, `SURGIR` e `DESLIZE`, no início de `vlc-flutuante`; edite e
reinstale. O esmaecimento precisa de um compositor (picom); sem ele, a miniatura só desliza.

```
pkill -f bin/vlc-flutuante                      # desligar até o próximo login
rm ~/.config/autostart/vlc-flutuante.desktop    # não iniciar mais no login
```

## Limites

- "Mostrar área de trabalho" (Meta+D) esconde também a miniatura.
- Se o vídeo terminar em miniatura, o próximo aberto na mesma janela começa em tela cheia.
- Requer `python3-gi`, `python3-dbus` e `gir1.2-wnck-3.0`.

## Licença

[MIT](LICENSE)
