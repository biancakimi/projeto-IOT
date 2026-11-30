# Projeto de Placa de Circuito Impresso (PCI) — `pci_hardware/`

Esta pasta armazena os artefatos completos referentes à etapa de **Projeto e Confecção da Placa de Circuito Impresso (PCI)** do Nó Estufa (**Heltec WiFi LoRa 32 V3**), elaborados no **KiCad 10.0** seguindo rigorosamente o padrão das videoaulas da disciplina (**Prof. Dr. Gabriel de Freitas Fernandes**):

* [`kicad/estufa_lora_v3.kicad_pro`](kicad/estufa_lora_v3.kicad_pro): Arquivo principal do projeto KiCad.
* [`kicad/estufa_lora_v3.kicad_sch`](kicad/estufa_lora_v3.kicad_sch): Diagrama esquemático elétrico completo (**Rev 3.1**, aprovado no ERC com **0 erros e 0 avisos**):
  * Símbolos customizados na biblioteca local [`kicad/heltec_iot.kicad_sym`](kicad/heltec_iot.kicad_sym): **`U1` (`Heltec_WiFi_LoRa_32_V3`)** com a pinagem física oficial completa (2x18 pinos) e **`Modulo_Rele_2_Canais_5V`** instanciado em **2 módulos independentes**:
    * **`J2` (`Rele_Mod1_2CH`)** — Módulo Relé 1 (2 Canais, `PinHeader 1x04`): `1: 5V`, `2: D2/IN2 (GPIO 48 — LED Cultivo)`, `3: D1/IN1 (GPIO 47 — Ventoinha 5V)`, `4: GND`.
    * **`J5` (`Rele_Mod2_2CH`)** — Módulo Relé 2 (2 Canais, `PinHeader 1x04`): `1: 5V`, `2: D2/IN2 (GPIO 34 — LED Aquecedor)`, `3: D1/IN1 (GPIO 33 — LED Irrigação)`, `4: GND`.
  * **GND Comum Global (`power:GND` + `power:PWR_FLAG`):** todos os 16 terminais de terra — fonte externa `J1`, capacitor `C1`, ambos os pinos `GND` do Heltec V3 (`U1` pinos 1 e 19), os 2 módulos relé (`J2`, `J5`), servomotor (`J3`), DHT11 (`J4`), divisor do LDR (`R2`), LEDs de status (`D1`, `D2`), buzzer (`BZ1`), borne da ventoinha (`J8`) e os 3 conectores de LED de saída dos relés (`J9`, `J10`, `J11`) — são interligados em **terra comum**.
  * **Fonte externa de `5V` (`J1` + capacitor `C1` de `100uF`):** alimenta diretamente o pino `5V` do Heltec V3 (`U1`), os **2 Módulos Relé de 2 Canais (`J2`, `J5`)**, o **Servomotor (`J3`)**, o **DHT11 de 4 pinos (`J4`)** e o barramento de alimentação dos contatos `COM` dos relés (`J6`).
  * **Bloco de Saídas dos Relés (Ventoinha 5V + 3 LEDs de Carga em GND Comum):**
    * **`J6` (`5V_COM_Reles`, `PinHeader 1x04`):** fornece `+5V` em 4 pinos dedicados para ligar aos terminais **`COM`** dos 2 módulos relé.
    * **`J7` (`Retorno_NA_Reles`, `PinHeader 1x04`):** recebe os 4 retornos chaveados vindos dos terminais **`NA` (Normalmente Aberto)** dos 2 módulos relé (`NA1_VENT`, `NA2_ILUM`, `NA3_IRRIG`, `NA4_AQUEC`).
    * **`J8` (`Ventoinha_5V`, Borne KRE 2 vias):** conecta a **Ventoinha 5V** (`+` em `NA1_VENT`, `-` em `GND` comum).
    * **`R5` + `J9` (`LED_Cultivo`), `R6` + `J10` (`LED_Irrigacao`) e `R7` + `J11` (`LED_Aquecedor`):** conectores `1x02` (passo `2.54 mm`, compatíveis tanto com jumpers para LEDs no encapsulamento quanto com soldagem direta de LEDs 5 mm) com resistores limitadores de `330 Ω` (`R5`–`R7`) e catodo no **`GND` comum**.
  * **Sensores e Sinalização Local:** resistores de `1k` (`R3`, `R4`) nos LEDs de status (`D1` Verde no `GPIO 41` e `D2` Vermelho no `GPIO 40`), buzzer ativo (`BZ1` no `GPIO 42`), divisor do **LDR com resistor de `10k` (`R1`, `R2` no `GPIO 4`)** e **DHT11 de 4 pinos (`J4` `1x04`, de baixo para cima: `1: 5V`, `2: GPIO 5`, `3: Vazio/NC`, `4: GND`)**.
* [`kicad/estufa_lora_v3.kicad_pcb`](kicad/estufa_lora_v3.kicad_pcb): Layout da Placa de Circuito Impresso (**102 × 118 mm**, **Face Única `F.Cu` com 0 vias** + **Anel/Barramento explícito de `GND` comum de `1.0 mm`** + **Plano Terra `GND` sólido** sem alívio térmico e com espaçamento de `0.8 mm` / trilhas de `1.0 mm` para potência e `0.5–0.6 mm` para sinal, otimizado para a fresadora CNC do laboratório da UNIFESP, aprovado no DRC com **0 violações, 0 pads desconectados e 0 erros de paridade com o esquemático**).
* [`kicad/esquematico_estufa_lora.pdf`](kicad/esquematico_estufa_lora.pdf) e [`kicad/estufa_lora_v3.svg`](kicad/estufa_lora_v3.svg): Esquemático elétrico pronto para impressão/apresentação.
* [`kicad/layout_pci_estufa_lora.pdf`](kicad/layout_pci_estufa_lora.pdf) e [`kicad/layout_pci_estufa_lora.svg`](kicad/layout_pci_estufa_lora.svg): Layout das trilhas, serigrafia e Plano Terra da PCI.
* `kicad/gerbers/`: Arquivos industriais Gerber (`.gtl`, `.gbl`, `.gto`, `.gts`, `.gm1`, etc.) e furação Excellon (`.drl`) prontos para fabricação da PCI.
* [`lista_materiais_BOM.md`](lista_materiais_BOM.md): Lista de componentes (Bill of Materials) atualizada.
