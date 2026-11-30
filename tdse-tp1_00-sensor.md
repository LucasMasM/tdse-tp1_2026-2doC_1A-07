El objetivo principal de este modelo es resolver por software el problema del rebote mecánico (debouncing), garantizando que las rápidas fluctuaciones eléctricas que ocurren al presionar o soltar el botón no generen falsas lecturas en el sistema principal.

Estados de la Máquina (state => ST_BTN_NAME):  
El modelo se divide en cuatro estados, dos estables y dos transitorios (ventanas de validación):
>ST_BTN_UP (Estable - Suelto): Es el estado inicial (indicado por el círculo negro). Representa el botón en reposo y confirmado como liberado.

>ST_BTN_DOWN (Estable - Presionado): Representa el botón firmemente presionado y validado tras haber superado el filtro de tiempo sin interrupciones.

>ST_BTN_FALL (Transitorio - Validando presión): Estado intermedio al detectar la primera señal de presión. Actúa como filtro anti-rebote donde se verifica simultáneamente que el botón siga presionado y que transcurran 50 ms.

>ST_BTN_RISE (Transitorio - Validando liberación): Estado intermedio al detectar la primera señal de que el botón se ha soltado. Actúa como ventana de validación donde se verifica simultáneamente que el botón siga suelto y que transcurran 50 ms.

Eventos de Hardware (event => EV_BTN_NAME):
Dado que el módulo de código C ejecuta una actualización periódica por tiempo (Update by Time Code) con un período de 1 mS, en cada ciclo de ejecución se escruta el pin físico del microcontrolador y se evalúan las variables de control:

>EV_BTN_HOLD: Lectura física inmediata (cruda) que indica que el botón está en posición "presionado" (circuito cerrado o nivel lógico activo).

>EV_BTN_FREE: Lectura física inmediata (cruda) que indica que el botón está en posición "no presionado" o libre (circuito abierto o nivel lógico de reposo).

Condición conjunta (EV_BTN_HOLD + after 50ms / [tick >= 50]): El paso del tiempo por sí solo no dispara la transición hacia un estado estable. El sistema requiere que se acumulen 50 ciclos consecutivos (ticks de 1 mS) manteniendo de forma ininterrumpida la misma lectura física del pin antes de dar la transición por válida.

Acciones y Señales del Sistema (signal => EV_SYS_NAME):  
Las acciones se ejecutan automáticamente al ingresar (entry /) a los estados estables confirmados (o al cumplirse la guarda de los 50 ms), generando los eventos depurados que el módulo "System" (encargado de procesar) consumirá:

>raise EV_SYS_OFF: Se dispara al entrar a ST_BTN_UP. Le notifica al sistema que el botón está inequívocamente suelto.

>raise EV_SYS_ON: Se dispara al entrar a ST_BTN_DOWN. Le notifica al sistema que el botón fue presionado de forma estable y sostenida durante al menos 50 ms.

Dinámica del Modelo (Cómo funciona el Anti-rebote):  
Presionando el botón:  
Estando en ST_BTN_UP, el usuario presiona el botón. Se genera EV_BTN_HOLD y el estado pasa a ST_BTN_FALL y se inicializa el contador de tiempo (tick = 0).

>Si hay rebote: Mientras está en ST_BTN_FALL, los contactos vibran o el ruido desaparece antes de los 50 ms, generando una lectura EV_BTN_FREE. El modelo aborta inmediatamente el conteo, reinicia el temporizador y regresa a ST_BTN_UP, impidiendo que el sistema alcance ST_BTN_DOWN y evitando un falso disparo.

>Si es estable: En cada ciclo de 1 mS se confirma que el botón sigue presionado (EV_BTN_HOLD) y el temporizador avanza hasta completar los 50 ms (after 50ms / [tick >= 50]) sin interrupciones. Recién cuando ambas condiciones se cumplen juntas, el modelo avanza a ST_BTN_DOWN y ejecuta raise EV_SYS_ON.

Soltando el botón:  
Estando en ST_BTN_DOWN, el usuario suelta el botón. Se detecta EV_BTN_FREE y se pasa a ST_BTN_RISE y se reinicia el temporizador (tick = 0).

>Si hay rebote: Mientras está en ST_BTN_RISE, los contactos vibran cerrando el circuito brevemente y se lee EV_BTN_HOLD. El modelo cancela el conteo y regresa a ST_BTN_DOWN, manteniendo el estado presionado sin generar falsas desconexiones.

>Si es estable: El botón se mantiene libre (EV_BTN_FREE) de forma continua durante los 50 ms (after 50ms / [tick >= 50]). Al cumplirse simultáneamente la liberación sostenida y el tiempo de validación, el modelo regresa a ST_BTN_UP y ejecuta raise EV_SYS_OFF.

### Sensor Statechart - State Transition Table

| Current State | Event | [Guard] | Next State | Actions |
| :--- | :--- | :--- | :--- | :--- |
| `ST_BTN_UP`   | `EV_BTN_HOLD` | | `ST_BTN_FALL` | `tick = 0` |
| `ST_BTN_FALL` | `EV_BTN_HOLD` | `[timer < 50]` | `ST_BTN_FALL`   | `tick++` |
| `ST_BTN_FALL` | `EV_BTN_HOLD` | `[timer >= 50]` | `ST_BTN_DOWN` | `raise EV_SYS_ON` |
| `ST_BTN_FALL` | `EV_BTN_FREE` | | `ST_BTN_UP` | `tick = 0` |
| `ST_BTN_DOWN` | `EV_BTN_FREE` | | `ST_BTN_RISE` | `tick = 0` |
| `ST_BTN_RISE` | `EV_BTN_FREE` | `[tick < 50]` | `ST_BTN_RISE`   | `tick++` |
| `ST_BTN_RISE` | `EV_BTN_FREE` | `[tick >= 50]` | `ST_BTN_UP`   | `raise EV_SYS_OFF` |
| `ST_BTN_RISE` | `EV_BTN_HOLD` | | `ST_BTN_DOWN` | `tick = 0` |

---
*Nota de implementación: En cada ejecución periódica del ejecutivo cíclico (cada 1 mS), se escruta la entrada física del botón generando los eventos EV_BTN_HOLD o EV_BTN_FREE. El temporizador se inicializa (tick = 0) al ingresar a los estados transitorios (ST_BTN_FALL y ST_BTN_RISE) y únicamente se incrementa (tick++) mediante auto-transiciones mientras persista de forma ininterrumpida el evento físico correspondiente. De este modo, las acciones que notifican al sistema (raise EV_SYS_ON y raise EV_SYS_OFF) se ejecutan en las transiciones hacia los estados estables solo cuando se cumplen simultáneamente la señal física sostenida y la guardia de los 50 mS ([tick >= 50]).*
