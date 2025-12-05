;;==========================================================
;; Elegoo OrangeStorm Giga — Simplified Start G-code
;; Dual extruders are fixed-distance (not IDEX).
;; Bed zone selection is based only on print Y position.
;;
;; Zones:
;;  3 2  (top half)
;;  0 1  (bottom half)
;;
;; Version: 1.0.0
;; Author: Alan Cha
;;==========================================================

;[printer_model]
;initial_filament:{filament_type[initial_extruder]}

M400
M220 S100
M221 S100
G90

;; -----------------------------------------
;; Adaptive Bed-Zone Heating (Orca-compatible)
;; -----------------------------------------

; If the print touches the **top half**
{if first_layer_print_max[1] >= 402.5}
  M140 T3 S{bed_temperature_initial_layer_single}
  M140 T2 S{bed_temperature_initial_layer_single}
{endif}

; If the print touches the **bottom half**
{if first_layer_print_min[1] < 402.5}
  M140 T0 S{bed_temperature_initial_layer_single}
  M140 T1 S{bed_temperature_initial_layer_single}
{endif}

; Always wait for bed temp
{if first_layer_print_max[1] >= 402.5}
  M190 T3 S{bed_temperature_initial_layer_single}
  M190 T2 S{bed_temperature_initial_layer_single}
{endif}

{if first_layer_print_min[1] < 402.5}
  M190 T0 S{bed_temperature_initial_layer_single}
  M190 T1 S{bed_temperature_initial_layer_single}
{endif}

;; -----------------------------------------
;; Nozzle warm & homing
;; -----------------------------------------

M104 S140                ; Warm nozzle to reduce oozing
G28                      ; Home all axes
G1 Z10 F300              ; Lift safely

;; -----------------------------------------
;; Move to priming position
;; -----------------------------------------

G1 X{print_bed_max[0] * 0.5 - 50} Y0.5 F6000

;; -----------------------------------------
;; Heat nozzle to first layer temperature
;; -----------------------------------------

M109 S[nozzle_temperature_initial_layer]

;; -----------------------------------------
;; Prime Line
;; -----------------------------------------

G92 E0
G1 Z0.4 F300
G1 X{print_bed_max[0] * 0.5 + 50} E30 F400   ; Draw purge line across the tab
G1 Z0.6 F120
G1 X{print_bed_max[0] * 0.5 + 47} F3000
G92 E0

;; -----------------------------------------
;; Metadata for previews
;; -----------------------------------------

;LAYER_COUNT:[total_layer_count]
;LAYER:0

;; ===== Begin Printing =====
