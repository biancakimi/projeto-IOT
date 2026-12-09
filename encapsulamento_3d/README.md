# Projeto e Impressão de Encapsulamento 3D (1 Andar) — `encapsulamento_3d/`

Esta pasta contém o projeto mecânico completo do **Encapsulamento 3D em 1 Andar (Bandeja Plana)** para o Nó Estufa (**Heltec WiFi LoRa 32 V3**), referente ao **Desafio Extra (+1,0 ponto)**, sincronizado milímetro a milímetro com a placa de cobre de **146 × 68 mm** ([`estufa_lora_v3_15x7.kicad_pcb`](../pci_hardware/kicad/estufa_lora_v3_15x7.kicad_pcb)).

![Preview 3D do Encapsulamento](preview_3d_encapsulamento.png)

![Planta Mecânica e Vistas Cotadas](planta_mecanica_1andar.png)

---

## Arquivos Disponíveis

| Arquivo | Descrição | Dimensões (L × C × A) | Volume / Status |
|---|---|---:|---|
| [`base_estufa_1andar.stl`](base_estufa_1andar.stl) | Base pronta para fatiamento (imprime plana em `Z = 0`, **zero suportes**) | `168,0 × 151,0 × 33,5 mm` | `133,3 cm³` (malha fechada / manifold) |
| [`tampa_estufa_1andar.stl`](tampa_estufa_1andar.stl) | Tampa pronta para fatiamento (já invertida em `Z = 0`, **zero suportes**) | `168,0 × 151,0 × 21,4 mm` | `65,4 cm³` (malha fechada / manifold) |
| [`estufa_encapsulamento_1andar.scad`](estufa_encapsulamento_1andar.scad) | Código-fonte paramétrico OpenSCAD (permite ajustar folgas/passo de furos em 1 linha) | Caixa fechada: **`168 × 151 × 36 mm`** | `render_part = "base" \| "tampa" \| "montagem"` |
| [`planta_mecanica_1andar.png`](planta_mecanica_1andar.png) | Planta interna, perfil vertical (Z), parede esquerda (Fan), traseira e direita | — | Conferência mecânica 2D |
| [`preview_3d_encapsulamento.png`](preview_3d_encapsulamento.png) | Render 3D da Base e Montagem Explodida | — | Conferência visual 3D |
| [`ABS/`](ABS/) | Arquivos `.gcode` fatiados no PrusaSlicer 2.9.7 para **GTMax3D Core A2v2 (ABS)** + perfil `.ini` (`0,15 mm`) | `250/230 °C` bico, `100 °C` mesa, brim `7 mm` | Base: `~132 g` (`15h12m`) · Tampa: `~68 g` (`7h01m`) |
| [`ABS_rapido/`](ABS_rapido/) | Versão otimizada em **ABS (`0,28 mm`)** para **GTMax3D Core A2v2** (`≤ 11 mm³/s`, sem suporte) + perfil `.ini` | `250/230 °C` bico, `100 °C` mesa, brim `6 mm`, `15%` rectilinear | Base: `~106 g` (`6h21m`) · Tampa: `~53 g` (`2h53m`) — **Total: `9h14m`** |
| [`PLA/`](PLA/) | Arquivos `.gcode` fatiados no PrusaSlicer 2.9.7 para **GTMax3D Core A2v2 (PLA)** + perfil `.ini` | `230/215 °C` bico, `60 °C` mesa, fluxo `92%`, brim `4 mm` | Base: `~145 g` (`16h13m`) · Tampa: `~75 g` (`7h04m`) |
| [`PETG/`](PETG/) | Arquivos `.gcode` fatiados no PrusaSlicer 2.9.7 para **GTMax3D Core A2v2 (PETG)** + perfil `.ini` | `255/220 °C` bico, `70 °C` mesa, brim `5 mm` | Base: `~161 g` (`15h14m`) · Tampa: `~83 g` (`7h00m`) |

---

## Arquitetura Interna (1 Andar — Bandeja Plana)

- **Dimensões externas montadas:** **`168,0 × 151,0 × 36,0 mm`** (`16,8 × 15,1 × 3,6 cm`) — cabe em mesas padrão `180 × 180 mm` e `220 × 220 mm`.
- **Paredes:** `3,0 mm` (rigidez para suportar o torque do MG996R) | **Fundo:** `2,5 mm` | **Tampa:** `2,5 mm`.
- **Metade Traseira — PCI de Cobre Elevada (`146,0 × 68,0 mm`):**
  - Fixada em **4 torres M3 elevadas de `10,5 mm`** (`Ø 6,5 mm` externo — cabe estritamente dentro do anel sem cobre `Ø 6,6 mm` da PCI — com furo piloto `Ø 2,6 × 8,5 mm`, passo exato **`136,0 × 58,0 mm`**).
  - **Vão útil acima da PCI até a face interna da tampa:** **`18,9 mm`** (`21,4 mm` até a face externa da tampa):
    - Permite que os **LEDs 5 mm (`D1` Verde e `D2` Amarelo/Vermelho)** com pernas curtas (**`≥ 1,4 cm`**, abaixo de 2 cm!) alcancem diretamente os furos `Ø 5,4 mm` da tampa;
    - Aproxima o **Display OLED 0,96"** (`~4 mm` abaixo da janela) e o **LDR (`R1`)** da tampa;
    - Mantém **`10,5 mm` livres sob a placa** para terminais THT e organização de fios.
- **Parede Esquerda — Ventoinha Brushless 5V `30 × 30 × 7 mm` (3007):**
  - Abertura circular **`Ø 28,0 mm`** com **3 barras verticais de proteção** (imprime sem suportes!) e **4 furos M3 (`Ø 3,1 mm`)** no passo padrão **`24,0 × 24,0 mm`**, centrada em `Y = 39,25 mm`, `Z = 18,0 mm`.
  - **11,0 mm de espaço interno livre** entre a parede esquerda e o Módulo Relé 1 — comporta a ventoinha de `7,0 mm` **embutida por dentro** (com `4,0 mm` de folga de ar e fio indo direto para `J8`) **ou** parafusada pelo lado externo.
  - A aba esquerda da tampa começa em `Y = 58 mm` para não colidir com a ventoinha embutida.
- **Corredor Central de Cabos (`13,5 mm`):**
  - Espaço livre com 2 guias organizadoras entre a borda frontal da PCI (`J7`, `J5`, `J2`, `J6`, `J3`) e os módulos da frente.
- **Metade Frontal Esquerda — 2× Módulos Relé `HL-52S v1.0` (2 Canais 5V):**
  - Dimensão por módulo: **`38,5 × 50,5 × 18,5 mm`** (`4,0 mm` entre os dois módulos; `25,0 mm` de canaleta central até o berço do servo).
  - **8 torres M3 (`h = 4,0 mm`, `Ø 6,0 mm`, furo piloto `Ø 2,6 mm`)** no passo nominal **`32,5 × 44,5 mm`** *(conferir no paquímetro o lote físico antes de imprimir; se variar, ajuste `hl_pitch_x` / `hl_pitch_y` no `.scad`)*.
- **Metade Frontal Direita — Servomotor `MG996R` Deitado (abertura lateral da pá):**
  - Cavidade interna do berço: **`42,0 × 55,0 × 21,0 mm`** (corpo `40 × 53 × 19 mm` + **`1,0 mm` de margem por lado**).
  - **Encaixe em U (`Ø 15,0 mm`) na parede direita** centrado no offset real do eixo do MG996R (`Y = 31,5 mm`, `Z = 12,5 mm`), fechado pela língua da tampa + **2 nervuras internas sob a tampa** travando a altura exata de `21,0 mm` contra o torque da pá.
  - Recorte traseiro-esquerdo (`12 × 12 mm`) na parede do berço para saída sem dobra do cabo de 3 vias em direção ao conector `J3`.

---

## Recortes e Aberturas Alinhadas à PCI

- **Tampa Superior:**
  - **Display OLED 0,96" (Heltec V3):** janela vertical **`17,0 × 27,0 mm`**;
  - **LDR (`R1`):** abertura **`Ø 9,0 mm`** (pode-se colar acetato/acrílico translúcido por baixo);
  - **LEDs de Status na PCI (`D1` Verde, `D2` Amarelo/Vermelho):** 2 furos **`Ø 5,4 mm`**;
  - **3 LEDs de Saída dos Relés (`J9` Cultivo, `J10` Irrigação, `J11` Aquecedor):** 3 furos **`Ø 5,4 mm`** na lateral esquerda para fixar os LEDs ligados por rabichos;
  - **Buzzer (`BZ1`):** grade acústica (5 furos `Ø 2,6 mm`);
  - **Ventilação cruzada do DHT11 (`J4`):** 5 frestas superiores (`15,0 × 2,2 mm`) combinadas às 5 frestas laterais na parede direita (`2,4 × 14,0 mm`, `Z: 16..30 mm`).
- **Parede Traseira:**
  - **USB-C (`U1`):** janela `14,0 × 11,0 mm` (`Z: 19,5..30,5 mm`, compatível com Heltec em barra fêmea ou soldado direto);
  - **Entrada compacta 5V + GND (`J1`):** passagem **`6,0 × 5,0 mm`** (`Z: 17,5..22,5 mm`, para fios finos);
  - **Passagem opcional Ventoinha externa (`J8`):** **`6,0 × 5,0 mm`** (`Z: 17,5..22,5 mm`);
  - **Antena LoRa externa (SMA):** furo **`Ø 6,8 mm`** (`Z = 22,0 mm`).

---

## Recomendações de Impressão 3D (FDM) e Montagem

- **Material:** **PLA** ou **PETG** (recomendado PETG se a estufa trabalhar com aquecimento intenso próximo à caixa).
- **Suportes:** **Desligados (não precisa de suporte)** — tanto `base_estufa_1andar.stl` quanto `tampa_estufa_1andar.stl` já estão orientados prontos para fatiamento.
- **Parâmetros sugeridos:** bico `0,4 mm`, altura de camada `0,20 mm`, `3 perímetros`, preenchimento `20%` (Gyroid ou Grid).
- **Fixadores necessários:**
  - `4×` parafusos **M3 × 6 mm ou 8 mm** (fixação da PCI nas torres de `10,5 mm`);
  - `8×` parafusos **M3 × 6 mm** (fixação dos 2× módulos relé HL-52S v1.0);
  - `4×` parafusos **M3 × 12 mm + porcas M3** (fixação da ventoinha `30 × 30 × 7 mm` na parede esquerda);
  - `4×` parafusos **M3 × 10 mm ou 12 mm** (fechamento da tampa nos 4 cantos com rebaixo).
