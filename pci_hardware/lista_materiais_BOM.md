# Lista de Materiais (BOM — Bill of Materials) da PCI

> Este arquivo documenta todos os componentes eletrônicos utilizados no esquemático ([`kicad/estufa_lora_v3.kicad_sch`](kicad/estufa_lora_v3.kicad_sch)) e no layout de face única da **Placa de Circuito Impresso (PCI)** ([`kicad/estufa_lora_v3.kicad_pcb`](kicad/estufa_lora_v3.kicad_pcb) — **Rev 3.1**).

| Item | Quantidade | Componente / Especificação | Designador no KiCad | Função / Ligação na PCI |
| :---: | :---: | :--- | :---: | :--- |
| 1 | 2 | Módulo Heltec WiFi LoRa 32 V3 (ESP32-S3 + Semtech SX1262 915 MHz + OLED) | `U1` (Estufa), `U2` (Gateway) | `U1` encaixado na PCI da Estufa (`5V` no pino 2; `GND` comum nos pinos 1 e 19) + `U2` no Gateway |
| 2 | 2 | Borne KRE 2 Vias (Passo 5.08 mm) | `J1`, `J8` | `J1`: Entrada da Fonte Externa `5V / GND`; `J8`: Saída da **Ventoinha 5V** (`NA1_VENT` / `GND` comum) |
| 3 | 1 | Capacitor Eletrolítico 100 µF / 16V | `C1` | Filtragem e desacoplamento da linha de `+5V` e `GND` comum |
| 4 | 2 | Módulo Relé 2 Canais 5V (2x Conectores `PinHeader 1x04` 2.54 mm) | `J2`, `J5` | `J2` (Mód. 1): `5V`, `D2=GPIO 48` (Iluminação), `D1=GPIO 47` (Ventoinha), `GND`; `J5` (Mód. 2): `5V`, `D2=GPIO 34` (Aquecedor), `D1=GPIO 33` (Irrigação), `GND` |
| 5 | 2 | Barras de Pinos `1x04` (Passo 2.54 mm) — Potência dos Relés (`COM` / `NA`) | `J6`, `J7` | `J6`: fornece `+5V` aos 4 terminais `COM` dos 2 módulos relé; `J7`: recebe os 4 retornos chaveados `NA` (`NA1`–`NA4`) |
| 6 | 3 | Barras de Pinos `1x02` (Passo 2.54 mm) — Saídas dos 3 LEDs dos Relés | `J9`, `J10`, `J11` | `J9`: **LED Cultivo** (`NA2` + `R5` / `GND`); `J10`: **LED Irrigação** (`NA3` + `R6` / `GND`); `J11`: **LED Aquecedor** (`NA4` + `R7` / `GND`) |
| 7 | 1 | Servomotor da Persiana (Conector `1x03` 2.54 mm) | `J3` | Alimentado em `+5V` / `GND` comum e controlado via PWM no `GPIO 6` (`SERVO_P6`) |
| 8 | 1 | Sensor de Temperatura e Umidade DHT11 — 4 Pinos (Conector `1x04` 2.54 mm) | `J4` | De baixo para cima: `1: 5V`, `2: GPIO 5 (DHT11_P5)`, `3: Vazio (NC)`, `4: GND` comum |
| 9 | 1 | Fotoresistor LDR 5mm | `R1` | Ligado entre `+3V3` e o pino analógico `GPIO 4` (`LDR_P4`) |
| 10 | 1 | Resistor 10 kΩ (1/4 W Axial THT) | `R2` | Divisor de tensão do LDR entre `GPIO 4` (`LDR_P4`) e `GND` comum |
| 11 | 2 | Resistores 1 kΩ (1/4 W Axial THT) | `R3`, `R4` | Limitadores de corrente dos LEDs de status local (`GPIO 41` e `GPIO 40`) |
| 12 | 3 | Resistores 330 Ω (1/4 W Axial THT) | `R5`, `R6`, `R7` | Limitadores de corrente dos 3 LEDs acionados pelas saídas `NA` (5V) dos relés (`J9`, `J10`, `J11`) |
| 13 | 2 | LEDs Difusos 5mm (Verde e Vermelho — Status Local na PCI) | `D1`, `D2` | `D1` (Verde — Status Normal no `GPIO 41`) e `D2` (Vermelho — Alarme Crítico no `GPIO 40`) |
| 14 | 3 | LEDs Difusos 5mm (Branco, Azul e Vermelho — Cargas das Saídas dos Relés) | Conectados em `J9`–`J11` | Simulação/carga dos canais de Iluminação (`J9`), Irrigação (`J10`) e Aquecimento (`J11`), todos com catodo no `GND` comum |
| 15 | 1 | Buzzer Ativo 5V / 3.3V (Passo 7.6 mm) | `BZ1` | Alarme sonoro local conectado entre `GPIO 42` (`BUZZER_P42`) e `GND` comum |
| 16 | 1 | Ventoinha 5V (Cooler / Exaustor) | Conectada em `J8` | Acionada pelo contato `NA` do canal `D1` do Módulo Relé 1 (`GPIO 47`) com negativo no `GND` comum |
