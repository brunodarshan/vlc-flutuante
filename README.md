# VLC on Corner

Ao sair do VLC com um vídeo tocando, ele continua em uma miniatura sempre visível no canto.
Vale para trocar de janela, minimizar ou mudar de área de trabalho. Feito para LXQt em X11.

![Demonstração: o vídeo vira miniatura ao trocar de janela, é arrastado, cancelado, recuperado e volta à tela cheia](docs/demo.gif)

<sub>Vídeo da demonstração: [OIIA OIIA (Spinning Cat)](https://www.youtube.com/watch?v=IxX_QHay02M), de W&amp;W, com a gata Ethel. Os direitos são dos respectivos autores; o trecho não é coberto pela licença deste projeto.</sub>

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
./install.sh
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

Tamanho: acrescente `--width 640` ao `Exec` de `~/.config/autostart/vlc-on-corner.desktop`.
O mínimo é 485, limite do próprio VLC. Reinstalar desfaz esse ajuste.

Transição: os tempos estão em `FADE_OUT`, `FADE_IN` e `SLIDE`, no início de `vlc-on-corner`; edite e
reinstale. O esmaecimento precisa de um compositor (picom); sem ele, a miniatura só desliza.

```
pkill -f bin/vlc-on-corner                      # desligar até o próximo login
rm ~/.config/autostart/vlc-on-corner.desktop    # não iniciar mais no login
```

## Limites

- "Mostrar área de trabalho" (Meta+D) esconde também a miniatura.
- Se o vídeo terminar em miniatura, o próximo aberto na mesma janela começa em tela cheia.

## Expansão e contribuições

Hoje o projeto é testado só em LXQt com Openbox, em X11. Contribuições são bem-vindas, em
especial nestes pontos:

- **Outros ambientes X11 (XFCE, MATE, Cinnamon):** a miniatura usa recursos padrão de janelas e
  deve funcionar, mas falta testar. O que está preso ao LXQt é a instalação:
  - `register-shortcut` usa o serviço de atalhos do LXQt. Fora dele, o atalho precisa ser criado
    nas configurações do sistema, com o comando `vlc-on-corner toggle`.
  - `install.sh` para com erro quando esse serviço não existe; deveria avisar e continuar.
  - O início automático é gerado com `OnlyShowIn=LXQt`.
- **Wayland:** um programa comum não pode ver a janela ativa nem mover a janela de outro. Exige uma
  implementação por ambiente, como uma extensão do GNOME Shell ou um script do KWin.
- **Falha intermitente:** com o VLC maximizado, a miniatura já deixou de aparecer uma vez nos
  testes. A causa é desconhecida; formas de reproduzir ajudam muito.
- **Limites conhecidos:** os itens da seção acima.

Para contribuir, abra uma issue ou um pull request. Ao relatar um problema, informe a distribuição,
o ambiente gráfico, o gerenciador de janelas, a versão do VLC e se ele estava em tela cheia,
maximizado ou em janela.

## Licença

[MIT](LICENSE)
