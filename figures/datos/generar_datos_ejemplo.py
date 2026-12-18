"""Genera los datos ILUSTRATIVOS del capítulo de experimentación de la plantilla.

NO son resultados reales: sirven para enseñar cómo se organizan los datos
experimentales y cómo se generan tablas y gráficas directamente desde CSV
(pgfplotstable / pgfplots), sin copiar números a mano.

En tu TFG, sustituye este script por el que procesa TUS ficheros de
resultados. Ejecuta:  python3 generar_datos_ejemplo.py
"""
import csv
import numpy as np
from scipy.stats import wilcoxon, friedmanchisquare

rng = np.random.default_rng(2026)          # semilla fija -> reproducible
N_INST = 30

filas = []
for i in range(N_INST):
    n = int(rng.integers(40, 400))
    m = int(n * rng.uniform(1.2, 3.5))
    mejor = int(n * rng.uniform(0.08, 0.25))               # mejor valor conocido
    ref = mejor + int(max(0, rng.normal(0.035, 0.03)) * mejor)   # estado del arte
    c = mejor + int(rng.uniform(0.10, 0.30) * mejor) + 1          # solo constructivo
    bl = mejor + (0 if rng.random() < 0.7 else int(rng.uniform(0.005, 0.03) * mejor) + 1)
    t_ref = round(n * rng.uniform(0.05, 0.12), 1)
    t_bl = round(n * rng.uniform(0.02, 0.06), 1)
    filas.append(dict(instancia=f"inst{i+1:02d}", n=n, m=m, mejor=mejor,
                      ref=ref, grasp_c=c, grasp_bl=bl, t_ref=t_ref, t_bl=t_bl))

with open("resultados-por-instancia.csv", "w", newline="") as f:
    w = csv.DictWriter(f, fieldnames=list(filas[0].keys()))
    w.writeheader(); w.writerows(filas)

# Resumen por algoritmo: valor medio, desviación (%) media, nº de mejores, tiempo
def dev(v, b): return 100.0 * (v - b) / b
res = []
for alg, col, tcol in [("Referencia (estado del arte)", "ref", "t_ref"),
                       ("GRASP-C (solo constructivo)", "grasp_c", None),
                       ("GRASP-BL (propuesto)", "grasp_bl", "t_bl")]:
    vals = np.array([r[col] for r in filas]); best = np.array([r["mejor"] for r in filas])
    t = np.mean([r[tcol] for r in filas]) if tcol else np.mean([r["n"] * 0.004 for r in filas])
    res.append(dict(algoritmo=alg, valor=round(vals.mean(), 2), desv=round(np.mean(dev(vals, best)), 2),
                    mejores=int((vals == best).sum()), tiempo=round(float(t), 2)))
with open("resumen.csv", "w", newline="") as f:
    w = csv.DictWriter(f, fieldnames=list(res[0].keys()))
    w.writeheader(); w.writerows(res)

# Desviaciones por instancia (para el diagrama de cajas)
with open("desviaciones.csv", "w", newline="") as f:
    w = csv.writer(f); w.writerow(["ref", "grasp_c", "grasp_bl"])
    for r in filas:
        w.writerow([round(dev(r[k], r["mejor"]), 3) for k in ("ref", "grasp_c", "grasp_bl")])

ref = [r["ref"] for r in filas]; bl = [r["grasp_bl"] for r in filas]; c = [r["grasp_c"] for r in filas]
print("Wilcoxon GRASP-BL vs ref:", wilcoxon(bl, ref))
print("Friedman (3 algoritmos):", friedmanchisquare(ref, c, bl))
for r in res: print(r)
