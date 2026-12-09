// ============================================================================
// Encapsulamento 3D (1 Andar - Bandeja Plana) — Estufa Inteligente LoRa V3
// UNIFESP - Internet das Coisas (IdC)
//
// Compatibilidade exata (1:1 em mm) com:
//   - PCI Face Unica: pci_hardware/kicad/estufa_lora_v3_15x7.kicad_pcb (146 x 68 mm, 4x M3)
//     -> Elevada em torres de 10.5 mm (vao util de 18.9 mm ate a tampa p/ LEDs c/ pernas < 2 cm!)
//   - 2x Modulos Rele 2 Canais 5V: HL-52S v1.0 (50.5 x 38.5 x 18.5 mm)
//   - 1x Ventoinha Brushless 5V (3007): 30 x 30 x 7 mm (montagem parede esquerda, passo 24 x 24 mm)
//   - 1x Servomotor deitado c/ abertura lateral: MG996R (40 x 53 x 19 mm + 1 mm margem/lado)
//
// Como usar no OpenSCAD:
//   Altere `render_part` abaixo para "base", "tampa" ou "montagem" e pressione F6 -> Export STL.
// ============================================================================

render_part = "montagem"; // "base" | "tampa" | "montagem"

$fn = 48;

// --- Parametros gerais da caixa (mm) ---
wall      = 3.0;
floor_t   = 2.5;
lid_t     = 2.5;

int_x     = 162.0; // X interno (146 mm PCI + 8 mm cada lado p/ torres da tampa)
int_y     = 145.0; // Y interno (frente 75 mm reles/servo/cabos + 68 mm PCI + 2 mm folga)
int_z     = 31.0;  // Z interno (comporta fan 30x30x7, MG996R 21 mm, HL-52S e PCI elevada)

ext_x     = int_x + 2 * wall; // 168.0 mm
ext_y     = int_y + 2 * wall; // 151.0 mm
base_h    = floor_t + int_z;  //  33.5 mm
total_h   = base_h + lid_t;   //  36.0 mm

// --- PCI 146 x 68 mm (elevada a 10.5 mm -> topo PCI em Z=14.6 mm, vao de 18.9 mm ate a tampa!) ---
pcb_w     = 146.0;
pcb_h     = 68.0;
pcb_x0    = wall + 8.0;   //  11.0 mm
pcb_y0    = wall + 75.0;  //  78.0 mm (borda traseira da PCI em Y = 146.0, 2 mm da parede tras.)
pcb_so_h  = 10.5;         // altura das torres M3 da PCI (permite LEDs c/ pernas >= 14 mm na tampa)

function pcb_x(x_local) = pcb_x0 + x_local;
function pcb_y(y_local) = pcb_y0 + (pcb_h - y_local);

// --- 2x Modulos Rele HL-52S v1.0 (deslocados +2 mm p/ dir. p/ deixar 11 mm livres ao fan 3007) ---
hl_w       = 38.5;
hl_l       = 50.5;
hl_pitch_x = 32.5; // passo furos M3 na largura (38.5 mm)
hl_pitch_y = 44.5; // passo furos M3 no comprimento (50.5 mm)
hl_so_h    = 4.0;  // altura dos espacadores M3 dos reles

hl1_cx = wall + 11.0 + hl_w / 2;  // 33.25 mm (deixa 11.0 mm internos p/ fan 30x30x7 mm na parede esq.)
hl2_cx = hl1_cx + hl_w + 4.0;     // 75.75 mm (4 mm entre os 2 modulos; 25 mm livres ate berco servo)
hl_cy  = wall + 11.0 + hl_l / 2;  // 39.25 mm

// --- Ventoinha Brushless 5V (3007: 30 x 30 x 7 mm) na parede esquerda (X = 0) ---
fan_size   = 30.0;
fan_thick  = 7.0;
fan_pitch  = 24.0;         // passo padrao dos 4 furos M3 da ventoinha 3007
fan_hole_d = 3.1;          // furos passantes M3 (permite montar por dentro ou por fora)
fan_open_d = 28.0;         // abertura circular de fluxo de ar
fan_cy     = hl_cy;        // 39.25 mm (alinhada ao lado liso do HL-52S Mod 1, sem conectores)
fan_cz     = floor_t + 15.5; // 18.0 mm (Z: 3.0..33.0 mm, 3.5 mm de margem nos furos M3)

// --- Servomotor MG996R deitado (40 x 53 x 19 mm + 1 mm de margem por lado) ---
servo_cav_x   = 42.0; // profundidade (40 + 2 mm)
servo_cav_y   = 55.0; // comprimento c/ abas (53 + 2 mm)
servo_cav_z   = 21.0; // altura deitado (19 + 2 mm)
servo_wall    = 3.0;

servo_x0      = ext_x - wall - servo_cav_x; // 123.0 mm (encostado na parede direita X=165)
servo_y0      = wall + 11.0;                //  14.0 mm (Y: 14.0 .. 69.0 mm)
servo_shaft_y = servo_y0 + 17.5;            //  31.5 mm (offset real MG996R: ~16.5 mm + 1 mm margem)
servo_shaft_z = floor_t + 10.0;             //  12.5 mm (centro vertical dos 19.7 mm deitado)
servo_shaft_d = 15.0;                       // abertura p/ colarinho Ø11.8 mm + eixo + folga

// --- Torres M3 da Tampa nos 4 cantos ---
corner_pts = [
    [wall + 3.5,         wall + 3.5],
    [ext_x - wall - 3.5, wall + 3.5],
    [wall + 3.5,         ext_y - wall - 3.5],
    [ext_x - wall - 3.5, ext_y - wall - 3.5]
];

// --- Helper: torre cilindrica com furo piloto M3 ---
module standoff(x, y, z0, h, od, id, hole_depth) {
    translate([x, y, z0])
        difference() {
            cylinder(d = od, h = h);
            translate([0, 0, h - hole_depth])
                cylinder(d = id, h = hole_depth + 0.5);
        }
}

// ============================================================================
// BASE DO ENCAPSULAMENTO (imprime plana em Z=0, sem suportes)
// ============================================================================
module base_case() {
    difference() {
        union() {
            // 1. Casca externa oca
            difference() {
                cube([ext_x, ext_y, base_h]);
                translate([wall, wall, floor_t])
                    cube([int_x, int_y, int_z + 1.0]);
            }

            // 2. 4x Torres de fechamento da tampa (M3 nos cantos)
            for (p = corner_pts)
                standoff(p[0], p[1], floor_t, int_z, 7.0, 2.6, 14.0);

            // 3. 4x Espacadores M3 da PCI elevados (h = 10.5 mm, passo 136 x 58 mm, OD 6.5 mm)
            for (hp = [[5, 5], [141, 5], [5, 63], [141, 63]])
                standoff(pcb_x(hp[0]), pcb_y(hp[1]), floor_t, pcb_so_h, 6.5, 2.6, 8.5);

            // 4. 8x Espacadores M3 dos 2 Modulos Rele HL-52S v1.0
            for (cx = [hl1_cx, hl2_cx])
                for (dx = [-hl_pitch_x/2, hl_pitch_x/2])
                    for (dy = [-hl_pitch_y/2, hl_pitch_y/2])
                        standoff(cx + dx, hl_cy + dy, floor_t, hl_so_h, 6.0, 2.6, hl_so_h);

            // 5. Berco rigido do Servomotor MG996R deitado (42 x 55 x 21 mm)
            translate([servo_x0 - servo_wall, servo_y0 - servo_wall, floor_t])
                cube([servo_cav_x + servo_wall, servo_wall, servo_cav_z]);
            translate([servo_x0 - servo_wall, servo_y0 + servo_cav_y, floor_t])
                cube([servo_cav_x + servo_wall, servo_wall, servo_cav_z]);
            difference() {
                translate([servo_x0 - servo_wall, servo_y0 - servo_wall, floor_t])
                    cube([servo_wall, servo_cav_y + 2 * servo_wall, servo_cav_z]);
                translate([servo_x0 - servo_wall - 1, servo_y0 + servo_cav_y - 12.0, floor_t - 0.1])
                    cube([servo_wall + 2, 12.0, 12.0]);
            }

            // 6. Guias baixas organizadoras no corredor de cabos (Y = 71 mm)
            translate([32, wall + 68.0, floor_t]) cube([18, 2.5, 6.0]);
            translate([70, wall + 68.0, floor_t]) cube([18, 2.5, 6.0]);
        }

        // --- RECORTES NAS PAREDES ---

        // A. Abertura lateral em U na parede direita p/ eixo do MG996R (encaixe por cima!)
        translate([ext_x - wall - 1, servo_shaft_y, servo_shaft_z])
            rotate([0, 90, 0])
                cylinder(d = servo_shaft_d, h = wall + 2);
        translate([ext_x - wall - 1, servo_shaft_y - servo_shaft_d/2, servo_shaft_z])
            cube([wall + 2, servo_shaft_d, base_h - servo_shaft_z + 1]);

        // B. Parede Esquerda (X = 0): Montagem Ventoinha Brushless 5V (30 x 30 x 7 mm)
        //    Abertura Ø28 mm com 3 barras verticais de protecao (imprime sem suporte!)
        difference() {
            translate([-1, fan_cy, fan_cz])
                rotate([0, 90, 0])
                    cylinder(d = fan_open_d, h = wall + 2);
            for (dy = [-6.8, 0.0, 6.8])
                translate([-1.5, fan_cy + dy - 0.9, fan_cz - fan_open_d/2 - 1])
                    cube([wall + 3, 1.8, fan_open_d + 2]);
        }
        //    4x furos M3 passo 24 x 24 mm da ventoinha 3007
        for (dy = [-fan_pitch/2, fan_pitch/2])
            for (dz = [-fan_pitch/2, fan_pitch/2])
                translate([-1, fan_cy + dy, fan_cz + dz])
                    rotate([0, 90, 0])
                        cylinder(d = fan_hole_d, h = wall + 2);

        // C. Parede Traseira (Y = ext_y): USB-C, 5V compacto (6x5 mm), Fan opcional (6x5 mm), LoRa SMA
        //    USB-C (alinhado com U1 em X = 95.0 mm; Z: 19.5..30.5 mm p/ PCI elevada)
        translate([pcb_x(84.0) - 7.0, ext_y - wall - 1, 19.5])
            cube([14.0, wall + 2, 11.0]);
        //    Entrada compacta p/ fios finos 5V + GND (J1 em X = 62.5 mm: 6.0 x 5.0 mm)
        translate([pcb_x(51.5) - 3.0, ext_y - wall - 1, 17.5])
            cube([6.0, wall + 2, 5.0]);
        //    Passagem compacta opcional p/ fios externos da Ventoinha (J8 em X = 32.6 mm: 6.0 x 5.0 mm)
        translate([pcb_x(21.58) - 3.0, ext_y - wall - 1, 17.5])
            cube([6.0, wall + 2, 5.0]);
        //    Furo SMA Antena LoRa externa (X = 122.0 mm, Z = 22.0 mm)
        translate([122.0, ext_y - wall - 1, 22.0])
            rotate([-90, 0, 0])
                cylinder(d = 6.8, h = wall + 2);

        // D. Parede Direita: Grade de ventilacao do DHT11 (alinhada a PCI elevada: Z: 16..30 mm)
        for (i = [-2 : 2])
            translate([ext_x - wall - 1, pcb_y(52.7) + i * 4.8 - 1.2, 16.0])
                cube([wall + 2, 2.4, 14.0]);
    }
}

// ============================================================================
// TAMPA SUPERIOR (imprime de cabeca p/ baixo em Z=0, zero suportes)
// ============================================================================
module lid_case() {
    lip_clr = 0.35;
    lip_w   = 2.0;
    lip_h   = 2.0;

    difference() {
        union() {
            // 1. Placa plana da tampa
            cube([ext_x, ext_y, lid_t]);

            // 2. Abas internas de alinhamento (desviando das 4 torres, USB-C, MG996R e fan 3007!)
            translate([14.0, wall + lip_clr, -lip_h])
                cube([ext_x - 28.0, lip_w, lip_h]);
            translate([14.0, ext_y - wall - lip_clr - lip_w, -lip_h])
                cube([70.0, lip_w, lip_h]);
            translate([106.0, ext_y - wall - lip_clr - lip_w, -lip_h])
                cube([ext_x - 120.0, lip_w, lip_h]);
            // Aba esquerda comeca em Y=58 mm p/ nao colidir com o fan 30x30x7 mm embutido (Y=24..55)
            translate([wall + lip_clr, 58.0, -lip_h])
                cube([lip_w, ext_y - 72.0, lip_h]);
            translate([ext_x - wall - lip_clr - lip_w, 44.0, -lip_h])
                cube([lip_w, ext_y - 58.0, lip_h]);

            // 3. Nervuras de trava superior do MG996R (mantem cavidade exata de 21.0 mm)
            for (ry = [servo_y0 + 10.0, servo_y0 + servo_cav_y - 13.0])
                translate([servo_x0 + 5.0, ry, -(int_z - servo_cav_z)])
                    cube([servo_cav_x - 10.0, 3.0, int_z - servo_cav_z]);

            // 4. Lingua de fechamento da abertura em U do MG996R na parede direita
            difference() {
                translate([ext_x - wall, servo_shaft_y - (servo_shaft_d - 0.6)/2, -(base_h - servo_shaft_z - 2.0)])
                    cube([wall, servo_shaft_d - 0.6, base_h - servo_shaft_z - 2.0]);
                translate([ext_x - wall - 1, servo_shaft_y, -(base_h - servo_shaft_z)])
                    rotate([0, 90, 0])
                        cylinder(d = servo_shaft_d, h = wall + 2);
            }
        }

        // --- FUROS E JANELAS NA TAMPA ---

        // 1. 4x Furos passantes M3 nos cantos (Ø3.4 mm + rebaixo Ø6.2 x 1.2 mm)
        for (p = corner_pts) {
            translate([p[0], p[1], -1]) cylinder(d = 3.4, h = lid_t + 2);
            translate([p[0], p[1], lid_t - 1.2]) cylinder(d = 6.2, h = 1.5);
        }

        // 2. Janela do Display OLED 0.96" do Heltec V3 (vertical 17 x 27 mm em local 84, 24)
        translate([pcb_x(84.0) - 8.5, pcb_y(24.0) - 13.5, -1])
            cube([17.0, 27.0, lid_t + 2]);

        // 3. Janela do LDR (R1 em local 112.0, 42.5) — furo Ø9.0 mm
        translate([pcb_x(112.0), pcb_y(42.5), -1])
            cylinder(d = 9.0, h = lid_t + 2);

        // 4. 2x Furos Ø5.4 mm p/ LEDs de Status na PCI (D1 Verde, D2 Vermelho/Amarelo)
        translate([pcb_x(128.0), pcb_y(27.5), -1]) cylinder(d = 5.4, h = lid_t + 2);
        translate([pcb_x(128.0), pcb_y(36.0), -1]) cylinder(d = 5.4, h = lid_t + 2);

        // 5. 3x Furos Ø5.4 mm p/ LEDs de Saida dos Reles (J9 Cult, J10 Irrig, J11 Aquec)
        for (ly = [27.0, 39.5, 52.0])
            translate([pcb_x(15.0), pcb_y(ly), -1])
                cylinder(d = 5.4, h = lid_t + 2);

        // 6. Grade acustica do Buzzer (BZ1 em local 108.0, 16.5)
        for (dp = [[0,0], [4,0], [-4,0], [0,4], [0,-4]])
            translate([pcb_x(108.0) + dp[0], pcb_y(16.5) + dp[1], -1])
                cylinder(d = 2.6, h = lid_t + 2);

        // 7. Frestas de ventilacao superiores sobre o DHT11 (J4 em local 132.5, 52.7)
        for (i = [-2 : 2])
            translate([pcb_x(132.5) - 7.5, pcb_y(52.7) + i * 4.4 - 1.1, -1])
                cube([15.0, 2.2, lid_t + 2]);
    }
}

// --- Renderizacao selecionada ---
if (render_part == "base") {
    base_case();
} else if (render_part == "tampa") {
    translate([0, ext_y, lid_t])
        rotate([180, 0, 0])
            lid_case();
} else {
    color("SteelBlue", 0.92) base_case();
    translate([0, 0, base_h + 18])
        color("LightSlateGray", 0.78) lid_case();
}
