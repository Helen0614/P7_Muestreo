# Procesado Digital de Señales — Muestreo y Cuantificación

Proyecto práctico de la asignatura **Señales y Sistemas** sobre muestreo y cuantificación de señales de audio, implementado en MATLAB.

## Contenido

| Archivo | Descripción |
|---|---|
| `PF7_1_aliasing.m` | Análisis del efecto aliasing al muestrear por debajo de Nyquist |
| `PF7_2_cuan_uniforme.m` | Cuantificación uniforme con 4, 8, 10 y 12 bits |
| `PF7_3_cuan_no_uniforme.m` | Cuantificación no uniforme mediante la ley μ255 |
| `PF7_4_canalplus.m` | Descodificación de señal de audio codificada al estilo Canal+ |

## Ejercicios

### 1 · Análisis del aliasing
Se muestrea una señal compuesta por dos sinusoides (1000 Hz y 5000 Hz) a 16384 Hz y a 8192 Hz. Al muestrear a 8192 Hz, la componente de 5000 Hz sufre aliasing y aparece desplazada a 3192 Hz en el espectro, confirmando el criterio de Nyquist.

### 2 · Cuantificación uniforme
Se parte de una señal de voz cuantificada a 12 bits (`frase12.mat`) y se generan versiones a 10, 8 y 4 bits. Se analiza el error de cuantificación en el dominio temporal y frecuencial: a menor número de bits, mayor ruido y mayor pérdida de calidad perceptiva.

### 3 · Cuantificación no uniforme — Ley μ255
Se aplica la transformación μ255 antes de cuantificar a 4 bits, lo que mejora la resolución en amplitudes bajas (donde se concentra la información de voz). Tras aplicar la función inversa, la calidad auditiva es notablemente superior a la cuantificación uniforme con el mismo número de bits.

### 4 · Descodificación Canal+
Se replica el esquema de codificación de Canal+: muestreo a ~25.6 kHz e inversión espectral mediante cambio de signo en muestras impares. A partir de una grabación a 44100 Hz se realiza:
1. Cambio de frecuencia de muestreo (interpolación ×7, diezmado ×12)
2. Filtrado FIR paso bajo
3. Inversión del espectro (cambio de signo)
4. Vuelta a 44100 Hz (interpolación ×12, diezmado ×7)

## Requisitos

- MATLAB (probado en R2023b o superior)
- Signal Processing Toolbox
- Archivos de audio: `frase12.mat`, `cplus44.wav`

## Uso

Ejecutar cada script de forma independiente desde MATLAB. Los archivos de audio deben estar en el mismo directorio que los scripts.

```matlab
% Ejemplo
run('PF7_1_aliasing.m')
```

## Resultados destacados

- El aliasing desplaza la componente de 5000 Hz a 3192 Hz al muestrear a 8192 Hz.
- Con 4 bits de cuantificación uniforme la señal de voz resulta prácticamente ininteligible; la ley μ255 mejora significativamente la calidad con el mismo número de bits.
- El esquema Canal+ se descodifica correctamente mediante interpolación, filtrado FIR y cambio de signo de las muestras impares.
