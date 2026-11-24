# *We did not see it coming*: réplica, robustez y un modelo formal

**Nombramientos, reputación y polarización en el Tribunal Constitucional de Chile**

Borrador de trabajo, noviembre de 2026.

## Resumen ejecutivo

El paper de Fábrega, Sajuria y Drobny sostiene que la reforma constitucional de 2005 **polarizó al Tribunal Constitucional** porque dio más cupos a los poderes políticos. Este documento revisa sus resultados de tres maneras: con sus datos y su método (el programa idealstan); con una base nueva armada desde fuentes oficiales del TC (1990–2026); y con otros dos programas para estimar la ideología de los ministros, basados en el modelo de Martin y Quinn, el estándar para cortes.

**Qué pasa con cada hallazgo del paper**

| Hallazgo del paper | ¿Se reproduce con sus datos y su método? | ¿Resiste otros métodos y la base nueva? | Veredicto |
|---|---|---|---|
| 1. La dispersión ideológica sube después de 2005 (su Figura 3) | **Sí** (la dispersión después de 2005 es 2,2 veces la de antes) | **No.** Con Martin y Quinn no sube en ninguna base, salvo si se supone que los ministros casi no cambian de posición. Con idealstan sube con todos sus supuestos y en todas las ventanas de años, pero el tamaño depende de ellos (×1,3 a ×4,0), y no sube si se usan solo las causas que existen antes y después de la reforma | **Depende del método** |
| 2. La subida se concentra en los nombrados por políticos (su Tabla 2) | **Sí** (+2,60\*\*\*; el paper, +0,478\*\*\*) | **No.** Con Martin y Quinn cambia de signo, en las dos bases | **Depende del método**; es lo que produciría un simple cambio de escala |
| 3. Los nombrados por el Ejecutivo quedan más lejos del mediano (su Tabla 3) | **Sí** (+1,82\*\*; el paper, +0,369\*\*) | **En parte.** El signo se repite en 3 de 4 combinaciones de base y método, pero solo es significativo en la base del paper | **Se sostiene en parte** |
| 4. ... y eso ocurre "solo después de la reforma" | Su Tabla 3 no lo prueba: no incluye esa interacción | Al estimarla, no es significativa con ningún método ni base | **No demostrado** |
| Mecanismo: la reputación ante el sector que nombró | El paper no lo prueba | El efecto del fin del mandato no aparece | **Sin apoyo** |

**Lo nuevo: el Tribunal sí cambió en 2005, pero de otra forma.** Sin estimar ideología se puede medir con quién discrepa cada ministro. Antes de 2006, el lado político de quien nombró a dos ministros (derecha o izquierda) no predice si discrepan: un par de lados distintos discrepa tanto como uno del mismo lado. Desde 2006 sí lo predice. En los fallos con disidencia, los pares del mismo lado discrepan en el 30 a 35 % de sus votos, y los de lados distintos en el 54 a 61 % (Figura 15). El cambio es significativo en las dos bases y aparece también en las causas que existen antes y después de la reforma (sección 7.8).

**Conclusiones para el paper**

1. **La réplica funciona: no hay error en el paper ni en nuestro código** (sección 7.4).
2. **La evidencia que usa el paper es frágil.** El salto de la dispersión y la Tabla 2 dependen de cómo cada estimador conecta la escala de antes y después de 2005, y los datos anteriores a 2006 (de 2 a 10 fallos con disidencia por año) no alcanzan para fijarla. Los dos métodos coinciden en una cosa: cuanto menos se deja cambiar a los ministros, más grande el salto. Y no es cuestión de cuántos años se usan: la diferencia entre métodos se repite en todas las ventanas alrededor de 2005, desde 2003–2007 hasta la base completa, incluida 2000–2009, la que mejor se justifica en teoría (secciones 7.5 a 7.7).
3. **La conclusión de fondo del paper sí tiene apoyo, con otra medida.** Desde la reforma, los ministros votan en bloques según el lado político de quien los nombró, y antes no. Esa medida no depende de ningún estimador. Conviene usarla como evidencia principal y presentar la dispersión de idealstan como complementaria, con sus supuestos a la vista.
4. **Hay que matizar quién polariza.** El alineamiento es por lado político (derecha o izquierda), no por tipo de nominador: medido por pares, no hay un patrón que se repita en las dos bases que muestre que los nombrados por políticos cambiaron más que los de la Corte Suprema. El mecanismo reputacional (que el efecto crezca al final del mandato) no aparece.
5. **Qué cambiaría en el paper** (detalle en la sección 8):
   1. usar como evidencia principal el desacuerdo entre pares de ministros según el lado político de quien los nombró;
   2. hablar de **alineamiento** (votar en bloques) más que de dispersión;
   3. si se mantiene la dispersión, mostrarla con más de un estimador y varias ventanas de años, y explicar que muy pocos ministros cruzan la reforma;
   4. controlar por el cambio en el tipo de causas (desde 2006 casi todo son inaplicabilidades);
   5. corregir la inferencia: errores estándar que consideren que las posiciones son estimadas, la interacción Ejecutivo × reforma y sacar "quién lo nombró" del modelo de ideología;
   6. probar el mecanismo reputacional o presentarlo como hipótesis;
   7. usar la base actualizada hasta 2026 y publicar el código.

**Para el ramo (modelo formal).** Las secciones 1 a 5 proponen un modelo de nominación y voto para el paper, con los modelos del curso. De sus predicciones (sección 6), ninguna encuentra apoyo robusto en la ideología estimada; lo que sí aparece, sin modelo de ideología, es que desde 2005 el Tribunal vota en bloques políticos. Tampoco se confirma la explicación alternativa de Pardow y Verdugo (2015): los académicos no resultan más activistas.

**Cómo está organizado.** Al final de la sección 1 hay un glosario con los términos técnicos que se usan en todo el documento. Las secciones 1 a 5 presentan el paper y el modelo formal. Cada parte del modelo va en tres pasos: **la idea**, en palabras; **formalmente**, con las ecuaciones; y **qué significa** para el paper y los datos. La sección 6 resume las predicciones y escribe las regresiones con que se prueban, y la sección 7, las pruebas con datos reales: la réplica (7.4), la comparación de métodos (7.5 y 7.6), las pruebas de sensibilidad (7.7), la medida sin modelo (7.8) y las predicciones del modelo (7.9 a 7.12). La sección 8 trae el balance y las propuestas de cambio para el paper; la 9, los límites; y la 10, cómo reproducir todo.

---

## 1. Punto de partida

### Qué dice el paper

El paper sostiene que la reforma constitucional de 2005 polarizó al Tribunal Constitucional (TC). Su explicación es **reputacional** (Garoupa y Ginsburg):

- Los ministros nombrados por actores políticos cuidan su reputación ante su sector político.
- Los nombrados por la Corte Suprema la cuidan ante el poder judicial.
- La reforma dio más cupos a los actores políticos, así que "importó" la polarización al Tribunal.

| | Antes de 2005 (7 ministros) | Después de 2005 (10 ministros) |
|---|---|---|
| Corte Suprema | 3 | 3 |
| Presidente | 1 | 3 |
| Congreso | 1 (Senado, mayoría simple) | 4 (Senado y Cámara, dos tercios) |
| COSENA (Consejo de Seguridad Nacional) | 2 | 0 |

**Lo que encontró:**

1. La dispersión ideológica sube después de 2005 (su Figura 3).
2. La subida se concentra en los nombrados por poderes políticos, comparados con los de la Corte Suprema (su Tabla 2, una diferencias en diferencias).
3. Después de 2005, los más lejanos del mediano son los nombrados por el Ejecutivo y el Legislativo.
4. El efecto lo genera el **Ejecutivo**; el del Legislativo no es significativo (su Tabla 3).

### La explicación alternativa: Pardow y Verdugo (2015)

En *"El Tribunal Constitucional chileno y la reforma de 2005. Un enroque entre jueces de carrera y académicos"*, Pardow y Verdugo sostienen que después de 2005 el Tribunal se volvió más activo frente al Ejecutivo. Para ellos la causa **no es quién nombra, sino quién llega**: académicos que reemplazaron a jueces de carrera.

### Qué le falta al paper

- **No hay modelo formal.** El argumento no tiene jugadores, utilidades ni equilibrio.
- **La prueba no distingue mecanismos.** La distancia de un ministro al mediano puede venir de *a quién se nombró* (selección) o de *cómo vota una vez adentro* (incentivos).
- **No descarta a Pardow y Verdugo.** La reforma y el cambio de carrera ocurrieron al mismo tiempo.

### Conceptos que se usan en el documento

- **Tribunal Constitucional (TC).** Revisa si las leyes y otras normas respetan la Constitución. Sus integrantes se llaman **ministros**.
- **Fallo con disidencia.** Sentencia en que al menos un ministro vota distinto de la mayoría. Solo estos fallos sirven para ubicar a los ministros: en un fallo unánime todos votan igual y no se aprende quién está cerca de quién.
- **Inaplicabilidad.** Causa en que se pide no aplicar una ley a un caso concreto porque sería inconstitucional. Desde 2006 la resuelve el TC (antes, la Corte Suprema), y es casi todo lo que el TC falla desde entonces. Muchas vienen en **series**: decenas de casos casi idénticos.
- **Ideología estimada (punto ideal).** Un número que ubica a cada ministro en un eje, de modo que los ministros que votan juntos quedan cerca. En este documento, positivo es derecha. Se obtiene con un **modelo IRT** (de "teoría de respuesta al ítem"), que trata cada fallo como una pregunta y cada voto como una respuesta.
- **IRT dinámico.** Un modelo IRT en que la posición de cada ministro puede cambiar de un año a otro, poco a poco (un "paseo aleatorio"). Cuánto puede cambiar es un supuesto del modelo (la **varianza del paseo**).
- **Escala y anclas.** Los votos solo dicen quién está cerca de quién, no dónde está el cero ni cuánto mide una unidad. Para fijarlo, se fija la posición de dos **anclas**: Aróstica a la derecha y García Pino a la izquierda.
- **Martin y Quinn, emIRT, MCMCpack, idealstan.** El modelo de Martin y Quinn (2002) es el estándar para estimar la ideología de jueces. **emIRT** y **MCMCpack** son dos programas que lo estiman. **idealstan** es otro programa, con otra forma de fijar la escala; es el que usó el paper.
- **Mediano y distancia al mediano.** El mediano es el ministro del medio en un año dado. La distancia al mediano de un ministro mide cuán lejos del centro del Tribunal vota.
- **Dispersión.** La desviación estándar de las posiciones de los ministros en un año: cuánto se separan entre sí. Más dispersión es un Tribunal más polarizado en el sentido del paper.
- **Nombrados por políticos.** Ministros nombrados por el Presidente o el Congreso. Se comparan con los nombrados por la Corte Suprema.
- **Lado político de quien nombró.** Derecha o izquierda, según la coalición del Presidente o el partido que impulsó al ministro en el Congreso. Los nombrados por la Corte Suprema y el Cosena no tienen lado.
- **Base del paper y base nueva.** La base del paper fue codificada a mano en 2016 (1990–2016). La base nueva se armó en este proyecto desde las fuentes oficiales del TC (1990–2026).
- **Diferencias en diferencias.** Compara cuánto cambia un grupo antes y después de un hecho con cuánto cambia otro grupo en el mismo período. Si los dos cambian igual, el hecho no afectó a uno más que al otro.
- **Significativo, p y asteriscos.** El valor p es la probabilidad de ver un efecto así de grande si en realidad no hubiera efecto. Se suele llamar significativo a p < 0,05; \* es p < 0,1, \*\* es p < 0,05 y \*\*\* es p < 0,01.
- **Reglas de Rubin.** Las posiciones son estimaciones, no datos exactos. Estas reglas suman esa incertidumbre a los errores estándar: se repite el cálculo con muchas versiones posibles de las posiciones y se combina el resultado.
- **Convergencia (R-hat, Geweke).** MCMCpack e idealstan estiman por simulación (MCMC), y sus resultados valen solo si la simulación llegó a estabilizarse. El **R-hat** compara dos simulaciones independientes: bajo 1,1 indica que llegaron al mismo lugar. **Geweke** compara el inicio y el final de una simulación: si se estabilizó, cerca del 5 % de los parámetros sale distinto por azar.

---

## 2. Las piezas del curso

| Capítulo | Modelo | Uso aquí |
|---|---|---|
| 1 | Modelo espacial, votante mediano, control de agenda, veto | **Etapa 1:** quién nombra a quién, según la regla |
| 4 | Voto espacial con incentivos, $\Delta U$ = preferencia + incentivo electoral + incentivo partidario, y estimación de puntos ideales | **Etapa 2:** cómo vota el ministro; también la estimación de la ideología |
| 2 | Dal Bó y Rossi: horizonte del mandato | El incentivo reputacional crece al acercarse el fin del mandato |

---

## 3. Etapa 1: el juego de nominación

### La idea

Cada órgano que nombra quiere un ministro que piense como él. Lo que cambia es **la regla**:

- El Presidente nombra solo.
- La Corte Suprema vota internamente.
- El Congreso necesita dos tercios, así que cada bloque puede vetar.

Con las mismas preferencias, reglas distintas producen ministros distintos: $x^* = f(\text{preferencias}, \text{reglas}, \text{situación inicial})$, como en el capítulo 1.

### Formalmente

Hay una dimensión ideológica. Cada nominador $k$ tiene un ideal $x_k$ y obtiene $u_k(\theta) = -(\theta - x_k)^2$ si nombra a alguien en $\theta$, o $-c$ si el cupo queda vacante. Es decir, cada nominador pierde más mientras más lejos de él está el nombrado, y $c$ es lo que le cuesta dejar el cupo vacío.

**Presidente (agenda sin veto):**

$$\boxed{\theta_P^* = x_P}$$

**Corte Suprema (votante mediano de la Corte):**

$$\boxed{\theta_{CS}^* = m_{CS}}$$

**Congreso, un cupo con dos tercios.** Hay dos bloques, ninguno con dos tercios por sí solo. Están en $x_A = \bar x + h$ y $x_B = \bar x - h$: $\bar x$ es el punto medio entre ellos y $h$ mide cuán separados están. Le toca proponer a $A$, y $B$ acepta si $|\theta - x_B| \le \sqrt c$. Entonces

$$\boxed{\theta_1^* = \min\{x_A,\; x_B + \sqrt c\}}$$

Es la fórmula del capítulo 1, $p^*=\min\{x_S, 2x_m-q\}$: la vacancia hace de status quo. Hay acuerdo solo si $c \ge h^2$; si no, el cupo queda vacante, como ocurrió con los cupos de la Cámara entre 2022 y 2024.

**Congreso con dos cupos en paquete (la "regla del empate").** $B$ acepta el par $(\theta_A,\theta_B)$ si $(\theta_A - x_B)^2 + (\theta_B - x_B)^2 \le 2c$. Con bloques simétricos, cada nombrado queda a una distancia $s$ del centro y la pérdida de $B$ es $2s^2 + 2h^2$. Entonces

$$\boxed{\theta_{paq}^* = \bar x \pm \min\{h,\; \sqrt{c-h^2}\}}$$

Como $\sqrt{c-h^2} \ge \sqrt c - h$ siempre que haya acuerdo, **el paquete produce nombrados más extremos que el cupo suelto**. Cada bloque "paga" el extremo del otro con el propio.

### Qué significa

**Proposición 1. La reforma aumenta la dispersión, pero solo bajo dos condiciones.** Antes de 2005, de los 7 ministros solo 2 los nombraban actores políticos; después, 7 de 10. Como el Presidente nombra a alguien igual a él, cada Presidente pone ministros en su propio punto ideal. Si los presidentes que nombran se **alternan** entre derecha e izquierda, el Tribunal termina con ministros de los dos extremos, y la dispersión sube. Si gobierna siempre la misma coalición, los nombrados se parecen entre sí y la dispersión no tiene por qué subir. En el Congreso pasa algo parecido: si bloquear un nombramiento es **caro** ($c$ alto, por ejemplo porque dejar el cupo vacío paraliza al Tribunal), los bloques se ponen de acuerdo en paquetes y cada uno pone a uno de los suyos (ver la fórmula del paquete). Una consecuencia que el paper no discute: entre 1990 y 2010 gobernó siempre la Concertación, así que la alternancia en los nombramientos del Presidente empieza recién en 2010. Según el modelo, el efecto de la reforma no tendría por qué verse completo en 2006; debería crecer a medida que se alternan los gobiernos y se negocian paquetes en el Congreso.

**Proposición 2. Después de 2005, los nombrados por el Presidente quedan más lejos del centro que los del Congreso, y estos más lejos que los de la Corte Suprema.** El Presidente nombra sin que nadie pueda vetarlo, así que elige exactamente a quien quiere. El Congreso necesita dos tercios, así que el bloque contrario puede vetar a un candidato muy extremo, y el nombrado sale más moderado (salvo en paquetes). La Corte Suprema elige al candidato que prefiere su mediana interna; el modelo supone que ese candidato está cerca del centro del Tribunal. En símbolos, $\delta_{Presidente} \ge \delta_{Congreso} \ge \delta_{CS}$, donde $\delta$ es la distancia al mediano del Tribunal. Es lo que mide la Tabla 3 del paper (sección 7.4).

**Proposición 3. La prueba del paper (diferencias en diferencias) solo sale positiva si los presidentes de 1990–2005 nombraron moderados.** La prueba compara cuánto se alejan del centro los nombrados por políticos después de la reforma, respecto de los nombrados por la Corte Suprema. Si antes de 2005 los pocos nombrados por políticos ya eran extremos, la reforma no los hace más extremos: solo hay más de ellos. Entonces la diferencia en diferencias puede ser cero aunque el Tribunal sí se haya polarizado. La simulación del Anexo A lo ilustra. Esto importa para leer los resultados: que la prueba del paper no salga significativa (sección 7.9) no basta para decir que la reforma no tuvo efecto.

---

## 4. Etapa 2: cómo vota un ministro

### La idea

Un ministro del TC no puede ser removido ni reelegido. Lo que arriesga con su voto es su **reputación**, que vale para su carrera posterior. Según el paper, la cuida ante audiencias distintas:

- **Nombrado por políticos:** ante su sector político.
- **Nombrado por la Corte Suprema:** ante el poder judicial, que premia el consenso.

### Formalmente

Se modifica la ecuación del capítulo 4, cambiando la reelección por la reputación. En el caso $j$, el ministro $i$ (nombrado por $k$) vota por acoger si $\Delta U_{ij} \ge 0$:

$$
\boxed{\Delta U_{ij} = \underbrace{2(a_j - r_j)(\theta_i - m_j)}_{\text{preferencia}} + \underbrace{\beta^{\,T_i-t} R\, \Delta\rho^k_{ij}}_{\text{reputación}} + \varepsilon_{ij}}
$$

- **Preferencia.** $(r-\theta)^2 - (a-\theta)^2 = 2(a-r)(\theta - m_j)$, donde $m_j$ es el punto de corte del caso.
- **Reputación.** $\Delta\rho = +1$ si acoger agrada a su audiencia.
- **Horizonte.** $\beta^{T_i-t}$ crece al acercarse el fin del mandato $T_i$, como en Dal Bó y Rossi.

Los demás símbolos: $a_j$ y $r_j$ son las posiciones de lo que resulta si el Tribunal acoge o rechaza el caso $j$; $R$ es cuánto vale la reputación para la carrera futura del ministro; $\beta < 1$ descuenta el futuro (lo lejano pesa menos); $t$ es el año del fallo; y $\varepsilon_{ij}$ recoge todo lo demás que influye en el voto.

### Qué significa

**Proposición 4. Los nombrados por políticos votan como si estuvieran más cerca de su bloque de lo que en verdad están.** Su preferencia los ubica en $\theta_i$, pero en los casos que le importan a su sector, la reputación los empuja a votar como ese sector quiere. Visto desde afuera, votan como alguien más extremo. Los nombrados por la Corte Suprema reciben el empuje contrario: hacia el consenso.

**Proposición 5. Ese empuje pesa más en los nombrados por el Congreso.** Los nombrados por el Presidente ya votan como su sector porque fueron elegidos exactamente por eso, así que la reputación les agrega poco. Los nombrados por el Congreso llegan moderados por el veto del otro bloque (Proposición 2), así que la reputación tiene más espacio para moverlos hacia su sector.

**Proposición 6. El empuje crece hacia el final del mandato.** La reputación sirve para la carrera que viene después del Tribunal (un cargo de gobierno, una candidatura, un estudio de abogados). Mientras más cerca está el fin del mandato, más cerca está ese futuro y más pesa ($\beta^{T_i-t}$ aumenta cuando $t$ se acerca a $T_i$). Es la misma lógica de Dal Bó y Rossi para los políticos. Es la predicción que mejor distingue el mecanismo reputacional de otras explicaciones: la selección (a quién se nombró) se fija el día del nombramiento y no cambia con el horizonte; la reputación sí. Se prueba en la sección 7.12 (P4).

---

## 5. Qué mide la ideología estimada

Un modelo de puntos ideales supone que solo la ideología explica el voto. Si también pesa la reputación, el modelo la mete dentro de la posición estimada:

$$
\hat\theta_{it} \approx \underbrace{\theta_i}_{\text{selección (etapa 1)}} + \underbrace{\pi_i(t)}_{\text{reputación (etapa 2)}} .
$$

La selección se fija el día del nombramiento; la reputación cambia con el horizonte del mandato. Por eso **la posición tiene que poder cambiar de un año a otro**, y por eso se usa un **IRT dinámico** (sección 7.3).

**Qué significa.** La ideología estimada de un ministro no es "lo que piensa": es cómo vota, que mezcla lo que piensa con los incentivos que enfrenta. Para el paper, esto tiene dos consecuencias:

- Si los nombrados por políticos aparecen más lejos del centro, puede ser porque se nombró a gente más extrema (selección, etapa 1) o porque gente moderada vota de forma más extrema para cuidar su reputación (etapa 2). Las pruebas del paper no separan las dos cosas.
- Para separarlas, sirve el horizonte del mandato: si un ministro se va corriendo a medida que se acerca el fin de su mandato, eso no puede ser selección, porque la selección ya ocurrió. Esa es la prueba P4 (sección 7.12).

---

## 6. Predicciones y resultados

| Prueba | Pregunta | Predicción | Resultado |
|---|---|---|---|
| Hecho 1 | ¿La dispersión salta después de 2005? | Sí (Proposición 1) | **Depende del estimador y de sus supuestos.** Sí con idealstan (el método del paper); no con Martin y Quinn, con los mismos datos (secciones 7.5 a 7.7) |
| Hecho 2 | ¿Los ministros votan en bloques según el lado político de quien los nombró después de 2005? | Sí (la reforma trae nombrados de ambos bloques) | **Sí**, sin modelo de ideología, en las dos bases y también en las causas que existen antes y después (sección 7.8) |
| Tabla 3 del paper | ¿Los nombrados por el Presidente quedan más lejos del mediano que el resto? | Sí (Proposición 2: $\delta_{Presidente} \ge \delta_{Congreso} \ge \delta_{CS}$) | **En parte.** Signo positivo en 3 de 4 combinaciones de base y método; significativo solo en la base del paper |
| **P1** | ¿Los nombrados por políticos quedan más lejos del mediano después de 2005? | Sí (selección) | **No significativo** con ningún método ni base; el signo cambia según el método |
| **P2** | ¿Los nombrados por políticos disienten más después de 2005? | Sí | **Cambia de signo según la base**; no significativo |
| **P3** | ¿Pesa más quién nombró o la carrera del ministro? | Quién nombró (paper) o la carrera (Pardow y Verdugo) | **Depende de la base.** Los académicos no son más activos, como afirman Pardow y Verdugo |
| **P4** | ¿Los nombrados por políticos se alejan del mediano al final del mandato? | Sí (reputación) | **No**, con emIRT y con MCMCpack, se agrupen o no las series |
| — | ¿Los paquetes del Congreso producen nombrados más extremos? | Sí | No se puede probar: casi todos fueron en paquete |

### Cómo se prueba cada predicción: las regresiones

Todas las pruebas comparan grupos de ministros antes y después de la reforma. Notación común:

- $i$ es un ministro, $t$ un año y $c$ un fallo.
- $\hat\theta_{it}$ es la posición ideológica estimada del ministro $i$ en el año $t$ (sección 7.3), y $m_t$ es la del ministro mediano de ese año.
- $D_i = 1$ si al ministro lo nombró un poder político (el Presidente o el Congreso) y $0$ si lo nombró la Corte Suprema. $E_i$ y $L_i$ distinguen al Ejecutivo y al Legislativo ($D_i = E_i + L_i$).
- $R_i = 1$ si el ministro fue nombrado en 2006 o después, y $\text{Post}_t = 1$ si el año es 2006 o posterior.
- $\delta_i = |\hat\theta_{i,t_0} - m_{t_0}|$ es la **distancia al mediano** del ministro en su primer año en el Tribunal ($t_0$).
- $e$ es el error. Salvo que se diga otra cosa, los errores estándar están agrupados por ministro, porque el mismo ministro aparece varias veces. Cuando la variable depende de $\hat\theta$, se suma la incertidumbre de la estimación con las **reglas de Rubin**: se repite la regresión con muchas muestras de la posterior, se promedian los coeficientes y la varianza suma la de cada regresión más la variación entre ellas.

**Tabla 2 del paper: la dispersión de cada grupo.** Para cada año $t$ y grupo $g$ (nombrados por políticos o el resto), $s_{gt}$ es la desviación estándar de $\hat\theta_{it}$ entre los ministros de ese grupo que votan ese año. Con 27 años y 2 grupos hay 54 observaciones:

$$s_{gt} = a + b\,T_g + c\,\text{Post}_t + d\,T_g\,\text{Post}_t + e_{gt}$$

$T_g = 1$ para los nombrados por políticos (o solo por el Ejecutivo, en la segunda columna). $d > 0$ significa que la dispersión de los nombrados por políticos sube más que la del resto después de la reforma. El paper la estima con errores estándar clásicos, como si los 54 datos fueran independientes y exactos.

**Tabla 3 del paper: la distancia al mediano.** Una observación por ministro:

$$\text{M1: } \delta_i = a + b\,D_i + e_i \qquad \text{M4: } \delta_i = a + b\,E_i + c\,R_i + e_i \qquad \text{M5: } \delta_i = a + b\,E_i + c\,L_i + g\,R_i + e_i$$

$b > 0$ en M4 y M5 significa que los nombrados por el Ejecutivo quedan más lejos del mediano que el resto. Ningún modelo incluye $E_i \times R_i$, así que la tabla no dice si eso cambia con la reforma.

**P1 y ecuación 4 del paper: ¿la reforma alejó del mediano a los nombrados por políticos?** Con los nombrados por políticos y por la Corte Suprema:

$$\delta_i = a + b\,R_i + c\,D_i + d\,R_i D_i + e_i$$

$d > 0$ es la predicción: después de la reforma, la diferencia de distancia entre nombrados por políticos y por la Corte Suprema crece.

**P2: ¿disienten más los nombrados por políticos después de la reforma?** $\text{dis}_{it}$ es la proporción de votos del ministro $i$ en el año $t$ en que votó contra la mayoría; $\gamma_t$ es un efecto de cada año, que absorbe lo que le pasa a todo el Tribunal ese año:

$$\text{dis}_{it} = b_1\,D_i + b_2\,D_i\,\text{Post}_t + \gamma_t + e_{it}$$

$b_2 > 0$ es la predicción.

**P3: ¿pesa más quién nombra o la carrera?** $A_i = 1$ si el ministro no es juez de carrera (académico o abogado). Con $y_{it}$ = disidencia o activismo (votar por acoger más que el resto del Tribunal):

$$y_{it} = b_1\,A_i + b_2\,D_i + \gamma_t + e_{it}$$

Pardow y Verdugo predicen $b_1 > 0$ en activismo; el paper, $b_2 > 0$.

**P4: el horizonte del mandato.** $F_{it}$ son los años que le faltan al ministro para terminar su mandato, y $d_{it} = |\hat\theta_{it} - m_t|$ su distancia al mediano ese año. Con un efecto de cada ministro ($\alpha_i$) y de cada año ($\gamma_t$):

$$y_{it} = \alpha_i + \gamma_t + \beta\,F_{it} D_i + \beta_2\,F_{it} D_i\,\text{Post}_t + e_{it}$$

$y_{it}$ es la disidencia o la distancia $d_{it}$. $\beta < 0$ significa que los nombrados por políticos se alejan del mediano (o disienten más) a medida que se acerca el fin del mandato, comparados con los de la Corte Suprema, que es la predicción reputacional (Proposición 6). $F_{it}$ solo no aparece porque ya lo absorben $\alpha_i$ y $\gamma_t$.

**Quién discrepa con quién (sección 7.8).** Una observación por par de ministros $(i, j)$ en cada fallo $c$; $z_{ijc} = 1$ si votan distinto. $X_{ij} = 1$ si quienes los nombraron son de lados políticos distintos (derecha e izquierda):

$$z_{ijc} = a + b\,X_{ij} + g\,\text{Post}_c + d\,X_{ij}\,\text{Post}_c + e_{ijc}$$

$b$ es la brecha entre pares de lados distintos y del mismo lado antes de 2006, y $d$ cuánto crece después. Los errores estándar se agrupan por fallo.

**Dispersión antes y después (secciones 7.5 y 7.7).** No es una regresión: es la desviación estándar de $\hat\theta_{it}$ entre los ministros que votan cada año, promediada en los años desde 2006 y dividida por el promedio de los años hasta 2005.

---

## 7. Pruebas con datos reales

Los coeficientes quedan en `modelo/resultados/` y las figuras en `modelo/figuras/`. La sección 10 lista los scripts y el orden en que se corren.

### 7.1 Los datos: disidencias antiguas y fechas imposibles

El script 2 (`codigo/2_descargar_sitio_antiguo.R`) no reconocía varias fórmulas de disidencia de los PDF de 1981–2007:

- "con **los votos** en contra", en plural;
- "Acordad**o**";
- "contra el voto de", "contra la opinión de";
- "y la disidencia, los Ministros...";
- "El Ministro X disiente / discrepa";
- "El Ministro X, estuvo por...".

Además exigía los dos apellidos, y en los años noventa las sentencias nombran a los disidentes **solo por el primer apellido**. Se corrigió todo eso. Se agregó un control (los disidentes siempre son minoría) y se dejan fuera las prevenciones.

| 1990–2005 | Versión anterior | Versión nueva |
|---|---|---|
| Fallos con disidencia en la base nueva | 20 | **58** (la del paper tiene 54) |
| Disidencias de la base del paper que también capta la nueva | 15 de 85 (18 %) | **43 de 85 (51 %)** |

La versión nueva también encuentra 42 disidencias que la base del paper no tiene. En una muestra revisada a mano, casi todas están efectivamente en el texto de la sentencia. Las diferencias que quedan vienen sobre todo de **disidencias parciales**, que cada base codifica distinto; se cuentan como disidencia (`DISIDENCIAS_PARCIALES <- TRUE`). El acuerdo general con la base del paper queda en 79,6 % de los votos (kappa 0,513; el kappa descuenta el acuerdo que se daría por azar: 0 es azar y 1 es acuerdo perfecto, así que 0,5 es un acuerdo moderado).

**Fechas imposibles.** El buscador del TC fecha mal algunos fallos. El rol se asigna al ingresar la causa y crece cada año, y un fallo no puede dictarse antes de ingresar. Sin embargo, el rol 15308 (de alrededor de 2024) aparece dictado en 2011, el 2690 (de alrededor de 2014) en 2007 y el 13081 (de alrededor de 2022) en 2018. Con esas fechas, el IRT dinámico ponía a ministros en años en que no estaban en el Tribunal: por ejemplo, ocho ministros de 2024 votando en 2011, y a las anclas (Aróstica y García Pino) votando en 2007.

El script 3 descarta ahora los fallos cuyo rol supera el doble del rol alto de su año (percentil 95) más 200, y los lista en pantalla. Son esos 3 fallos y 24 votos. La base queda en 61.447 votos y 7.285 fallos, el acuerdo con la base del paper no cambia, y **todas las estimaciones de la base nueva de este documento se rehicieron con la base corregida**.

### 7.2 Las inaplicabilidades en serie se agrupan

Entre 2015 y 2020 el TC falló miles de requerimientos casi idénticos: misma norma impugnada, mismo año, misma votación. Cada uno no dice nada nuevo sobre quién piensa qué, pero pesaría como un caso distinto. El paper no los agrupa, pero llega solo hasta 2016 y casi no los tiene.

**Criterio** (`AGRUPAR_SERIES <- TRUE` en `modelo/comun.R`): son un solo caso los fallos con el mismo año, la misma norma impugnada y **exactamente la misma votación**. Si no hay norma registrada, cuentan la misma fecha y la misma votación. La base final no se modifica; se agrupa solo para el análisis.

| Fallos con disidencia, base nueva | 1990–2005 | 2006–2014 | 2015–2022 | 2023–2026 |
|---|---|---|---|---|
| Sin agrupar | 58 | 320 | **4.789** | 634 |
| Agrupados | 58 | 253 | **2.362** | 514 |

La serie más grande tenía 118 fallos idénticos.

### 7.3 La ideología: tres estimadores del IRT dinámico

**Por qué dinámico.** Si se estima un modelo para cada período (por mes, por año, o antes y después de 2005), cada estimación queda centrada en *su* tribunal. Si todo el tribunal se corre en bloque, un ministro que se corre con él aparece en el mismo lugar en ambos períodos. El modelo dinámico estima todos los años juntos, conectados por los ministros que siguen en el cargo, y deja que cada posición cambie gradualmente:

$$
\theta_{i,t} = \theta_{i,t-1} + \eta_{it}, \qquad \Pr(\text{acoger}_{ij}) = \Phi(\alpha_j + \beta_j\theta_{i,t(j)})
$$

Aquí $\eta_{it}$ es el cambio aleatorio de la posición de un año a otro (su varianza es la **varianza del paseo**), $\Phi$ convierte un número en una probabilidad, $\alpha_j$ mide cuán fácil es acoger el caso $j$ y $\beta_j$ (la **discriminación**) mide cuánto separa ese caso a los ministros según su posición. Es la ecuación de voto de la sección 4 (con $\beta_j\theta_i + \alpha_j$ en lugar de $2(a_j - r_j)(\theta_i - m_j)$) más un paseo aleatorio que conecta los años. Las tres versiones estiman **el mismo modelo**; difieren en cómo se calcula y en cómo se fija la escala.

| | emIRT | MCMCpack | idealstan |
|---|---|---|---|
| Qué es | Martin y Quinn, con un cálculo aproximado y rápido (Imai, Lo y Olmsted 2016) | Martin y Quinn por simulación (MCMC) | IRT dinámico por MCMC con Stan (Kubinec); **el método del paper** |
| Entrega | Una posición por ministro-año | Miles de posiciones posibles por ministro-año (la incertidumbre) | Igual que MCMCpack |
| Varianza del paseo aleatorio | Fija: $\omega^2 = 0{,}1$, la de Martin y Quinn | Fija: 0,1, igual que emIRT | Se estima para cada ministro, con una previa que la mantiene chica (en promedio, una desviación de 0,1 por año, en una escala con anclas en ±2) |
| Discriminación de cada fallo | Libre (previa normal) | Libre (previa normal) | **Acotada entre −1 y 1** (versión 1.0 del paquete) |
| Cómo se fija la escala | Previa de las posiciones ($N(0,1)$) y dos anclas que dan el sentido | Igual en la base del paper; en la base nueva, además, anclas **fijadas en ±1** (ver "Convergencia") | Dos anclas **fijadas en ±2** y nada más |
| Covariable "quién lo nombró" | No permite | No permite | Permite (el paper la usa) |
| Tiempo, base nueva | ~1 min | ~12 a 14 h por cadena | ~3,5 h |

Las anclas son las mismas en todos: Aróstica (derecha) y García Pino (izquierda), presentes en ambas bases. Se estima por **años**: un mes tiene muy pocos fallos con disidencia.

**Mismos datos para comparar.** Para que una diferencia entre métodos sea del método y no de los datos, los tres se estimaron con los mismos datos: solo fallos con disidencia (en los unánimes no se distingue a nadie), con al menos 3 votantes, ministros con al menos 10 votos y series agrupadas. Aparte, se hizo una **réplica fiel del paper** con idealstan y los datos tal como los usó el paper (sección 7.4).

**Convergencia.** Un MCMC entrega resultados válidos solo si las cadenas llegaron a la distribución que buscan.

| Estimación | Diagnóstico | Resultado |
|---|---|---|
| MCMCpack, base del paper (2 cadenas de 20.000 iteraciones) | Geweke: % de parámetros con \|z\| > 1,96 (se espera ~5 %); R-hat | Geweke 4 % y 9 %; R-hat máximo 1,03, ninguno sobre 1,1: **convergió** |
| MCMCpack, base nueva, anclas solo con signo (2 cadenas de 15.000 iteraciones) | R-hat de Gelman-Rubin; Geweke | R-hat > 1,1 en 32 % (máximo 5,5); Geweke 35 % y 29 %: **no convergió** |
| MCMCpack, base nueva, **anclas fijas en ±1** (2 cadenas de 15.000 iteraciones, ~14 h) | R-hat; Geweke | R-hat > 1,1 en 7 % (máximo 1,42): **0 % en 2006–2014 y 2 % en 2015–2022**; Geweke 12 % y 20 %: **converge desde 2006**; antes de 2006 y desde 2023, con reservas |
| idealstan, 5 estimaciones (2 cadenas cada una) | Divergencias; R-hat máximo (se espera < 1,1) | 0 divergencias (2 en una); R-hat máximo entre 1,02 y 1,06, salvo la base nueva con covariable (1,13, pero solo el 0,1 % de los parámetros sobre 1,1): **convergió** |

**Por qué MCMCpack no convergía en la base nueva con las anclas habituales.** Martin y Quinn fija el sentido de la escala con dos anclas de signo conocido: Aróstica positivo y García Pino negativo. Eso fija el signo, pero no la distancia. Con esa versión, las dos cadenas ordenaban a los ministros casi igual (correlación de 0,94 entre ellas), pero **el tamaño de la escala no se estabilizaba**: García Pino, por ejemplo, quedaba en −3,6 en una cadena y en −6,1 en la otra.

`modelo/diagnosticar_mcmcpack.R` muestra por qué: **las cadenas seguían moviéndose al final**. En una cadena, la dispersión de 2015–2022 bajaba sin parar (correlación de −0,91 con el número de iteración). En la otra no tenía tendencia (0,19), pero terminó en otro nivel: 2,4, frente a 1,7 en la primera. Si todos los ministros se alejan y los fallos "discriminan" menos, los votos se explican casi igual, así que el muestreador recorre esa dirección. Con miles de fallos por año, lo hace a pasos diminutos y harían falta muchas más iteraciones. La base del paper, con muchos menos fallos, no tiene ese problema.

![Diagnóstico de MCMCpack, anclas solo con signo](figuras/diag_mcmcpack_nueva.png)

**Diagnóstico de MCMCpack, base nueva, anclas solo con signo.** Cada color es una cadena. Las cadenas no se juntan y al menos una sigue con tendencia al terminar.

**La solución: anclas fijas.** Si el problema es que la escala no tiene un tamaño fijo, hay que fijar las anclas en valores exactos: Aróstica = +1 y García Pino = −1 (`estimar_ideologia_bayes.R nueva 5000 10000 10 <cadena> fijas`). Así se fija la unidad de medida, como hace idealstan con sus anclas en ±2. Con el mismo número de iteraciones que la versión anterior:

| % de parámetros con R-hat > 1,1 | 1990–2005 | 2006–2014 | 2015–2022 | 2023–2026 | R-hat máximo |
|---|---|---|---|---|---|
| Anclas solo con signo | 54 | 33 | 26 | 2 | 5,5 (García Pino) |
| **Anclas fijas** | 16 | **0** | **2** | 12 | 1,42 (Silva Gallinato) |

- **La escala dejó de estirarse.** La dispersión de 2015–2022 ya no tiene tendencia (correlación con la iteración de 0,04 y −0,24), y las cadenas casi no cambian entre la primera y la segunda mitad (cambio medio de 0,05 y 0,09).
- **Lo que falta converger está en los años sin anclas.** Aróstica y García Pino votan entre 2010–2011 y 2022. Antes de 2006 y desde 2023, la escala se conecta solo a través de los ministros que cruzan de una época a otra. Antes de 2006, además, hay pocos fallos con disidencia (58). Los ministros que peor convergen son de esos años (Silva Gallinato, García Rodríguez, Aburto, Faúndez). Por eso esos períodos se leen con reservas, y por eso la base del paper sigue siendo la principal antes de 2006. En 2023–2026, la versión con anclas solo con signo tiene menos parámetros sin converger (2 % frente a 12 %), pero no sirve de comparación, porque el tamaño de su escala no está fijo.

![Diagnóstico de MCMCpack, anclas fijas](figuras/diag_mcmcpack_nueva_fijas.png)

**Diagnóstico de MCMCpack, base nueva, anclas fijas.** Cada color es una cadena. Los tres primeros paneles son los parámetros que peor convergen (Silva Gallinato, 2023–2025): las cadenas se separan en un tramo, pero vuelven a juntarse. El último panel muestra que la dispersión de 2015–2022 ya no tiene tendencia.

**Desde aquí, "MCMCpack en la base nueva" es la versión con anclas fijas.** En la base del paper se mantiene la versión con anclas solo con signo, que convergió.

En idealstan, el tamaño efectivo de muestra mínimo (cuántas simulaciones independientes equivalen a las que se hicieron) es bajo en algunos parámetros (14 a 305), suficiente para medianas y desviaciones estándar por año, pero más iteraciones darían intervalos más precisos.

**W-NOMINATE** (el método del laboratorio del capítulo 4) se intentó como comparación, y con estos datos da resultados internamente inconsistentes: clasifica más votos de los que cada ministro emitió. Con el ejemplo del propio paquete funciona bien. La razón probable es que W-NOMINATE supone un parlamento donde todos votan en el mismo período, y en el TC los ministros se reemplazan a lo largo de décadas. No se usa.

### 7.4 La réplica del paper: qué se reproduce y qué depende del método

Esta sección responde una pregunta previa a cualquier crítica: **si nuestros resultados difieren de los del paper, ¿el error es nuestro?** Para responderla se separan tres posibles causas de una diferencia: los **datos** (la base nueva), la **implementación** (nuestro código) y el **método** (el estimador de la ideología).

#### Paso 1. Los datos y el método del paper: la réplica funciona

`modelo/replicar_paper_idealstan.R` repite el procedimiento del paper con **su base** y **su método** (idealstan): todos los votos de 1990–2016, sin agrupar series, ministros con al menos 10 votos y la covariable "nombrado por políticos" dentro del modelo. `modelo/probar_idealstan.R` calcula después sus Tablas 2 y 3 **tal como se publicaron**.

| | Paper | Réplica, con covariable (como el paper) | Réplica, sin covariable |
|---|---|---|---|
| Votos / fallos / ministros | 11.013 / 1.265 / 40 | 11.047 / 1.270 / 39 | igual |
| Validación (correlación entre la posición estimada y que al ministro lo haya nombrado la derecha) | 0,56 | **0,57** | 0,39 |
| Dispersión, 1990–2005 → 2006–2016 (su Figura 3) | sube | 2,16 → 4,75 (×2,2) | 2,10 → 4,38 (×2,1) |
| **Tabla 2**, Ejecutivo + Legislativo (tratado × reforma) | +0,478*** | **+2,60*** ** | +2,14*** |
| **Tabla 2**, solo Ejecutivo | +0,530** | **+3,37*** ** | +1,57** |
| **Tabla 3**, M1: nombrado por político | +0,308* | +1,64* | +1,15 (p = 0,12) |
| **Tabla 3**, M4: Ejecutivo (controlando reforma) | +0,369** | **+1,82** ** | +0,76 (p = 0,31) |
| **Tabla 3**, M5: Ejecutivo (controlando Legislativo y reforma) | +0,384** | +1,68* | +0,78 (p = 0,34) |
| **Tabla 3**, Legislativo | +0,048 | +0,26 | +0,77 |

\* p < 0,1; \*\* p < 0,05; \*\*\* p < 0,01, con errores estándar clásicos, como el paper.

**Con la covariable, como hizo el paper, la réplica reproduce sus resultados**: los mismos signos, la misma significancia y el mismo patrón (Ejecutivo sí, Legislativo no). Los coeficientes son unas 5 veces más grandes porque nuestra escala es más ancha (la dispersión de control antes de 2005 es 0,95 en la réplica y 0,17 en el paper), pero **en proporción son casi iguales**: en la Tabla 2, el efecto equivale a 2,8 veces la dispersión de control en el paper y a 2,7 veces en la réplica.

**Conclusión del paso 1:** ni nuestra base ni nuestro código explican las diferencias. Con lo mismo que usó el paper, obtenemos lo mismo que el paper.

![Figura 11](figuras/fig11_replica_idealstan_paper_mcmc.png)

#### Paso 2. Los mismos datos, otro método: qué se sostiene

Para ver si los resultados dependen del estimador, las mismas Tablas 2 y 3 se calcularon con **los mismos datos** (la base del paper, fallos con disidencia, sin covariable) estimados con idealstan y con Martin y Quinn (MCMCpack, que convergió en esta base; se juntan sus dos cadenas).

| | Paper | idealstan | Martin y Quinn (MCMCpack) |
|---|---|---|---|
| Dispersión, 1990–2005 → 2006–2016 | sube | 3,46 → 5,31: **sube** | 1,09 → 0,95: **no sube** |
| **Tabla 2**, Ejecutivo + Legislativo | +0,478*** | +1,30** | **−0,30*** (p = 0,08) |
| **Tabla 2**, solo Ejecutivo | +0,530** | +0,24 (p = 0,75) | **−1,00*** ** |
| **Tabla 3**, M4: Ejecutivo | +0,369** | +2,08** | **+0,44*** (p = 0,09) |
| **Tabla 3**, M5: Ejecutivo | +0,384** | +2,16** | **+0,54*** (p = 0,07) |
| **Tabla 3**, Legislativo | +0,048 | +0,39 | −0,01 |

**Qué se sostiene con cualquier método, en la base del paper:**

- **Los nombrados por el Ejecutivo quedan más lejos del mediano que el resto** (Tabla 3). El signo se repite en todos los métodos. Con Martin y Quinn el tamaño es incluso parecido al del paper (0,44 contra 0,37), aunque la significancia es más débil (p ≈ 0,08).
- **Los nombrados por el Legislativo no se distinguen** del resto, como dice el paper.

**Qué depende del método:**

- **El aumento de la dispersión después de 2005** (Figura 3 del paper): idealstan lo encuentra y Martin y Quinn no (sección 7.6 explica por qué).
- **Que ese aumento se concentre en los nombrados por políticos** (Tabla 2): con Martin y Quinn el signo se invierte. No es un problema de convergencia: en la base del paper MCMCpack convergió (dos cadenas, R-hat máximo 1,03).

**Por qué la Tabla 2 cambia de signo.** En todos los métodos, los nombrados por políticos están más dispersos que el resto, antes y después de la reforma (por eso la Tabla 3 se sostiene). Si un método agranda toda la escala después de 2005 por un factor $k > 1$, la brecha entre los grupos crece sola: la interacción de la Tabla 2 vale $(k-1)(\text{sd}_{\text{políticos}} - \text{sd}_{\text{resto}}) > 0$, aunque el tribunal no haya cambiado. idealstan agranda su escala en 2005 (×1,5 con estos datos; sección 7.6) y Martin y Quinn no. **La Tabla 2 positiva es exactamente lo que produciría un cambio de escala**, así que no permite distinguir polarización real de un efecto del estimador.

#### Paso 3. La base nueva: el patrón entre métodos se repite

Las mismas Tablas 2 y 3 con la **base nueva** (fuentes oficiales; fallos con disidencia, series agrupadas, 1990–2016 como el paper). Martin y Quinn es MCMCpack con anclas fijas, que convergió desde 2006 (sección 7.3).

| | Paper | idealstan, con covariable | idealstan, sin covariable | Martin y Quinn (MCMCpack) |
|---|---|---|---|---|
| Validación (correlación con el lado político) | 0,56 | 0,46 | 0,47 | 0,42 |
| Dispersión, 2006–2016 menos 1990–2005 | sube | +4,6: **sube** | +4,7: **sube** | −0,12: **no sube** |
| **Tabla 2**, Ejecutivo + Legislativo | +0,478*** | +3,19*** | +3,96*** | −0,11 (p = 0,52) |
| **Tabla 2**, solo Ejecutivo | +0,530** | +0,47 (p = 0,71) | +1,37 (p = 0,31) | **−0,64*** ** |
| **Tabla 3**, M1: nombrado por político | +0,308* | +1,99 (p = 0,21) | +1,79 (p = 0,27) | +0,26 (p = 0,26) |
| **Tabla 3**, M4: Ejecutivo | +0,369** | +0,32 (p = 0,85) | −0,04 (p = 0,98) | +0,40 (p = 0,12) |
| **Tabla 3**, M5: Ejecutivo | +0,384** | +0,59 (p = 0,74) | +0,24 (p = 0,90) | +0,45 (p = 0,12) |
| **Tabla 3**, Legislativo | +0,048 | +2,34 (p = 0,18) | +2,43 (p = 0,17) | −0,07 (p = 0,78) |

Errores estándar clásicos, como el paper. La Tabla 3 tiene 31 ministros (el paper, 36).

- **La Tabla 2 se repite tal cual:** positiva y significativa con idealstan, negativa con Martin y Quinn. Es el mismo patrón de la base del paper, así que la explicación por el cambio de escala vale también aquí. Con la incertidumbre de las posiciones (Rubin), la Tabla 2 de idealstan baja a p = 0,085 con covariable y p = 0,065 sin ella.
- **La Tabla 3 no se repite.** Con Martin y Quinn, los nombrados por el Ejecutivo vuelven a quedar más lejos del mediano, con un tamaño casi igual al de la base del paper (+0,40 contra +0,44), pero sin significancia (p = 0,12). Con idealstan el efecto del Ejecutivo desaparece (+0,32 y −0,04), y los que quedan más lejos son los nombrados por el Legislativo (+2,3; p = 0,17), lo contrario de lo que dice el paper.

**Conclusión del paso 3:** lo que depende del método en la base del paper (el salto de 2005 y la Tabla 2) sigue dependiendo del método en la base nueva. Lo que parecía robusto en la base del paper (el Ejecutivo más lejos, Tabla 3) tiene el signo del paper en tres de las cuatro combinaciones de base y método, pero solo es significativo en la base del paper.

#### Paso 4. Lo que el paper no prueba

- **"Solo después de la reforma."** El texto del paper concluye que los nombrados por el Ejecutivo están más lejos del mediano "but only after the reform". Pero la Tabla 3 publicada **no incluye la interacción** Ejecutivo × reforma que permitiría afirmarlo: sus modelos 4 y 5 suman el efecto del Ejecutivo y el de la reforma por separado. La ecuación 4 del texto sí incluye esa interacción ($d\,R{\cdot}D$). Cuando se estima, **no es significativa con ningún método ni base** (sección 7.9; en la réplica fiel, +2,66 con p = 0,087 y, con la incertidumbre de las posiciones, p = 0,34).
- **Errores estándar demasiado chicos en la Tabla 2.** Sus 54 observaciones son 27 años × 2 grupos, pero los mismos ministros aparecen en muchos años seguidos, así que las observaciones no son independientes. Además, las posiciones son estimaciones, no datos exactos. Al sumar esa incertidumbre (reglas de Rubin), el efecto de la Tabla 2 pasa de p < 0,001 a p = 0,04 en la réplica, y en la versión con los mismos datos que Martin y Quinn deja de ser significativo (p = 0,40).
- **La covariable dentro del modelo.** El paper incluye "nombrado por políticos" dentro del modelo que estima la ideología y luego prueba si los nombrados por políticos están más lejos del mediano. Parte del resultado puede ser mecánico. En la réplica fiel, el efecto del Ejecutivo en la Tabla 3 es significativo con la covariable (p = 0,04) y no sin ella (p = 0,31).

#### ¿Podemos estar equivocados nosotros?

Sí, en tres puntos concretos, y conviene decirlos:

1. **Detalles que el paper no especifica.** El texto no dice qué unidad de tiempo usa (años, semestres, períodos de mandato), qué proceso sigue la ideología en el tiempo (paseo aleatorio u otro), cómo fija la escala (qué anclas o restricciones) ni cómo entra exactamente la covariable. Nuestras elecciones (años, paseo aleatorio, anclas Aróstica y García Pino) reproducen sus resultados, pero **la escala del paper es unas 5 veces más angosta que la nuestra**, señal de que su identificación fue distinta. Justamente la identificación de la escala es lo que separa a idealstan de Martin y Quinn (sección 7.6).
2. **Martin y Quinn también supone cosas.** Su paseo aleatorio con varianza fija (0,1) podría estar suavizando un cambio real después de 2005. La sección 7.7 lo prueba: con más varianza el salto tampoco aparece, y solo aparece si se supone que los ministros casi no cambian. Aun así, con estos datos no hay forma de saber cuál de los dos estimadores conecta mejor las épocas.
3. **Nuestra base nueva** difiere de la del paper (kappa 0,51), pero **no explica las diferencias entre métodos**: los pasos 1, 2 y 4 usan la base del paper, y en el paso 3 el mismo contraste entre métodos aparece con la base nueva. Lo que sí cambia con la base es la Tabla 3.

**Cómo resolverlo:** pedir a los autores el código original de la estimación con idealstan. Con él se sabría si su identificación de la escala es distinta de la nuestra y si, con ella, el salto de 2005 se mantiene con Martin y Quinn.

### 7.5 Hecho 1: ¿la dispersión salta en 2005? Tres métodos, dos bases

La dispersión de un año es la desviación estándar de las posiciones (medianas posteriores) de los ministros que votaron ese año; se promedia por período. **Las unidades de cada método son distintas** (idealstan fija las anclas en ±2; Martin y Quinn usa una escala cercana a la normal estándar, y en MCMCpack de la base nueva, anclas en ±1), así que lo comparable es **cuánto cambia** cada método de un período a otro, no el nivel.

| Dispersión media (mismos datos) | 1990–2005 | 2006–2014 | 2015–2022 | 2023–2026 | Después / antes de 2005 |
|---|---|---|---|---|---|
| **Base del paper** | | | | | |
| emIRT | 0,94 | 0,90 | 1,27 (2015–16) | — | **×0,96** |
| MCMCpack (2 cadenas) | 1,02 | 0,88 | 1,04 (2015–16) | — | **×0,86** |
| idealstan | 2,8 | 5,1 | 5,3 (2015–16) | — | **×1,8** |
| **Base nueva** | | | | | |
| emIRT | 1,06 | 0,75 | 1,10 | 1,08 | **×0,71** |
| MCMCpack (anclas fijas, 2 cadenas) | 0,87 | 0,86 | 0,87 | 1,47 | **×0,99** |
| idealstan | 2,3 | 6,9 | 13,3 | 10,7 | **×3,0** |

Con MCMCpack se puede calcular la dispersión en cada muestra de la posterior y obtener un intervalo (`probar_bayes.R`). La diferencia 2006–2014 menos 1990–2005 es:

- base del paper: −0,17, intervalo de 95 % [−0,57; 0,20], probabilidad de que la dispersión haya subido 0,19;
- base nueva: −0,10, intervalo [−0,39; 0,15], probabilidad 0,23.

Calculada así, la dispersión de MCMCpack en la base nueva antes de 2006 es algo mayor (1,00) que con las medias posteriores de la tabla (0,87), porque esos años tienen más incertidumbre. La conclusión no cambia.

**2023–2026.** Los tres métodos muestran más dispersión en el tribunal actual que en 2006–2014: ×1,4 con emIRT, ×1,7 con MCMCpack y ×1,6 con idealstan. Son años sin anclas en el tribunal y con menos convergencia (sección 7.3), así que es un resultado para revisar, no una conclusión.

![Figura 7](figuras/fig7_dispersion_anual.png)

**Figura 7.** Dispersión por año con emIRT, en las dos bases.

![Figura 10](figuras/fig10_dispersion_bayes.png)

**Figura 10.** Dispersión por año con MCMCpack, con su intervalo de 95 %, en la base del paper y en la base nueva (anclas fijas).

**Qué significa.** Este es el resultado central del paper (su Figura 3): después de la reforma, los ministros quedaron más separados entre sí. Con los mismos votos, la respuesta depende del programa con que se estime la ideología:

- con idealstan, el programa del paper, la dispersión se duplica o triplica después de 2005, en las dos bases;
- con los dos programas de Martin y Quinn, emIRT y MCMCpack, la dispersión queda igual o baja, en las dos bases.

Como los datos son los mismos, la diferencia no puede venir de los votos: viene de algo que hace cada programa. Por eso el resultado principal del paper no se puede dar por establecido solo con idealstan. La sección 7.6 muestra qué hace distinto cada programa, y la 7.7 pone a prueba cuál de los dos podría estar equivocado.

### 7.6 Por qué los métodos discrepan: la escala entre épocas

`modelo/comparar_metodos.R` compara, año por año, las posiciones de idealstan con las de Martin y Quinn estimadas con los mismos datos. Para cada año calcula dos cosas:

- La **correlación** entre los dos métodos: si ordenan igual a los ministros.
- La **pendiente**: cuántas unidades de idealstan equivalen a una de Martin y Quinn. Si es constante, los dos métodos usan la misma regla con distinta unidad. Si cambia con los años, uno de los dos estira o encoge su regla en el tiempo.

| Promedios por período | 1990–2005 | 2006–2014 | 2015–2022 | 2023–2026 |
|---|---|---|---|---|
| **Base del paper** (contra MCMCpack) | | | | |
| Correlación | **−0,96** | 0,95 | 0,96 (2015–16) | — |
| Pendiente | **−2,7** | 5,5 | 4,9 | — |
| **Base nueva** (contra MCMCpack, anclas fijas) | | | | |
| Correlación | **−0,80** | 0,89 | 0,86 | 0,98 |
| Pendiente | **−2,2** | 7,0 | 13,3 | 7,2 |
| **Base nueva** (contra emIRT) | | | | |
| Correlación | **−0,74** | 0,83 | 0,91 | 0,88 |
| Pendiente | **−1,7** | 8,3 | 11,1 | 9,2 |

![Figura 12a](figuras/fig12_escala_metodos_paper_mcmcpack.png)

![Figura 12b](figuras/fig12_escala_metodos_nueva_mcmcpack_fijas.png)

![Figura 12c](figuras/fig12_escala_metodos_nueva_emirt.png)

**Figura 12.** Pendiente y correlación entre idealstan y Martin y Quinn, año por año: (a) base del paper, contra MCMCpack; (b) base nueva, contra MCMCpack con anclas fijas; (c) base nueva, contra emIRT.

**Cuatro hallazgos:**

1. **Dentro de cada año los métodos coinciden.** Ordenan a los ministros casi igual (correlación promedio por período de 0,74 a 0,98 en valor absoluto).
2. **Antes de 2006, idealstan da vuelta la escala.** La correlación es negativa en casi todos los años hasta 2005 y pasa a positiva justo en 2006: lo que un método llama izquierda, el otro lo llama derecha. Las anclas (Aróstica y García Pino) votan desde 2010–2011, así que el sentido de la escala antes de 2006 depende de unos pocos ministros que cruzan la reforma.
3. **La regla de idealstan cambia de tamaño justo en 2005.** En valor absoluto, la pendiente contra MCMCpack es de unos 2,5 antes de 2006 y de unos 5,5 en 2006, en las dos bases. Es decir, la misma distancia entre dos ministros (según Martin y Quinn) mide menos de la mitad en idealstan antes de la reforma que después. Ese cambio de unidad basta para que la dispersión de idealstan "se duplique" sin que el tribunal haya cambiado según Martin y Quinn.
4. **En la base nueva, la regla de idealstan sigue creciendo después de 2006.** Contra MCMCpack, la pendiente pasa de 5,5 en 2006 a 15,6 en 2020–2021; contra emIRT, de 3,4 a 13. Los dos estimadores de Martin y Quinn coinciden en esto. Por eso la dispersión de idealstan casi se duplica entre 2006–2014 y 2015–2022 (6,9 → 13,3), mientras que con MCMCpack no cambia (0,86 → 0,87). Una versión anterior de este documento decía lo contrario (pendiente constante contra MCMCpack), pero eso venía de que MCMCpack no había convergido justamente en esos años.

**¿Cuál orientación es la correcta antes de 2006?** Se correlacionó la posición media de cada ministro en cada época con el lado político de quien lo nombró (sin contar las anclas).

| Correlación con "nombrado por la derecha" | Antes de 2006 | Desde 2006 |
|---|---|---|
| Base del paper: MCMCpack / idealstan | +0,29 / −0,31 (N = 5) | 0,48 / 0,52 (N = 13) |
| Base del paper: emIRT / idealstan | +0,09 / −0,31 (N = 5) | 0,61 / 0,52 (N = 13) |
| Base nueva: MCMCpack / idealstan | +0,25 / −0,27 (N = 5) | 0,46 / 0,52 (N = 15) |
| Base nueva: emIRT / idealstan | −0,08 / −0,27 (N = 5) | 0,69 / 0,52 (N = 15) |

Desde 2006 todos los métodos producen una escala izquierda-derecha razonable. **Antes de 2006 ninguno lo hace de forma confiable**: con 5 ministros de lado conocido, las correlaciones van de −0,31 a +0,29 y cambian de signo según el método. Martin y Quinn tiende a dar el signo esperado (3 de 4 versiones); idealstan da siempre el contrario, pero con N = 5 eso no prueba nada. Los fallos con disidencia de esos años (58 en la base nueva, 54 en la del paper), en su mayoría de control preventivo de leyes, no ordenan a los ministros en el eje izquierda-derecha.

**Por qué ocurre (identificación).** Un modelo de puntos ideales solo identifica posiciones **relativas**: se puede estirar, correr o dar vuelta toda la escala y los votos se explican igual. Para comparar épocas, el modelo tiene que fijar la regla, y cada método lo hace distinto:

- **Martin y Quinn** fija la escala con una previa de las posiciones parecida a una normal estándar y con un paseo aleatorio de varianza chica. Eso tiende a mantener **constante** la dispersión entre años. Si el tribunal de verdad se polarizó, este método podría estar **escondiendo** ese cambio. (En la base nueva, MCMCpack fija además las anclas en ±1, como idealstan las fija en ±2, y la conclusión es la misma.)
- **idealstan** fija solo las dos anclas en ±2, supone que cada ministro se mueve poco de un año a otro y limita cuánto puede separar a los ministros cada fallo. Lejos de las anclas (antes de 2006), la regla queda poco amarrada y puede estirarse o darse vuelta. Este método podría estar **inventando** un cambio que no existe.

**Los datos no permiten decidir cuál de los dos tiene razón**, porque antes de 2006 hay muy poca información para conectar las épocas. Lo que sí se puede afirmar: **el resultado principal del paper depende de una decisión de estimación**, no de un patrón que aparezca con cualquier método. La sección 7.7 pone a prueba las dos sospechas.

**Qué significa, en palabras.** Una comparación ayuda. Imagine medir la estatura de dos grupos de personas con reglas distintas, una en cada pieza, y que la única forma de saber cuánto mide cada regla sea una persona que pasa de una pieza a la otra. Si esa persona es una sola, y además pudo haber crecido entre una medición y otra, no se puede saber si el segundo grupo es más alto o si la segunda regla es más corta. Eso pasa aquí:

- **Dentro de cada época, todos los métodos ordenan a los ministros igual.** Nadie discute quién está a la izquierda de quién en 2010.
- **Entre épocas, la comparación depende de muy pocos ministros** que votaron antes y después de 2005, y de cuánto se supone que cambiaron.
- **idealstan supone que cambiaron poco y fija la escala solo con dos anclas** que recién votan desde 2010. Resultado: antes de 2006 usa una unidad más chica y la dirección al revés, y la dispersión "salta".
- **Martin y Quinn mantiene la dispersión parecida entre años.** Resultado: no hay salto.

Para el paper, significa que su Figura 3 y su Tabla 2 son tan confiables como el supuesto con que idealstan conecta las épocas, y ese supuesto no se puede comprobar con estos datos.

### 7.7 ¿De qué depende el salto? Pruebas de sensibilidad

La sección anterior deja dos sospechas abiertas: que Martin y Quinn **esconda** un salto real por suponer que los ministros cambian poco, o que idealstan lo **invente** por la forma en que fija su escala. Aquí se ponen a prueba las dos, más otras dos explicaciones posibles: que el salto venga de que la reforma también cambió el **tipo de causas** que llegan al TC, o de **cuántos años** se usan para estimar. Los scripts están en `modelo/robustez_metodos/` (sección 10).

En todas las pruebas, la medida es la misma: la dispersión media por año en 2006–2016 dividida por la de 1990–2005 (el período del paper, en las dos bases). Un valor sobre 1 es un salto. Como se calcula siempre igual, la versión de base de cada método puede diferir un poco de la tabla de la sección 7.5.

**Prueba 1. Martin y Quinn con más libertad.** Si la varianza fija del paseo aleatorio (0,1) suaviza un salto real, al aumentarla el salto debería aparecer.

| Martin y Quinn | Base del paper | Base nueva |
|---|---|---|
| emIRT, varianza 0,01 (ministros casi quietos) | ×1,89 | ×1,78 |
| emIRT, varianza 0,05 | ×1,26 | ×0,95 |
| emIRT, varianza 0,1 (la de este documento) | ×1,03 | ×0,77 |
| emIRT, varianza 0,5 | ×0,66 | ×0,47 |
| emIRT, varianza 1 | ×0,56 | ×0,38 |
| emIRT, varianza 5 | ×0,37 | ×0,24 |
| MCMCpack, varianza 0,1 | ×0,91 (probabilidad de que suba: 0,22) | — |
| MCMCpack, varianza 1 | ×0,73 (0,01) | — |
| MCMCpack, varianza estimada para cada ministro, como en idealstan | ×0,59 (0,01) | — |

- **Con más libertad, el salto no aparece: se achica.** Las posiciones de antes de 2006, con pocos datos, se dispersan más cuando se les permite moverse.
- **El salto solo aparece si se supone que los ministros casi no cambian** (varianza 0,01).
- Cuando MCMCpack estima la varianza de cada ministro, la mediana es 0,3 (de 0,08 a 4,6): más que el 0,1 que se usa por defecto.
- **La sospecha de que Martin y Quinn esconde un salto real no se confirma.**

**Prueba 2. idealstan con otros supuestos.** Se cambian sus dos supuestos más importantes: cuánto se mueve cada ministro (la previa de la varianza del paseo) y el tope a la discriminación de cada fallo, que en la versión 1.0 del paquete va entre −1 y 1. Sin covariable, con los mismos datos que Martin y Quinn.

| idealstan | Base del paper | Base nueva |
|---|---|---|
| Ministros casi quietos (varianza media 10 veces menor) | ×2,08 | ×3,95 |
| Como lo usa el paper | ×1,81 | ×3,34 |
| Ministros con mucha libertad (varianza media 10 veces mayor) | ×1,28 | ×2,08 |
| Discriminación sin tope (entre −5 y 5) | ×1,71 | ×2,25 |

- **El patrón es el mismo que con Martin y Quinn:** cuanto más quietos se supone a los ministros, más grande el salto.
- **En la base nueva, el tope a la discriminación pesa.** Sin él, el salto baja de ×3,3 a ×2,2, y la regla de idealstan se estira menos después de 2006: la pendiente frente a emIRT baja de 8,4 a 5,8. Es lo esperable si su escala crece con la cantidad de información. Con miles de inaplicabilidades, los votos se vuelven muy predecibles; si cada fallo no puede discriminar más, el modelo solo puede ajustarlos alejando a los ministros. En la base del paper, el tope casi no cambia el resultado.
- **Ninguna variante acerca idealstan a Martin y Quinn.** En todas, el salto sigue sobre ×1,2 y la orientación antes de 2006 sigue al revés (correlación con emIRT de −0,64 a −0,84).
- Convergencia: la variante "casi quietos" en la base nueva tuvo un 4 % de transiciones divergentes; el resto no tuvo avisos.

**Prueba 3. Solo causas del mismo tipo antes y después.** La reforma pasó las inaplicabilidades de la Corte Suprema al TC. Desde 2006 son el 98 % de los fallos (series agrupadas), y antes de 2006 no existían. Comparar la ideología antes y después mezcla tipos de causa distintos. Aquí se estima la ideología **solo con las causas que existen en ambas épocas**: control preventivo de leyes, requerimientos parlamentarios, decretos y otras. Base nueva; quedan 87 fallos con disidencia (56 antes de 2006 y 31 después), así que se pide un mínimo de 5 votos por ministro.

| Solo causas comparables | Después / antes | Validación (correlación con "nombrado por la derecha", como en la sección 7.6): antes de 2006 / desde 2006 |
|---|---|---|
| emIRT | ×2,24 | −0,46 / 0,58 |
| MCMCpack (Geweke 6 %) | ×0,93 | −0,53 / 0,55 |
| idealstan | ×1,03 | +0,53 / 0,68 |

Con tan pocos fallos después de 2006 (11 de ellos en 2007), **esta prueba no permite concluir**: los tres métodos discrepan entre sí. Destaca, eso sí, que **sin las inaplicabilidades el salto de idealstan desaparece**, lo que es coherente con la prueba 2.

**Prueba 4. ¿Importa cuántos años se usan? Ventanas alrededor de 2005.** Un IRT dinámico estima todos los años juntos. Si la ventana es muy amplia, años lejanos a la reforma (por ejemplo, la ola de inaplicabilidades de 2015–2020) podrían influir en cómo se fija la escala justo en 2005, y con ello atenuar o inflar el salto. La prueba, propuesta por Aníbal Olivera en el curso, consiste en estimar la ideología **solo con los votos de la ventana 2005 − k a 2005 + k**, para k = 2, 3, …, y en cada ventana comparar la dispersión de los años desde 2006 con la de los años hasta 2005.

*Por qué estas ventanas y no otras.* Las ventanas no se eligen una a una, sino que se recorren todas, desde la más corta (2003–2007) hasta la base completa. Así el resultado no depende de haber elegido una ventana favorable. Entre ellas, la ventana más fácil de justificar en teoría es **2000–2009 (k = 4 o 5)**:

- **El mismo gobierno a ambos lados de la reforma.** Cubre los gobiernos de Lagos (2000–2006) y de Bachelet (2006–2010), ambos de la Concertación. Si cambiara la coalición que nombra justo en 2005, un cambio en el Tribunal podría deberse a la coalición y no a la reforma.
- **Termina antes de otros cambios grandes:** el primer gobierno de Piñera (2010) y sus nombramientos, la ola de inaplicabilidades en serie (2015–2020) y el proceso constituyente (2019–2023).
- **Deja fuera los primeros años de la transición**, cuando el Tribunal seguía integrado por ministros nombrados durante el régimen militar.

*Detalles de la estimación.* Las anclas de este documento (Aróstica y García Pino) recién votan desde 2010–2011, fuera de las ventanas cortas. Aquí se usan dos ministros que están en todas las ventanas: **Valenzuela Somarriva** (nombrado por la derecha; vota hasta 2006) y **Colombo Campbell** (nombrado por la izquierda; vota de 1998 a 2010). Como antes de 2006 hay muy pocos fallos con disidencia, se pide un mínimo de 3 votos por ministro (10 en el resto del documento). MCMCpack se corrió con una cadena por ventana, e idealstan solo hasta 2005 ± 8 en la base nueva, porque las ventanas más amplias incluyen miles de inaplicabilidades y tardan horas.

Un dato ayuda a entender todo lo anterior: **casi ningún ministro vota antes y después de la reforma.** En la base nueva, solo Colombo vota bastante en ambos lados (de 2 a 4 fallos con disidencia por año antes de 2006 y decenas después); Cea vota algunos, y Valenzuela y Marín, uno cada uno después de 2005. Toda la conexión de la escala entre épocas descansa en esos pocos ministros. Por eso cada método puede conectarla de manera distinta.

| Dispersión después / antes de 2006 | Fallos con disidencia antes / después | emIRT | MCMCpack | idealstan |
|---|---|---|---|---|
| **Base del paper** | | | | |
| 2003–2007 (k = 2) | 9 / 51 | ×0,59 | ×1,18 | ×2,32 |
| 2002–2008 (k = 3) | 10 / 67 | ×0,47 | ×1,02 | ×1,74 |
| **2001–2009 (k = 4)** | 14 / 69 | **×0,58** | **×1,06** | **×2,02** |
| **2000–2010 (k = 5)** | 16 / 69 | **×0,53** | **×0,99** | **×1,78** |
| 1997–2013 (k = 8) | 22 / 179 | ×0,57 | ×0,94 | ×2,19 |
| 1994–2016 (k = 11) | 41 / 249 | ×0,83 | ×0,94 | ×2,39 |
| **Base nueva** | | | | |
| 2003–2007 (k = 2) | 8 / 46 | ×0,56 | ×1,24 | ×2,74 |
| 2002–2008 (k = 3) | 9 / 72 | ×0,47 | ×1,32 | ×2,88 |
| **2001–2009 (k = 4)** | 13 / 100 | **×0,51** | **×1,37** | **×2,99** |
| **2000–2010 (k = 5)** | 18 / 125 | **×0,58** | **×1,38** | **×2,91** |
| 1997–2013 (k = 8) | 28 / 224 | ×0,66 | ×1,02 | ×2,18 |
| 1994–2016 (k = 11) | 47 / 318 | ×0,93 | — | — |
| 1990–2026 (completa) | 58 / 3.125 | ×1,06 | — | — |

![Figura 13](figuras/fig13_ventanas_razon.png)

**Figura 13.** Dispersión de los años desde 2006 dividida por la de los años hasta 2005, según el ancho de la ventana (escala logarítmica). Sobre la línea punteada, la dispersión sube con la reforma; bajo ella, baja. La franja gris es la ventana preferida, 2000–2009.

![Figura 14](figuras/fig14_ventanas_dispersion_anual.png)

**Figura 14.** Dispersión de cada año en cuatro ventanas de la base del paper, dividida por la dispersión media de los años anteriores a 2006 en la misma ventana (1 = igual que antes de la reforma). Es la figura de dispersión anual (Figura 7) repetida con distintas ventanas.

- **El ancho de la ventana no cambia la conclusión.** En todas las ventanas, idealstan encuentra un salto (×1,7 a ×3,0), Martin y Quinn con MCMCpack no encuentra uno claro (×0,9 a ×1,4) y emIRT encuentra que la dispersión baja o no cambia (×0,5 a ×1,1). En la ventana preferida (2000–2009) se repite el mismo orden.
- **La Figura 14 muestra de dónde viene la diferencia.** Con idealstan, la dispersión salta justo en 2006 en todas las ventanas, incluso en la de 2003–2007. Con MCMCpack queda cerca de 1, y con emIRT baja.
- **Con emIRT, la razón sube al ampliar la ventana** (de ×0,5 en las ventanas cortas a cerca de ×1,0 en las más amplias de la base nueva). Es lo contrario de la sospecha: la ventana amplia no esconde un salto, y la corta tampoco lo muestra.
- **Cuidado con las ventanas cortas.** Antes de 2006 tienen entre 8 y 18 fallos con disidencia. Además, la escala que estiman se relaciona poco con el lado político de quien nombró a cada ministro: la correlación va de −0,5 a +0,7 según la ventana y el método. Las cadenas de MCMCpack no convergieron del todo en varias ventanas (Geweke de 2 % a 39 %, con una sola cadena), y una ventana de idealstan (base del paper, k = 8) tuvo un 5 % de transiciones divergentes. Los valores sobre ×1,3 de MCMCpack en la base nueva vienen justamente de esas ventanas con poca convergencia.

**Qué significa.** Ninguna de las dos sospechas se confirma del todo. Martin y Quinn no esconde un salto: con más libertad, el salto tampoco aparece. Y el salto de idealstan no es robusto a sus propios supuestos: su tamaño va de ×1,3 a ×4,0 y desaparece sin las inaplicabilidades. Tampoco es cuestión de cuántos años se usan: la diferencia entre métodos aparece igual en todas las ventanas, incluida la que mejor se justifica en teoría (2000–2009). Los dos métodos coinciden en una cosa:

- **si se supone que los ministros casi no cambian**, el cambio de 2005 se atribuye a que los nuevos ministros llegan más lejos, y la dispersión salta;
- **si se les deja cambiar**, los ministros que cruzan la reforma absorben ese cambio, y la dispersión no salta.

Los datos de antes de 2006 no permiten decidir cuál supuesto es el correcto. Por eso **la dispersión estimada no es una buena prueba de la pregunta del paper**.

Para el paper, esto significa que el salto de su Figura 3 no es un error de cálculo: es real **dado el supuesto** de idealstan. Pero no es el único resultado razonable con esos datos, y otro supuesto igual de defendible da lo contrario. Si el paper quiere mantener la dispersión como evidencia, tiene que mostrar que el resultado resiste otros estimadores, o explicar por qué el supuesto de idealstan es el correcto. La sección siguiente propone una medida que no necesita ese supuesto.

### 7.8 Una medida sin escala: quién discrepa con quién

Cualquier modelo de puntos ideales tiene que conectar su escala entre épocas, y la sección anterior muestra que esa conexión decide el resultado. Esta medida no tiene escala:

- En cada fallo, para cada **par de ministros** que votan, se mira si votan distinto.
- Cada par se clasifica según el **lado político de quien nombró** a cada uno: **mismo lado** (los dos nombrados por la derecha, o los dos por la izquierda) o **lado cruzado**. Es la misma clasificación que valida la escala en la sección 7.6: presidentes por coalición y Congreso por el partido que impulsó al ministro. Los nombrados por la Corte Suprema y el Cosena no tienen lado.
- Si la reforma trajo las líneas políticas al Tribunal, la **brecha** entre el desacuerdo de los pares cruzados y el de los pares del mismo lado debería crecer después de 2005.

Se estima *desacuerdo = cruzado + después + cruzado × después*, con errores estándar agrupados por fallo. Script: `modelo/robustez_metodos/prueba5_sin_modelo.R`.

**Cuánto se discrepa.** El desacuerdo crece mucho después de 2005, también en las causas que existen en ambas épocas (series agrupadas):

| | % de fallos con disidencia, 1990–2005 | Desde 2006 | % de votos disidentes, 1990–2005 | Desde 2006 |
|---|---|---|---|---|
| Base del paper (hasta 2016) | 15 % | 34 % | 4,1 % | 8,6 % |
| Base nueva | 19 % | 81 % | 4,6 % | 24,9 % |
| Base nueva, sin inaplicabilidades | 19 % | 60 % | 4,6 % | 15,9 % |

**Quién discrepa con quién.**

![Figura 15](figuras/fig15_desacuerdo_pares.png)

**Figura 15.** Porcentaje de votos en que dos ministros votan distinto, en los fallos con disidencia, según si quienes los nombraron son del mismo lado político o de lados distintos.

| Brecha: desacuerdo de pares cruzados menos pares del mismo lado (puntos) | Antes de 2006 | Cambio desde 2006 | p del cambio |
|---|---|---|---|
| Base del paper, todos los fallos | +1,2 | **+7,6** | 0,002 |
| Base del paper, fallos con disidencia | −0,5 | **+20,4** | 0,05 |
| Base nueva, todos los fallos | +0,9 | **+23,9** | < 0,001 |
| Base nueva, fallos con disidencia | −3,2 | **+33,8** | < 0,001 |
| Base nueva sin inaplicabilidades, todos los fallos | +1,0 | **+10,6** | 0,03 |
| Base nueva sin inaplicabilidades, fallos con disidencia | −2,6 | **+20,0** | 0,09 |

- **Antes de 2006, el lado de quien nombró no predice el desacuerdo.** La brecha es de −3 a +1 punto.
- **Desde 2006 lo predice, y mucho.** Lo que cambia es que los pares del mismo lado votan juntos: en los fallos con disidencia, su desacuerdo baja de 59 % a 35 % en la base del paper y de 54 % a 30 % en la nueva. Los pares cruzados siguen discrepando en más de la mitad de los votos.
- **No es solo el nuevo tipo de causas:** la brecha también crece sin las inaplicabilidades, aunque con menos precisión.

**Por tipo de nominador** (lo que mide la Tabla 2 del paper), no hay un patrón que se repita. En los fallos con disidencia de la base del paper, el desacuerdo baja en todos los tipos de par: entre nombrados por políticos, de 61 % a 46 %; entre un político y uno de la Corte Suprema, de 49 % a 43 %; entre nombrados por la Corte Suprema, de 42 % a 37 %. En la base nueva, en cambio, el desacuerdo entre nombrados por la Corte Suprema sube de 33 % a 59 %. Es decir, **el Tribunal se ordenó por lado político, no por quién tiene el cupo**.

**Límites de esta medida:**

- antes de 2006 solo 8 ministros tienen lado conocido (5 de derecha y 3 de izquierda), y en los fallos con disidencia hay pocos pares de ellos (125 en la base del paper y 132 en la nueva);
- el lado es el de quien nombró al ministro, no su ideología;
- mide **alineamiento** (votar en bloque), no **distancia** en una escala.

**Qué significa.** Un ejemplo ayuda a leer la Figura 15. Antes de 2006, si se tomaban dos ministros al azar en un fallo con disidencia, discrepaban en algo más de la mitad de sus votos, y daba lo mismo si quienes los nombraron eran del mismo lado político o no. Desde 2006, dos ministros nombrados por el mismo lado discrepan en uno de cada tres votos, y dos nombrados por lados distintos, en más de la mitad. Es decir, **el Tribunal empezó a votar en bloques que siguen la línea política de quien nombra.**

Para el paper, esto significa tres cosas:

- **Es la evidencia más directa a favor de su tesis central:** la reforma coincide con la entrada de las líneas políticas al Tribunal. Y no depende de ningún estimador, así que no tiene el problema de las secciones 7.5 a 7.7.
- **Explica por qué los métodos fallan antes de 2006.** Ningún método lograba ordenar a los ministros de esa época según el lado de quien los nombró (sección 7.6), porque su desacuerdo no seguía esa línea: no había un eje izquierda-derecha que encontrar.
- **Cambia qué se entiende por polarización.** Lo que muestran los datos no es que los ministros se separaron más en una escala (la Figura 3 del paper), sino que el desacuerdo, que además aumentó mucho, pasó a ordenarse según el lado político. Es más preciso llamarlo **alineamiento** o **votación en bloques**. Tampoco son solo los nombrados por políticos los que cambian: el Tribunal entero se ordenó por lado.

No prueba que la reforma lo haya **causado**: en 2006 también cambiaron el tipo de causas y la composición del Tribunal. Pero el patrón aparece también en las causas que existen en ambas épocas, lo que descarta que sea solo efecto de las inaplicabilidades.

### 7.9 P1. La reforma y la distancia al mediano (la prueba del paper)

Distancia de cada ministro al mediano del año de su nombramiento. El coeficiente $d$ es la diferencias en diferencias: cuánto más se alejan los nombrados por políticos después de 2005, comparados con los de la Corte Suprema. Los valores de $d$ no se comparan entre métodos (unidades distintas); importan el signo y la significancia.

| Método | Base del paper | Base nueva |
|---|---|---|
| emIRT (sin incertidumbre) | +0,44 (p = 0,47) | −0,15 (p = 0,80) |
| MCMCpack (Rubin) | −0,12 (p = 0,86) | −0,11 (p = 0,85) |
| idealstan, mismos datos, sin covariable (Rubin) | +0,92 (p = 0,74) | +1,13 (p = 0,74) |
| idealstan, con covariable (Rubin) | réplica fiel: +1,95 (p = 0,34) | +0,87 (p = 0,79) |

Detalle de emIRT por grupo (distancia media):

| | Políticos antes | Políticos después | Corte Suprema antes | Corte Suprema después |
|---|---|---|---|---|
| Base nueva | 0,91 | 0,74 | 0,59 | 0,57 |
| Base del paper | 0,68 | 1,01 | 0,63 | 0,52 |

![Figura 8](figuras/fig8_reforma_grupos.png)

**Qué significa.** Esta es la prueba que el paper describe en su ecuación 4: si, después de la reforma, los nombrados por políticos llegan más lejos del centro que los nombrados por la Corte Suprema, comparado con lo que pasaba antes. El resultado:

- con idealstan el signo va en la dirección del paper, en las dos bases, pero nunca es significativo;
- con Martin y Quinn el signo es negativo (los nombrados por políticos se acercan al centro), salvo con emIRT en la base del paper, y tampoco es significativo.

Hay que leerlo con cuidado. La prueba usa una observación por ministro, y hay entre 4 y 19 ministros por grupo, así que tiene muy poco poder: aun si la reforma hubiera tenido un efecto moderado, sería difícil detectarlo. Además, la Proposición 3 muestra que la prueba puede dar cero aunque el Tribunal sí se haya polarizado. Por eso, el resultado **no prueba que la reforma no tuvo efecto**: dice que esta prueba no alcanza para afirmarlo. Para el paper, significa que su afirmación de que el efecto aparece "solo después de la reforma" no tiene respaldo estadístico.

### 7.10 P2. La reforma y la disidencia

Esta prueba no usa la ideología estimada, así que no depende del método. La sección 7.8 mide, además, quién discrepa con quién.

| Disidencia media por ministro-año | Políticos antes | Políticos después | Corte Suprema antes | Corte Suprema después | Diferencias en diferencias |
|---|---|---|---|---|---|
| Base nueva | 5,2 % | 20,8 % | 3,3 % | 20,7 % | −2,9 puntos (p = 0,39) |
| Base del paper | 4,3 % | 10,3 % | 3,6 % | 7,3 % | +2,0 puntos (p = 0,24) |

**Qué significa.** Después de 2005, todos los ministros disienten mucho más: los nombrados por políticos y los nombrados por la Corte Suprema por igual. La pregunta de esta prueba es si los nombrados por políticos aumentaron **más** que el resto. La respuesta depende de la base: en la del paper aumentan un poco más (+2,0 puntos) y en la nueva un poco menos (−2,9 puntos), y en ninguna la diferencia es significativa.

Para el paper, significa que el aumento de la disidencia no es algo que traigan los nombrados por políticos: es de todo el Tribunal. Calza con la sección 7.8, donde el Tribunal entero se ordena por lado político, no por tipo de nominador. Parte del aumento puede deberse también al cambio en el tipo de causas: las inaplicabilidades, que llegan desde 2006, dividen más al Tribunal.

### 7.11 P3. ¿Quién nombra o la carrera? Pardow y Verdugo

![Figura 9](figuras/fig9_enroque_carrera.png)

**El enroque existe.** Los jueces de carrera pasan de cerca del 43 % antes de 2005 a casi ninguno después. Coincide con la reforma, así que se separa ministro por ministro:

$$\text{resultado} = b_1\,\text{académico} + b_2\,\text{político} + \text{año} + e$$

| Resultado | Base | Académico ($b_1$) | Nombrado por políticos ($b_2$) |
|---|---|---|---|
| Disidencia | paper | −0,008 (p = 0,58) | **+0,023 (p = 0,02)** |
| | nueva | **+0,044 (p = 0,046)** | −0,011 (p = 0,64) |
| "Activismo" (votar por acoger más que el resto) | paper | −0,061 (p = 0,51) | **+0,181 (p = 0,03)** |
| | nueva | **−0,183 (p = 0,03)** | +0,103 (p = 0,26) |
| Distancia al mediano (emIRT) | paper | +0,14 (p = 0,78) | +0,23 (p = 0,57) |
| | nueva | +0,42 (p = 0,34) | +0,02 (p = 0,96) |

**Qué significa.** La pregunta es cuál de las dos explicaciones de la reforma pesa más: quién nombra al ministro (el paper) o qué carrera tiene (Pardow y Verdugo). Como las dos cambiaron al mismo tiempo, se ponen juntas en la misma regresión, ministro por ministro:

- **En la base del paper**, lo que predice disidencia y activismo es quién nombró al ministro: los nombrados por políticos disienten más y votan más por acoger. La carrera no importa.
- **En la base nueva**, los académicos disienten más, pero votan **menos** por acoger, no más; quién nombró no importa.
- **La afirmación específica de Pardow y Verdugo** (que los académicos hicieron al Tribunal más activo frente a la ley) **no se sostiene en ninguna de las dos bases**: en ninguna los académicos votan más por acoger.

Para el paper, significa que la explicación alternativa más conocida no lo desplaza. Pero tampoco hay un resultado firme a su favor: que pese más quién nombra o la carrera depende de la base.

### 7.12 P4. El horizonte del mandato (la reputación)

Se usa la ideología **año a año**, con efectos fijos de ministro y de año. El coeficiente es "años que faltan × político": negativo significa que los nombrados por políticos se alejan del mediano al acercarse el fin del mandato, comparados con los de la Corte Suprema.

| | Disidencia | Distancia al mediano |
|---|---|---|
| Base nueva, después de 2005 (emIRT) | −0,006 (p = 0,70) | −0,039 (p = 0,47) |
| Base nueva, antes de 2005 / cambio después (emIRT) | +0,011 / −0,018 (p = 0,34) | +0,086 / −0,125 (p = 0,25) |
| Base nueva, después de 2005 (MCMCpack, Rubin) | — | +0,014 (p = 0,76) |
| Base del paper, después de 2005 (emIRT) | −0,008 (p = 0,48) | −0,037 (p = 0,58) |
| Base del paper, antes / cambio después (emIRT) | +0,006 / −0,014 (p = 0,24) | −0,040 / +0,002 (p = 0,98) |
| Base del paper, después de 2005 (MCMCpack, Rubin) | — | −0,076 (p = 0,31) |

**Robustez (base nueva, distancia, desde 2006, emIRT).** Cada fila usa otra varianza del paseo aleatorio ($\omega^2$, cuánto puede cambiar un ministro de un año a otro); las columnas usan todos los años desde 2006, excluyen los años de las series (2015–2020) o pesan cada ministro-año por su número de votos:

| $\omega^2$ | Todo 2006+ | Sin 2015–2020 | Ponderado por votos |
|---|---|---|---|
| 0,05 | −0,010 (p = 0,86) | −0,064 (p = 0,49) | −0,076 (p = 0,35) |
| 0,10 | −0,010 (p = 0,85) | −0,069 (p = 0,47) | −0,069 (p = 0,35) |
| 0,20 | −0,010 (p = 0,84) | −0,071 (p = 0,46) | −0,061 (p = 0,36) |

La tabla de robustez (`robustez_horizonte.R`) usa todos los ministro-año que estima el IRT; la tabla anterior, solo los que tienen al menos 10 votos ese año. Por eso su columna "Todo 2006+" no coincide exactamente con la fila de emIRT de la tabla anterior.

**Prueba placebo.** Al asignar al azar quién es "nombrado por político", el 40 % de las veces sale un efecto igual o mayor.

**Sin agrupar las series.** Con los datos actuales, el efecto tampoco aparece sin agrupar: −0,054 (p = 0,44) en la tabla principal y −0,028 (p = 0,67) en la de robustez.

**Qué significa.** **No hay evidencia de efecto de horizonte.** Si el mecanismo reputacional del paper fuera el que opera, los nombrados por políticos deberían alejarse del centro (o disentir más) a medida que se acerca el fin de su mandato, comparados con los nombrados por la Corte Suprema (Proposición 6). El signo suele ir en esa dirección (con MCMCpack en la base nueva, no), pero el efecto es chico y no significativo en ninguna versión: con emIRT o MCMCpack, en las dos bases, con distintas varianzas, sin los años de series y agrupando o no las series. La prueba placebo confirma que un efecto de ese tamaño aparece por azar el 40 % de las veces.

Una versión anterior de este documento sí lo encontraba (−0,13, p = 0,013), con la lectura antigua de disidencias y sin agrupar series. Era frágil: dependía de unos pocos votos.

Para el paper, significa que su explicación, que los ministros cuidan su reputación ante el sector que los nombró, **no tiene apoyo directo en los datos**. No queda descartada: puede que la reputación pese durante todo el mandato y no solo al final, y esta prueba no lo detectaría. Pero el paper la presenta como el mecanismo, y por ahora es una hipótesis.

---

## 8. Balance

1. **La réplica del paper funciona, así que las diferencias no vienen de nuestros datos ni de nuestro código.** Con su base, su método (idealstan con la covariable) y sus criterios se reproducen la validación (0,57 contra 0,56), el salto de la dispersión después de 2005 y sus Tablas 2 y 3, con los mismos signos y la misma significancia.
2. **El salto de la dispersión depende del estimador y de sus supuestos.** Con los mismos datos, los dos estimadores de Martin y Quinn no encuentran aumento de la dispersión en 2005, en ninguna de las dos bases, y la Tabla 2 cambia de signo. Los métodos coinciden dentro de cada año; difieren en cómo conectan las épocas. Las pruebas de sensibilidad muestran por qué: en los dos métodos, el salto crece cuanto menos se deja cambiar a los ministros. Con más libertad, Martin y Quinn tampoco encuentra el salto. Con otros supuestos, el salto de idealstan va de ×1,3 a ×4,0, y desaparece si se quitan las inaplicabilidades. El número de años usados no cambia nada: la diferencia entre métodos se repite en todas las ventanas alrededor de 2005. Además, casi ningún ministro vota antes y después de la reforma, así que la conexión entre épocas descansa en muy pocas personas. Los datos de antes de 2006 son demasiado escasos para decidir qué supuesto es el correcto.
3. **Sin modelo de ideología, el Tribunal sí cambió en 2005.** Desde la reforma, los ministros votan en bloques según el lado político de quien los nombró: los pares del mismo lado discrepan mucho menos que los de lados distintos. Antes de 2006 esa diferencia no existía. Pasa en las dos bases y también en las causas que existen antes y después de la reforma. Es la mejor evidencia a favor de la tesis central del paper, aunque mide alineamiento y no distancia.
4. **Lo que se sostiene en parte:** los nombrados por el Ejecutivo quedan más lejos del mediano que el resto (Tabla 3 del paper). En la base del paper se cumple con cualquier método, con significancia débil con Martin y Quinn; en la base nueva, solo con Martin y Quinn y sin significancia (p = 0,12). Con idealstan en la base nueva, los más lejanos son los nombrados por el Legislativo, aunque tampoco es significativo.
5. **Que la distancia de los nombrados por políticos crezca después de la reforma (la interacción de la ecuación 4) no es significativo** con ningún método ni base al considerar que las posiciones son estimadas (reglas de Rubin). Con idealstan el signo coincide con el paper; con Martin y Quinn es casi siempre negativo. Tampoco el desacuerdo entre pares muestra que los nombrados por políticos sean los que más cambian: el Tribunal se ordenó por lado político, no por tipo de nominador.
6. **No hay apoyo para el mecanismo reputacional.** El efecto de horizonte es chico y no significativo con emIRT y con MCMCpack, se agrupen o no las series.
7. **Pardow y Verdugo:** el enroque existe, pero los académicos no resultan más activistas.
8. **Lo que sí se puede decir:** después de 2006 la ideología estimada es una escala izquierda-derecha razonable con cualquier método, y el Tribunal vota por líneas políticas. Antes de 2006, ni los votos ni las escalas estimadas se ordenan según el lado político de quien nombró. Medida como **dispersión** en una escala, la comparación con el tribunal anterior a la reforma no tiene una respuesta que no dependa del método. Medida como **alineamiento**, sí la tiene: la reforma coincide con el paso a un tribunal que vota en bloques políticos.
9. **Por qué cambió respecto de versiones anteriores de este documento:**
   - con un modelo estático, la base del paper mostraba un salto en 2005 (las pruebas de la sección 7.7 explican por qué: un modelo estático supone que los ministros no cambian);
   - con la lectura antigua de disidencias faltaba información anterior a 2006;
   - con esa lectura antigua y sin agrupar las series, aparecía un efecto de horizonte;
   - el buscador fechaba mal 3 fallos (sección 7.1), lo que ponía a ministros en años en que no estaban en el Tribunal.

   Ninguna de estas cosas era un patrón de los datos: venían del método o de errores de lectura y fecha, ya corregidos.

### Qué cambiaría en el paper

Las propuestas van de la más importante a la menos importante. Cada una dice qué cambiar, por qué y cómo.

1. **Cambiar la evidencia principal por el desacuerdo entre pares.**
   - *Qué:* mostrar que, desde 2006, los ministros nombrados por el mismo lado político votan juntos y los de lados distintos no, mientras que antes de 2006 el lado no importaba (sección 7.8, Figura 15).
   - *Por qué:* es la única evidencia del documento que no depende de cómo se estima la ideología, y apoya la tesis central del paper en las dos bases.
   - *Cómo:* la regresión de pares de la sección 6, con errores estándar agrupados por fallo; idealmente, también por ministro y controlando por quiénes integran el Tribunal en cada fallo.
2. **Hablar de alineamiento, no de dispersión.**
   - *Qué:* describir el cambio como el paso a un Tribunal que vota en bloques según el lado político, no como ministros más separados en una escala.
   - *Por qué:* es lo que muestran los datos sin supuestos. La separación en una escala depende del estimador (secciones 7.5 a 7.7), y antes de 2006 no hay una escala izquierda-derecha que comparar.
3. **Si se mantiene la dispersión, mostrar que resiste otros estimadores, o explicar por qué no.**
   - *Qué:* presentar la Figura 3 con idealstan y con Martin y Quinn, y con varias ventanas de años (Figuras 13 y 14).
   - *Por qué:* con los mismos datos, los dos métodos dan resultados opuestos. Un lector que use el estimador estándar para cortes no va a reproducir el resultado.
   - *Cómo:* explicar que muy pocos ministros votan antes y después de la reforma, que de ellos depende conectar las épocas, y qué supuesto hace cada método para conectarlas.
4. **Controlar por el cambio en el tipo de causas.**
   - *Qué:* separar las inaplicabilidades del resto, o repetir los resultados solo con las causas que existen antes y después de 2005.
   - *Por qué:* la reforma no solo cambió quién nombra: también trajo las inaplicabilidades, que desde 2006 son casi todos los fallos. Más disidencia o más dispersión pueden venir de causas más divisivas y no de ministros distintos.
5. **Corregir la inferencia.**
   - *Errores estándar:* considerar que las posiciones son estimaciones (reglas de Rubin) y que el mismo ministro aparece en muchos años. Con eso, la Tabla 2 pasa de p < 0,001 a p = 0,04 en la réplica, y deja de ser significativa con los mismos datos que Martin y Quinn.
   - *Interacción:* para afirmar que el efecto del Ejecutivo aparece "solo después de la reforma", estimar la interacción Ejecutivo × reforma. La Tabla 3 no la incluye, y al estimarla no es significativa.
   - *Covariable:* no incluir "quién lo nombró" dentro del modelo que estima la ideología. Si después se prueba el efecto de quién lo nombró sobre esa ideología, parte del resultado puede venir de haberla puesto adentro (en la réplica, la Tabla 3 es significativa con la covariable y no sin ella).
6. **Probar el mecanismo reputacional, o presentarlo como hipótesis.**
   - *Qué:* el paper explica el cambio por la reputación de los ministros ante su sector, pero no lo prueba. La prueba más directa es el horizonte del mandato (P4), y no encuentra efecto.
   - *Cómo:* presentarlo como una explicación posible, junto con otras: la selección de ministros más partidistas (etapa 1 del modelo), el cambio de causas y el enroque de jueces de carrera por académicos.
7. **Actualizar los datos y publicar el código.**
   - *Qué:* usar la base nueva, armada desde fuentes oficiales del TC y que llega hasta 2026, y publicar el código de la estimación.
   - *Por qué:* permite ver si el patrón se mantiene con dos décadas de Tribunal reformado, y que otros puedan revisar las decisiones de estimación, que son justamente las que deciden el resultado.

### Siguientes pasos posibles

- **Pedir a los autores el código original** de la estimación con idealstan (unidad de tiempo, anclas, previas, cómo entra la covariable). Es la forma más directa de confirmar que la diferencia es de identificación y no de implementación.
- **Desarrollar la medida de pares** (sección 7.8): por ministro, controlando por quiénes integran el Tribunal en cada fallo y con inferencia por permutación del lado político.
- **Dar lado político a más ministros anteriores a 2006** (los nombrados por la Corte Suprema y el Cosena no lo tienen), para tener más pares antes de la reforma.
- **Más información antes de 2006:** incluir las prevenciones o las votaciones de fallos sin disidencia que tengan votos separados.

---

## 9. Supuestos y límites

- **Pocos ministros:** 29 a 46 con datos suficientes por base, y de 4 a 19 por grupo en las comparaciones antes y después. Poco poder estadístico.
- **Muchas pruebas:** se hicieron muchas, así que algún resultado significativo puede ser casualidad. Por eso se agregó la prueba placebo.
- **Antes de 2005 hay pocos fallos con disidencia por año** (2 a 10), tanto en la base nueva como en la del paper. Ese problema ya lo tenía el paper, y es la razón de que los métodos discrepen.
- **Escala entre épocas:** ningún método puede comprobar que la unidad de medida sea la misma antes y después de 2005 (secciones 7.6 y 7.7).
- **Ventanas cortas (sección 7.7):** usan otras anclas (Valenzuela y Colombo), un mínimo de 3 votos por ministro y muy pocos fallos antes de 2006; sus escalas se relacionan poco con el lado político, y MCMCpack se corrió con una cadena que no siempre convergió.
- **Lado político antes de 2006:** solo 8 ministros de esa época tienen lado conocido, así que la medida de pares (sección 7.8) descansa en pocos pares antes de la reforma.
- **Pruebas de sensibilidad:** las variantes de MCMCpack de la sección 7.7 se corrieron con una cadena, y las de varianza 1 y varianza estimada no convergieron del todo (Geweke 26 % y 29 %). La variante de idealstan con ministros casi quietos tuvo un 4 % de transiciones divergentes en la base nueva. Sirven para ver la dirección del efecto, no como estimaciones finales.
- **MCMCpack en la base nueva converge solo con las anclas fijas en ±1** (sección 7.3), y converge bien solo desde 2006. Antes de 2006 y desde 2023 la convergencia es parcial (16 % y 12 % de los parámetros con R-hat > 1,1). Fijar las anclas en ±1 en vez de solo su signo es una decisión de identificación más.
- **Fechas del buscador del TC:** se descartan 3 fallos con fecha imposible (sección 7.1). La regla solo detecta errores grandes; un fallo fechado uno o dos años antes de lo debido no se detectaría.
- **Disidencias parciales:** cada base las codifica distinto, y eso explica buena parte de los desacuerdos entre bases.
- **Criterio para agrupar series:** exige una votación idéntica. Series con un ministro distinto no se agrupan.
- **Períodos de los ministros nombrados desde 2018:** salen de Wikipedia; hay que verificarlos con el Diario Oficial.
- **Codificación de carrera:** Romero Guzmán aparece como juez de carrera, lo que hay que revisar. La carrera de los nombrados desde 2018 no está registrada.
- **Una dimensión ideológica.** Bloques unitarios y $c$ fijo en la etapa 1.

---

## 10. Archivos y cómo reproducir

Desde RStudio con `TC.Rproj`, después de correr `codigo/1`, `2` y `3`. Todos los scripts se corren desde la carpeta raíz del proyecto, por ejemplo `Rscript modelo/estimar_ideologia.R`.

| Orden | Script | Qué hace | Tiempo |
|---|---|---|---|
| 1 | `modelo/estimar_ideologia.R` | IRT dinámico con emIRT, estático y W-NOMINATE, en las dos bases | ~2,5 min |
| 2 | `modelo/probar_predicciones.R` | Pruebas P1 a P4 y figuras 7 a 9 (emIRT) | ~10 s |
| 3 | `modelo/robustez_horizonte.R` | Robustez y placebo de P4 | ~1,5 min |
| 4 | `modelo/estimar_ideologia_bayes.R paper 5000 20000 10` | MCMCpack, base del paper | ~2 min |
| 4b | `modelo/estimar_ideologia_bayes.R nueva 5000 10000 10 1 fijas` (y `... 2 fijas`) | MCMCpack, base nueva, anclas fijas en ±1 (la versión principal); dos cadenas en paralelo. Parte de las posiciones de emIRT, así que va después del paso 1 | ~12 a 14 h |
| 4c | `modelo/estimar_ideologia_bayes.R nueva 5000 10000 10 1` (y `... 2`) | MCMCpack, base nueva, anclas solo con signo (no converge; sección 7.3) | ~12 a 14 h |
| 5 | `modelo/probar_bayes.R` | Dispersión, P1 y P4 con MCMCpack; R-hat; figura 10 | ~5 min |
| 5b | `modelo/diagnosticar_mcmcpack.R <nueva\|nueva_fijas>` | Dónde y por qué no converge MCMCpack | ~1 min |
| 6 | `modelo/replicar_paper_idealstan.R mcmc` (y `mcmc 500 sin_covariable`) | Réplica fiel del paper con idealstan | 20 a 40 min |
| 7 | `modelo/estimar_idealstan.R <paper\|nueva> [con_covariable\|sin_covariable]` | idealstan con los mismos datos que Martin y Quinn | paper ~6 min; nueva ~3,5 h |
| 8 | `modelo/probar_idealstan.R <mcmc\|mcmc_sincov> <paper\|paperprep\|nuevaprep>` o `modelo/probar_idealstan.R mcmcpack <paper\|nueva_fijas>` | Validación, dispersión, ecuación 4 y Tablas 2 y 3 del paper tal como se publicaron; con `mcmcpack` usa las muestras de Martin y Quinn; figura 11 | ~2 min |
| 9 | `modelo/comparar_metodos.R <paper\|nueva> [mcmcpack\|mcmcpack_fijas\|emirt]` | Comparación año a año entre métodos; figura 12 | ~1 min |
| 10 | `modelo/robustez_metodos/prueba1_varianza_martin_quinn.R` | Martin y Quinn con distintas varianzas del paseo aleatorio (sección 7.7). Usa la salida del paso 1 | ~10 min |
| 11 | `modelo/robustez_metodos/prueba2_idealstan_amarrado.R <paper\|nueva> <tv100\|tv1\|disc>` y luego `modelo/robustez_metodos/resumir_prueba2.R <paper\|nueva>` | idealstan con otros supuestos (sección 7.7). El resumen compara con la estimación del paso 7 | paper 2 a 6 min; nueva 1,2 a 3,5 h |
| 12 | `modelo/robustez_metodos/prueba3_causas_comparables.R` | Ideología solo con las causas que existen antes y después de 2005 (sección 7.7) | ~3 min |
| 13 | `modelo/robustez_metodos/prueba4_ventanas.R <paper\|nueva> <emirt\|mcmcpack\|idealstan> <k1,k2,...>` y luego `modelo/robustez_metodos/resumir_prueba4.R` | Ventanas de años alrededor de 2005; figuras 13 y 14 (sección 7.7). Se pueden correr varias a la vez | emIRT segundos; MCMCpack e idealstan 1 a 4 min por ventana |
| 14 | `modelo/robustez_metodos/prueba5_sin_modelo.R` | Cuánto se discrepa y quién discrepa con quién; figura 15 (sección 7.8) | ~3 min |
| — | `modelo/simular_modelo.R` | Simulación del Anexo A (opcional) | ~2 min |

**Paquetes:**

- `install.packages(c("emIRT", "pscl", "wnominate", "MCMCpack", "coda"))`.
- idealstan necesita además **Rtools 4.5** (Windows) y `cmdstanr`: `install.packages("cmdstanr", repos = c("https://stan-dev.r-universe.dev", getOption("repos")))`, luego `cmdstanr::install_cmdstan()` e `install.packages("idealstan")`.

`modelo/comun.R` y `modelo/robustez_metodos/robustez_comun.R` tienen funciones compartidas y no se corren solos. Para repetir el análisis sin agrupar series, se cambia `AGRUPAR_SERIES <- FALSE`.

**Qué se sube a GitHub:** los scripts, este documento y `modelo/figuras/` (las figuras que muestra el documento). Las carpetas `modelo/resultados/` y `modelo/robustez_metodos/resultados/` no se suben: la crean los scripts, y las estimaciones de idealstan pesan hasta 150 MB cada una, más de lo que acepta GitHub. Al correr un script con otros argumentos aparecen figuras adicionales (por ejemplo, `fig11` para cada versión); el documento muestra solo las principales.

---

## Anexo A. Simulación (ilustrativa)

La simulación (`modelo/simular_modelo.R`) **no aporta evidencia**: sus números salen de supuestos. Sirvió para tres cosas:

1. **Revisar las derivaciones:** detectó un error en una primera versión de la fórmula del paquete.
2. **Ver qué resultados dependen de supuestos:** la diferencias en diferencias del paper solo sale positiva si los presidentes de 1990–2005 nombraban moderados.
3. **Mostrar el problema de la sección 5:** el estimador atribuye a la ideología lo que es reputación.

![Figura 1](figuras/fig1_composicion.png)

**Figura 1.** Tribunales simulados antes y después de 2005, y dispersión en 10.000 tribunales.

![Figura 2](figuras/fig2_distancia_origen.png)

**Figura 2.** Distancia simulada al mediano según quién nombró.

![Figura 3](figuras/fig3_costo_vacancia.png)

**Figura 3.** Dispersión simulada después de 2005 según el costo de la vacancia $c$.

![Figura 4](figuras/fig4_theta_estimado.png)

**Figura 4.** Posición verdadera y estimada en un tribunal simulado con reputación.

![Figura 5](figuras/fig5_horizonte.png)

**Figura 5.** En la simulación, el sesgo de la posición estimada crece al acercarse el fin del mandato (la predicción P4).

## Anexo B. Dónde están las fechas de los nombramientos

Las fechas no están en los fallos. Fuentes:

1. **[Wikipedia](https://es.wikipedia.org/wiki/Tribunal_Constitucional_de_Chile):** períodos y órgano que nombró.
2. **[Diario Oficial](https://www.diariooficial.interior.gob.cl):** decretos de nombramiento.
3. **[Tramitación del Senado](https://tramitacion.senado.cl):** acuerdos de nombramiento del Congreso.
4. **Prensa**, para los paquetes:
   - [Pauta 2022](https://www.pauta.cl/actualidad/2022/04/06/tribunal-constitucional-nombramientos-congreso-partidos-politicos.html)
   - [BioBío 2024](https://www.biobiochile.cl/noticias/nacional/chile/2024/01/10/senado-aprueba-a-4-nuevos-integrantes-del-tribunal-constitucional-son-de-la-dc-rn-ps-y-udi.shtml)
   - [CIPER 2014](https://www.ciperchile.cl/2014/12/18/sandias-caladas-para-el-tribunal-constitucional/)

---

## Referencias

- Black, D. (1948). On the rationale of group decision-making. *Journal of Political Economy*.
- Clinton, J., Jackman, S. y Rivers, D. (2004). The statistical analysis of roll call data. *American Political Science Review*.
- Dal Bó, E. y Rossi, M. (2011). Term length and the effort of politicians. *Review of Economic Studies*.
- Fábrega, J., Sajuria, J. y Drobny, S. *We did not see it coming: The unintended polarisation induced by an institutional reform. The case of the Chilean Constitutional Tribunal*. Borrador.
- Ferejohn, J. (1986). Incumbent performance and electoral control. *Public Choice*.
- Garoupa, N. y Ginsburg, T. (2015). *Judicial Reputation: A Comparative Theory*. University of Chicago Press.
- Gelman, A. y Rubin, D. (1992). Inference from iterative simulation using multiple sequences. *Statistical Science*.
- Imai, K., Lo, J. y Olmsted, J. (2016). Fast estimation of ideal points with massive data. *American Political Science Review*.
- Kubinec, R. (2019). Generalized ideal point models for time-varying and missing-data inference. Documento de trabajo; paquete `idealstan`.
- Martin, A. y Quinn, K. (2002). Dynamic ideal point estimation via Markov chain Monte Carlo for the U.S. Supreme Court, 1953–1999. *Political Analysis*.
- Pardow, D. y Verdugo, S. (2015). El Tribunal Constitucional chileno y la reforma de 2005. Un enroque entre jueces de carrera y académicos. *Revista de Derecho (Valdivia)*, 28(1).
- Poole, K. y Rosenthal, H. (1985). A spatial model for legislative roll call analysis. *American Journal of Political Science*.
- Romer, T. y Rosenthal, H. (1978). Political resource allocation, controlled agendas, and the status quo. *Public Choice*.
- Rubin, D. (1987). *Multiple Imputation for Nonresponse in Surveys*. Wiley.
- Capítulos 1, 2 y 4 del curso Economía Política Formal 2026 (J. Fábrega), <https://jfabregalacoa.github.io/econpol_2026/>.
