<div style="page-break-before: always; break-before: page;"></div>

# Capítulo I: Presentación

En este capítulo se presenta Guardian+ y al equipo Healthify que la desarrolla. Se describe la problemática que motiva la solución, el proceso Lean UX aplicado para plantearla y los segmentos objetivo a los que se dirige.

## 1.1. Startup Profile

En esta sección se describe la startup detrás de Guardian+ y se presenta a los integrantes del equipo que la conforman.

### 1.1.1. Descripción de la Startup

Healthify es una startup tecnológica conformada por estudiantes de Ingeniería de Software de la UPC que desarrolla Guardian+, una solución que busca mejorar el cuidado y monitoreo de personas vulnerables que requieren cuidado como adultos mayores, personas con discapacidad o en situación de dependencia mediante una aplicación móvil integrada con dispositivos wearables.

Surgió ante la necesidad de brindar a familiares y cuidadores una herramienta que les permita realizar un seguimiento más oportuno y eficiente del estado de la persona a su cuidado, especialmente en situaciones donde la supervisión presencial no es constante. Actualmente, los familiares pueden encontrarse ausentes debido a sus responsabilidades laborales o personales, mientras que los cuidadores requieren herramientas que faciliten el seguimiento continuo de las personas bajo su responsabilidad

Como respuesta a esta problemática, Guardian+ propone una solución móvil que conecta a la persona que requiere cuidado con sus familiares o cuidadores, utilizando los datos obtenidos desde un dispositivo wearable para proporcionar información relevante sobre su estado y generar alertas ante situaciones que puedan requerir atención y asi ayudar a los responsables a reaccionar rápidamente ante situaciones que puedan comprometer su bienestar.


### 1.1.2. Perfiles de integrantes del equipo

El equipo Healthify está conformado por cinco estudiantes de Ingeniería de Software de la UPC. La Tabla 1.1 presenta a cada integrante con su código, su carrera y un resumen de sus conocimientos y de su rol dentro del proyecto.

<a id="tabla-1-1"></a>**Tabla 1.1.** Perfiles de los integrantes del equipo Healthify

<table>
  <tr>
    <th width="130">Foto</th>
    <th>Apellidos y Nombres</th>
    <th>Código</th>
    <th>Carrera</th>
    <th>Resumen</th>
  </tr>
  <tr>
    <td align="center"><img src="../assets/images/Team/JuanPablo.jpeg" alt="Azama Fukuda, Juan Pablo" width="120" height="120"></td>
    <td>Azama Fukuda, Juan Pablo</td>
    <td align="center">u202411310</td>
    <td>Ingeniería de Software</td>
    <td>Soy Juan Pablo Azama Fukuda (Código: u202411310), estudiante de sexto ciclo de Ingeniería de Software. En el ámbito técnico, poseo una base sólida en lenguajes como C++, Java y Unity. Para este proyecto, mi contribución principal tendrá un foco en la parte de diseño/frontend de la aplicación, tanto en la aplicación web y el landing page. Para ello, me respaldo en mis conocimientos decentes en Figma, HTML y CSS, además de mi manejo de React.js, competencias que seguiré escalando a lo largo del curso. A nivel de gestión, asumo el rol de team leader, con la responsabilidad de articular los esfuerzos del equipo, guiar el desarrollo y garantizar una metodología de trabajo eficiente.</td>
  </tr>
  <tr>
    <td align="center"><img src="../assets/images/Team/LucianaMechan.png" alt="Mechan Montenegro, Luciana Carolina" width="120" height="120"></td>
    <td>Mechan Montenegro, Luciana Carolina</td>
    <td align="center">u20241b843</td>
    <td>Ingeniería de Software</td>
    <td>Soy Luciana Carolina Mechan Montenegro (Código: u20241b843), estudiante del sexto ciclo de la carrera de Ingeniería de Software. Cuento con conocimientos en lenguajes de programación como C++, Python y Java, los cuales he aplicado en distintos proyectos académicos orientados a la resolución de problemas y desarrollo de sistemas. Dentro del equipo, mi contribución se enfoca tanto en el desarrollo frontend como backend, participando en la implementación de funcionalidades y en la integración de los distintos componentes del sistema. Me caracterizo por ser responsable, proactiva y con una gran capacidad de aprendizaje, además de tener facilidad para el trabajo en equipo y la adaptación a nuevos retos dentro del proyecto.</td>
  </tr>
  <tr>
    <td align="center"><img src="../assets/images/Team/DiegoMiranda.jpeg" alt="Luis Miranda, Diego Andres" width="120" height="120"></td>
    <td>Luis Miranda, Diego Andres</td>
    <td align="center">u20241d185</td>
    <td>Ingeniería de Software</td>
    <td>Estudiante de la carrera de ingeniería de software del 6to ciclo, apasionado en la programación, con reflejos por el desarrollo web frontend y backend, mediante diversos lenguajes de programación. Me gusta trabajar con responsabilidad, orden, metodología ágiles para entregar un buen proyecto. Con mi experiencia y capacidades sé que puedo aportar más de lo logrado siendo una persona proactiva y perseverante.</td>
  </tr>
  <tr>
    <td align="center"><img src="../assets/images/Team/RodrigoLopez.png" alt="López Monroy, Rodrigo Alfredo" width="120" height="120"></td>
    <td>López Monroy, Rodrigo Alfredo</td>
    <td align="center">u202421866</td>
    <td>Ingeniería de Software</td>
    <td>Estudiante del 6to ciclo de Ingeniería de Software, con interés en el desarrollo de soluciones tecnológicas. Me enfoco en analizar problemas y plantear soluciones estructuradas, aplicando buenas prácticas y patrones de software. Mis principales habilidades técnicas incluyen el diseño de soluciones de software, desarrollo backend con Spring Boot y despliegue de aplicaciones en infraestructura cloud.</td>
  </tr>
  <tr>
    <td align="center"><img src="../assets/images/Team/JuanSanchez.png" alt="Sanchez Cuadrado, Juan Antonio" width="120" height="120"></td>
    <td>Sanchez Cuadrado, Juan Antonio</td>
    <td align="center">u202319404</td>
    <td>Ingeniería de Software</td>
    <td>Soy estudiante de Ingeniería de Software con conocimientos en diversos lenguajes de programación y tecnologías web, entre ellos Python, JavaScript, Java, SQL, HTML y CSS. Poseo habilidades en desarrollo de aplicaciones web, lógica de programación y manejo de bases de datos, lo que me permite contribuir en la construcción tanto del frontend como del backend del sistema. Asimismo, tengo capacidad para analizar problemas, diseñar soluciones tecnológicas y trabajar en equipo bajo metodologías de desarrollo, aportando de manera activa en la implementación y mejora continua del proyecto.</td>
  </tr>
</table>

## 1.2. Solution Profile

En esta sección se expone el contexto en el que surge Guardian+, la problemática que busca resolver y el proceso Lean UX con el que el equipo formuló sus supuestos e hipótesis.

### 1.2.1. Antecedentes y problemática

En el Perú, una parte importante de la población se encuentra en situación de vulnerabilidad y requiere cuidado y supervisión constante. Según los Censos Nacionales 2017, el 10,3 % de la población (más de 3,2 millones de personas) presenta algún tipo de discapacidad (INEI, 2017b, sección 3.1), y según la Encuesta Nacional Especializada sobre Discapacidad (ENEDIS) 2012, el 40,6 % de las personas con discapacidad depende de otra persona para realizar sus actividades diarias (INEI, 2014). Esta situación se cruza fuertemente con la vejez: 47 de cada 100 personas con discapacidad son adultos mayores (INEI, 2017a). Además, el envejecimiento poblacional se acelera: durante el tercer trimestre de 2025, el 44,6 % de los hogares del país contaba con al menos un adulto mayor (47,4 % en Lima Metropolitana) (INEI, 2025, sección 2.1), y el índice de dependencia de adultos mayores pasará de 23,0 % en 2025 a 41,5 % en 2050 (INEI, 2025, sección 1.2). A ello se suman condiciones como la fragilidad, la comorbilidad y el riesgo de caídas: uno de cada tres adultos mayores de 65 años sufre al menos una caída al año, una de las principales causas de hospitalización en esta población (Ministerio de Salud [Minsa], 2018).

El punto crítico es que el cuidado de estas personas recae en familiares y cuidadores que no siempre pueden estar presentes. De hecho, entre quienes apoyan a una persona con discapacidad, muchos dejan de trabajar (27,1 %) o de realizar sus quehaceres del hogar (46,7 %) para asumir ese cuidado (INEI, 2014). Cuando la persona vulnerable queda sola, sus familiares y cuidadores carecen de una forma oportuna, centralizada y a distancia de conocer su estado y de ser alertados ante un evento crítico. Guardian+ aborda esta brecha mediante un aplicativo móvil que recibe los datos de un dispositivo wearable, los presenta de forma clara y genera alertas, permitiendo una respuesta rápida sin necesidad de presencia constante.

La Figura 1.1 resume la problemática mediante el análisis 5W2H, que responde qué ocurre, quiénes la enfrentan, dónde, cuándo, por qué, cómo se presenta y cuánto impacta.

<a id="figura-1-1"></a>**Figura 1.1.** Análisis 5W2H de la problemática

![5w2h](../assets/images/chapterI/5w2h.svg)

### 1.2.2. Lean UX Process

El equipo aplicó el proceso Lean UX para pasar de la problemática identificada a supuestos e hipótesis verificables. A continuación se presentan los problem statements, los supuestos, las hipótesis y el Lean UX Canvas que resume el planteamiento.

#### 1.2.2.1. Lean UX Problem Statements

Los problem statements describen la situación actual de los usuarios, la brecha que las soluciones existentes dejan sin atender y el foco con el que Guardian+ la aborda. Se plantea un enunciado principal y dos enunciados secundarios por objetivo.

**Problem Statement principal (PS-1):**
El cuidado de personas vulnerables que requieren cuidado (adultos mayores, personas con discapacidad o en situación de dependencia) en el Perú se ha apoyado principalmente en la supervisión presencial y en herramientas genéricas (llamadas, mensajería o wearables orientados al fitness) que no fueron diseñadas para el acompañamiento a distancia. Lo que los familiares y cuidadores necesitan es una forma oportuna, centralizada y confiable de conocer el estado de la persona a su cuidado y de ser alertados ante eventos críticos, incluso cuando no están presentes. Debido a que las soluciones actuales no integran monitoreo, alertas y comunicación pensados para este contexto, la información llega fragmentada y tarde. Por ello, Guardian+ abordará esta brecha mediante un aplicativo móvil que recibe los datos de un dispositivo wearable, los presenta en un dashboard claro y emite notificaciones y alertas en tiempo real. Nuestro foco inicial serán los familiares y cuidadores de personas vulnerables que requieren cuidado, con especial énfasis en los adultos mayores.

Enunciados secundarios por objetivo:

- **PS-2 (Seguridad):** los familiares y cuidadores no reciben aviso oportuno ante caídas o emergencias. ¿Cómo garantizar una respuesta rápida mediante alertas inmediatas en la app?
- **PS-3 (Salud):** no existe un seguimiento continuo y comprensible de los signos de la persona a su cuidado. ¿Cómo ofrecer un monitoreo preventivo desde el aplicativo móvil?

#### 1.2.2.2. Lean UX Assumptions

Los supuestos reúnen lo que el equipo cree sobre el negocio, los usuarios y las funcionalidades de Guardian+, y sirven como punto de partida para las hipótesis que se validarán.

**Business Assumptions (Suposiciones de negocio)**

- Creemos que existe un mercado creciente de familias e instituciones que necesitan supervisar a distancia a personas vulnerables que requieren cuidado.
- Creemos que podemos adquirir usuarios mediante alianzas con instituciones de salud, EPS/seguros y centros de cuidado, además de canales digitales.
- Creemos que generaremos ingresos con un modelo freemium/suscripción (plan básico gratuito y plan premium con reportes e historial detallado).
- Creemos que nuestro principal riesgo es que los datos mostrados sean imprecisos o que las alertas fallen, y lo mitigaremos con validación de datos y un diseño cuidadoso de la lógica de alertas.

**Business Outcome Assumptions (Resultados de negocio esperados)**

- Creemos que el éxito se reflejará en un uso recurrente de la app (usuarios activos diarios) y en una alta tasa de respuesta a las alertas.
- Creemos que una buena experiencia elevará la retención y la conversión del plan gratuito al premium.

**User Assumptions (Suposiciones sobre los usuarios)**

- Creemos que nuestros usuarios iniciales son familiares que supervisan a distancia y cuidadores con varias personas a cargo.
- Creemos que valoran, ante todo, la tranquilidad: saber a tiempo cómo está la persona a su cuidado y poder reaccionar rápido.
- Creemos que tienen niveles variados de familiaridad tecnológica, por lo que requieren una interfaz simple e intuitiva.

**User Outcome Assumptions (Beneficios esperados por el usuario)**

- Creemos que los familiares reducirán su incertidumbre al acceder a indicadores y alertas oportunas.
- Creemos que los cuidadores optimizarán su labor al centralizar el monitoreo de varias personas y reducir la carga de supervisión manual.

**Feature Assumptions (Suposiciones sobre funcionalidades)**

- Creemos que un dashboard de indicadores claro cubre la necesidad de conocer el estado de la persona a su cuidado.
- Creemos que las notificaciones y alertas en tiempo real ante eventos críticos permiten reaccionar a tiempo.
- Creemos que los reportes e historial del estado de la persona a su cuidado aportan valor preventivo.
- Creemos que la comunicación directa (contacto rápido con familiares o servicios) refuerza la respuesta ante emergencias.

#### 1.2.2.3. Lean UX Hypothesis Statements

A partir de los supuestos anteriores se formularon las siguientes hipótesis, cada una con la métrica que permitirá validarla.

- **H1:** Creemos que mejoraremos la respuesta ante emergencias si los familiares y cuidadores reciben avisos oportunos mediante alertas en tiempo real ante caídas o eventos críticos. *Métrica:* se reduce el tiempo promedio entre el evento detectado y la primera acción del responsable.
- **H2:** Creemos que aumentaremos el uso recurrente de la app si los cuidadores logran supervisar sin presencia física mediante un dashboard de indicadores centralizado. *Métrica:* usuarios activos diarios y frecuencia de consultas al dashboard.
- **H3:** Creemos que incrementaremos la confianza y la retención si los familiares obtienen mayor tranquilidad mediante reportes e historial del estado de la persona a su cuidado. *Métrica:* número de reportes revisados y tasa de retención semanal.
- **H4:** Creemos que elevaremos la capacidad de respuesta si los familiares y cuidadores pueden actuar de inmediato mediante comunicación directa integrada en la app. *Métrica:* tasa de respuesta a las alertas y tiempo hasta el primer contacto.

La Tabla 1.2 presenta, para cada hipótesis, la línea base de la que se parte, la meta que el equipo espera alcanzar y el resultado obtenido al cierre del Sprint 2.

<a id="tabla-1-2"></a>**Tabla 1.2.** Línea base, meta y resultado de las hipótesis Lean UX

| Hipótesis | Métrica | Línea base | Meta | Resultado al Sprint 2 |
|---|---|---|---|---|
| H1 | Tiempo entre el evento detectado y la primera acción del responsable | Sin Guardian+, el responsable se entera del evento por una llamada o al volver a casa (sección 2.2.3); no existe un tiempo medido. | La alerta llega al Care Circle en menos de 5 segundos y el responsable actúa en menos de 5 minutos en el 80 % de las alertas. | Parcial. En las pruebas con el IoT Simulator la alerta llega como notificación push a todo el Care Circle (US25), pero el tiempo no se midió y no hay datos de usuarios reales. |
| H2 | Usuarios activos diarios y consultas al dashboard | La aplicación todavía no tiene usuarios activos. | El 60 % de los cuidadores usa la aplicación cada día y consulta el dashboard al menos 3 veces al día. | No medido. La aplicación aún no se usa con cuidadores reales. |
| H3 | Reportes revisados y retención semanal | La aplicación todavía no tiene usuarios activos. | Retención semanal de al menos 70 % a la cuarta semana y al menos una revisión del historial por familia cada semana. | No medido. La aplicación aún no se usa con familias reales. |
| H4 | Tasa de respuesta a las alertas y tiempo hasta el primer contacto | Sin Guardian+, el contacto depende de que el familiar o cuidador llame por iniciativa propia (sección 2.2.3). | El 90 % de las alertas críticas es atendido por algún miembro del Care Circle y el primer contacto ocurre en menos de 5 minutos. | No medido. La aplicación ya registra quién asume cada alerta (US25), pero no hay datos de usuarios reales. |

La entrevista de validación de la aplicación móvil (sección 4.3.2) recoge la percepción de los usuarios, pero no permite comprobar estas hipótesis por sí sola. Para medirlas, el equipo plantea una prueba piloto de cuatro semanas con familias y cuidadores, en la que H1 y H4 se calcularán con los registros de alertas de Emergency & Alerting (hora en que se genera cada alerta y hora en que un miembro del Care Circle la asume) y H2 y H3 con los registros de uso de la aplicación.

#### 1.2.2.4. Lean UX Canvas

El Lean UX Canvas de la Figura 1.2 reúne en una sola vista el problema de negocio, los usuarios y sus beneficios, las soluciones propuestas, las hipótesis y los resultados esperados de Guardian+.

<a id="figura-1-2"></a>**Figura 1.2.** Lean UX Canvas de Guardian+

![Lean UX Canvas](../assets/images/chapterI/leanux-canvas.svg)

## 1.3. Segmentos objetivo

Guardian+ está dirigido a dos segmentos que forman parte de nuestro ecosistema, estos segmentos están relacionados dentro del dominio del problema.

- **Segmento 1: Familiares**
El primer segmento está dirigido a familiares de personas vulnerables que requieren cuidado (adultos mayores, personas con discapacidad o en situación de dependencia), como hijos, nietos, hermanos u otros responsables, que necesitan supervisar su bienestar sin estar presentes de manera permanente. Este segmento puede enfrentar limitaciones de tiempo, distancia o responsabilidades laborales que dificultan el acompañamiento continuo. Guardian+ les permite acceder a indicadores relevantes de la persona a su cuidado y recibir notificaciones ante eventos críticos, facilitando una supervisión oportuna y una respuesta rápida ante posibles situaciones de emergencia.</br></br>
Durante el tercer trimestre de 2025, el 44,6% de los hogares del país tenía al menos un miembro adulto mayor, mientras que en Lima Metropolitana la proporción llegó al 47,4% (INEI, 2025, sección 2.1). Esto representa un grupo importante de hogares potencialmente vinculados con necesidades de acompañamiento, supervisión y cuidado. Para los familiares, la propuesta se centra principalmente en reducir la incertidumbre asociada al cuidado a distancia, proporcionando información y alertas que permitan reaccionar oportunamente ante determinados eventos.

- **Segmento 2: Cuidadores**  
El segundo segmento está dirigido a personas encargadas del cuidado frecuente o permanente de personas vulnerables que requieren cuidado (adultos mayores, personas con discapacidad o en situación de dependencia), ya sea de manera particular o como parte de una institución especializada. A diferencia de los familiares, los cuidadores tienen una participación más activa y frecuente en el cuidado de la persona a su cuidado, por lo que requieren herramientas que faciliten la supervisión de varias actividades y permitan identificar rápidamente situaciones que requieran intervención. Guardian+ les proporciona un dashboard de monitoreo con indicadores relevantes y notificaciones ante eventos críticos, permitiendo centralizar la información y mejorar la capacidad de respuesta ante situaciones que requieran atención.</br></br>
La necesidad de soluciones de apoyo se relaciona también con el proceso de envejecimiento de la población peruana. El incremento proyectado del índice de dependencia de adultos mayores de 23,0% en 2025 a 41,5% en 2050 (INEI, 2025, sección 1.2) evidencia que las necesidades de acompañamiento y cuidado tenderán a adquirir mayor relevancia en los próximos años.