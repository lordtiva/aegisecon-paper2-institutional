#import "style.typ": *

#show: aegisecon_paper.with(
  title: "Trampas Institucionales, Escala de Firma y Dinámica «Red Queen»",
  subtitle: [Gasto Público Productivo, Fragmentación Empresarial y Olas Tecnológicas mediante Barreras de Bellman CEGIS-LP],
  short_title: [Trampas Institucionales, Escala de Firma y Dinámica «Red Queen»],
  paper_num: 2,
  lang: "es",
  date_str: "Diciembre 2026",
  repo_slug: "aegisecon-paper2-institutional",
  abstract: [
    ¿Por qué numerosas economías que ejecutan reformas fiscales parciales continúan atrapadas en equilibrios de bajo ingreso o divergen frente a aceleraciones tecnológicas globales? En este artículo unificamos tres distorsiones institucionales internas —déficit o exceso de gasto público productivo ($tau_p$), burocracia improductiva ($tau_u$) y fragmentación regulatoria del tamaño empresarial ($N_f$)— en un escalar exacto de productividad efectiva $A_e (tau_p, tau_u, N_f) = A_0 tau_p^alpha (1 - tau_p - tau_u) N_f^(-(theta - 1))$ bajo tecnología CES armónica con rendimientos crecientes ($theta = 3\/2$). Al acoplar esta tríada institucional con alternancia político-fiscal Markoviana y una frontera tecnológica exógena estocástica $E_(t+1) = (1 + g_omega) E_t$ (dinámica *Red Queen*), demostramos mediante reescalamiento homotético que el problema bidimensional colapsa exactamente a un proceso de decisión Markoviano unidimensional en unidades de eficiencia con parámetros dependientes del régimen $tilde(A)_omega = A_(e,omega)\/(1 + g_omega)$ y $tilde(q)_omega = q\/(1 + g_omega)$. Combinando teoría analítica mecanizada en Lean 4 (`InstitutionalBellman`) con síntesis determinista *CEGIS-LP* (`log-PWL`), parada opcional de Doob y auditoría continua por intervalos libre de `libm`, aportamos cuatro resultados principales: (i) derivamos la *Curva en U Institucional* del umbral crítico de Skiba ($tau_p^* = 0.20$, $A_e^"pico" = 0.7757$) y el isomorfismo exacto entre fragmentación de firmas y burocracia ($N_f = 4 <==> tau_u^"eq" = 0.40$; colapso silla-nodo en $N_(f,*) = 56.69 < N_(f,"SN") = 56.79$); (ii) multiplicamos por $53.9 times$ el área institucional certificada respecto del marco base mediante un atlas continuo de $63$ bandas sin huecos ($A_e in [0.385, 0.780]$, $N_f in [1.00, 4.060]$, $T_"cert" in [4, 7]$); (iii) certificamos 7/7 parejas acopladas de Doob bajo volatilidad política ($sup E[tau] in [20.82, 25.52]$) y descubrimos en VFI continua una *huida precautoria hacia la seguridad* (al subir $p_"rev"$ de $2%$ a $18%$, $max E_"VFI" [tau_H]$ desciende de `3.483` a `3.444`); y (iv) verificamos formal y numéricamente la paradoja *Red Queen* pura, certificando 9/9 regímenes $(g_H, tau_u)$ hasta $tau_u^"max" = 0.30$ sobre un archivo congelado de `80/80` certificados auditados independientemente en Rust sin `libm` y en Python puro.
  ],
  keywords: [Curva en U institucional, fragmentación empresarial, dinámica Red Queen, puntos de Skiba, barreras de Bellman, CEGIS-LP, parada opcional de Doob, Lean 4],
  jel: [`O11`, `O41`, `H21`, `H54`, `L11`, `C61`.],
)

// ============================================================================
// SECCIÓN 1: INTRODUCCIÓN Y MAPA EPISTEMOLÓGICO
// ============================================================================
= Introducción y Mapa Epistemológico

Una cuestión central en la macroeconomía del desarrollo consiste en explicar por qué las reformas fiscales o regulatorias incompletas suelen fracasar en detonar un crecimiento sostenido. Muchos países en desarrollo mejoran parcialmente su infraestructura pública o recortan una alícuota impositiva aislada, pero permanecen estancados en una cuenca de bajo ingreso o sufren reversiones periódicas que abortan la acumulación de capital antes de cruzar el umbral crítico de despegue. Desde las contribuciones seminales de Skiba (1978), Majumdar y Mitra (1982) y Dechert y Nishimura (1983), sabemos que en presencia de rendimientos crecientes a escala la función valor del planificador deja de ser globalmente cóncava y emerge un punto crítico de indiferencia (punto de Skiba): por debajo de ese umbral, la economía converge inexorablemente hacia la extinción productiva o una trampa de pobreza; por encima, escapa hacia un estado estacionario próspero.

Sin embargo, la literatura clásica de trampas de pobreza analiza mayoritariamente un entorno determinista con productividad total de los factores exógena y fija. En la práctica, la capacidad real de una economía para escapar de la trampa depende de la interacción simultánea de cuatro fuerzas económicas e institucionales:
1. *Infraestructura pública productiva frente a distorsión tributaria ($tau_p$):* siguiendo a Barro (1990), la provisión insuficiente de bienes públicos paraliza la productividad marginal del capital privado, mientras que una presión fiscal excesiva confisca el excedente necesario para ahorrar, induciendo una relación no monótona en forma de U sobre el capital mínimo viable.
2. *Burocracia improductiva y captura de rentas ($tau_u$):* el gasto corriente que no incrementa el producto ni la utilidad del hogar reduce la apropiabilidad neta del ingreso privado sin generar externalidades productivas compensatorias.
3. *Fragmentación regulatoria del tamaño empresarial ($N_f$):* las regulaciones laborales, crediticias y tributarias dependientes del tamaño (Restuccia y Rogerson, 2008; Hsieh y Klenow, 2009) obligan a atomizar la producción en múltiples establecimientos subóptimos, destruyendo las economías de escala agregadas de grado $theta > 1$.
4. *Volatilidad político-fiscal y dinámica «Red Queen»:* aun con buenas instituciones presentes, los agentes descuentan la probabilidad de reversión política hacia regímenes populistas o extractivos, al tiempo que la frontera tecnológica mundial $E_t$ avanza a tasa estocástica Markoviana $E_(t+1) = (1 + g_omega) E_t$. Como la Reina Roja de Carroll (Van Valen, 1973), una economía que acumula lentamente respecto de $E_t$ puede sobrevivir en un mundo estático pero caer en la trampa cuando estalla una ola tecnológica acelerada.

Para evitar que estos cuatro bloques operen como capítulos desconectados y dotar al análisis de garantías matemáticas rigurosas más allá de mallas discretas heurísticas o redes neuronales, construimos sobre el marco de *Barreras de Bellman de Primer Paso* (_First Passage Bellman Barriers_, FPBB) de Milei y Reidel (2026) —sobre su especificación *Minimum Viable Scale* (MVS)— y sobre la arquitectura de síntesis certificada *CEGIS-LP* y teorema converso estocástico de Doob establecida en el Paper 1 de esta serie (`aegisecon-paper1-mvs`; Segura, 2026a). El puente metodológico unificador descansa en dos identidades algebraicas exactas establecidas en la Sección 3: primero, toda la tríada institucional interna colapsa sin aproximación en un único escalar de productividad efectiva:
$ A_e (tau_p, tau_u, N_f) = A_0 thin tau_p^alpha (1 - tau_p - tau_u) N_f^(-(theta - 1)), $ <eq:master_Ae>
y segundo, bajo crecimiento estocástico de la frontera tecnológica mundial $E_(t+1) = (1 + g_omega) E_t$, la dinámica en unidades de eficiencia $hat(K)_t = K_t \/ E_t$ colapsa exactamente a un *único proceso de decisión Markoviano unidimensional* con parámetros efectivos dependientes del régimen:
$ tilde(A)_omega = (A_e (tau_(p,omega), tau_(u,omega), N_(f,omega))) / (1 + g_omega), #h(18pt) tilde(q)_omega = q / (1 + g_omega). $ <eq:master_markov>

Con esta unificación exacta, el artículo responde una única pregunta económica cuantitativa: *bajo qué combinaciones de instituciones internas, riesgo de alternancia política y velocidad de la frontera tecnológica global es posible certificar en tiempo finito el escape desde la región vulnerable de desarrollo —y cuándo la economía queda condenada a la divergencia o extinción.*

== Cuatro Contribuciones Estructurales

El manuscrito articula cuatro aportes concretos en teoría económica, verificación formal y computación científica reproducible:

1. *Curva en U Institucional e Isomorfismo Burocracia--Fragmentación (Sección 4):* Caracterizamos analíticamente la dependencia en forma de U del umbral crítico de Skiba respecto de la alícuota de infraestructura $tau_p$ (*Teorema 1*, formalizado en Lean 4), probando un único máximo productivo en $tau_p^* (tau_u) = gamma (1 - tau_u)$ ($tau_p^*(0) = 0.20$, $A_e^"pico" = 0.775739$) y acotando exactamente el repulsor físico ($A_"rep" = 0.073485$), la bifurcación silla-nodo ($A_"SN" = 0.099524$), el umbral global de Skiba/Maxwell ($A_* = 0.099611$) y el cruce numérico con la envolvente de producto medio ($A_"cross" = 0.110400$). Además, probamos en Lean 4 un isomorfismo exacto entre fragmentación industrial y gasto burocrático improductivo: $tau_u^"eq" (N_f; tau_p) = (1 - tau_p)(1 - N_f^(-(theta - 1)))$ (*Proposición 1*). En $tau_p = 0.20$, fragmentar una empresa en $N_f = 4$ unidades equivale exactamente a una extracción burocrática del $40%$, mientras la existencia del equilibrio próspero colapsa en $N_(f,*) = 56.69 < N_(f,"SN") = 56.79$ (o $N_(f,*)^"pico" = 60.65 < N_(f,"SN")^"pico" = 60.75$ bajo el óptimo de Barro).

2. *Expansión $53.9 times$ del Espacio Institucional Certificado (Sección 5):* Mediante síntesis determinista *CEGIS-LP* sobre splines `log-PWL` y particionamiento adaptativo 1D verificado en aritmética de intervalos libre de `libm`, reemplazamos la diminuta isla de viabilidad original ($A_e >= 0.749$, $tau_p in [0.117245, 0.304799]$) por un atlas continuo de $63$ bandas contiguas sobre $A_e in [0.385, 0.780]$ fijando $(q, beta, eta) = (0.92, 0.97, 0.70)$ (*Proposición 2*). Ello amplía en un factor $53.93 times$ el área certificada del plano $(tau_p, tau_u)$ (de $0.003445$ a $0.18579$), extiende la banda viable hasta $tau_p in [0.00507, 0.71083]$ con burocracia tolerable hasta $tau_u^"max" = 0.4030$, y transfiere la certificación determinista a todo el corredor de fragmentación empresarial $N_f in [1.00, 4.060]$ con plazos $T_"cert" in [4, 7]$ (*Proposición 3*).

3. *Volatilidad Político-Fiscal y Huida Precautoria Certificada (Sección 6):* Modelamos la alternancia Markoviana entre un régimen reformista $G$ ($A_G = 0.775739$) y un régimen adverso $B$ ($A_B = 0.45$), certificando 7/7 parejas acopladas de barreras de permanencia de Doob (súper-soluciones restringidas de Bellman) en $M_"pol" = [0.10, 0.18)$ para $p_"rev" in [2%, 18%]$ y $p_"ref" in {0.25, 1\/3, 0.50}$ con tiempos esperados acotados $sup E[tau] in [20.82, 25.52]$ períodos (*Proposición 4*). En iteración continua de función valor (VFI) localmente refinada, demostramos la existencia de *huida precautoria hacia la seguridad*: al elevarse el riesgo de reversión $p_"rev"$ de $2%$ a $18%$ ($p_"ref" = 1\/3$), el máximo esperado VFI del tiempo de permanencia $max_(M_"pol" times Omega) E_"VFI" [tau_H]$ **desciende de `3.483` a `3.444` períodos** porque el planificador acelera preventivamente el ahorro para escapar de la zona vulnerable antes de sufrir un giro político adverso.

4. *Dinámica «Red Queen» Estocástica y Auditoría Zero-Trust (Secciones 7 y 8):* Formalizamos en Lean 4 el colapso homotético exacto hacia $hat(K)_t = K_t \/ E_t$ (*Teorema 2*, desplazamiento $phi = [21.3207, 23.1512]$ con error máximo de Bellman $5.68 times 10^(-14)$), ilustramos la paradoja *Red Queen* pura mediante simulaciones contrafactuales desde $hat(K)_0 = 0.034 in (hat(S)_L, hat(K)_H^*)$ para $tau_u = 0.55$, y certificamos 9/9 configuraciones $(g_H, tau_u)$ hasta $tau_u^"max" = 0.30$ con cotas de Doob entre $15.26$ y $31.84$ períodos (*Proposición 5*). Toda la verificación pública se consolida en un repositorio *zero-trust* con archivo congelado de `80/80` certificados aprobados en Rust puro sin `libm`, auditoría independiente Python puro de 50 dígitos, pruebas adversarias de mutación y formalización mecanizada en Lean 4.

== Mapa Epistemológico

Siguiendo la disciplina de rigor metodológico de la serie AegisEcon, la Tabla 1 delimita con exactitud qué afirmaciones se demuestran en Lean 4, cuáles se certifican sobre regiones continuas de parámetros y estados mediante intervalos dirigidos, y cuáles se exploran numéricamente con VFI continua de alta resolución.

#include "tables/es/table1_epistemological_map.typ"

// ============================================================================
// SECCIÓN 2: LITERATURA RELACIONADA
// ============================================================================
= Literatura Relacionada

Nuestro trabajo converge tres corrientes habitualmente tratadas por separado en macroeconomía del crecimiento, finanzas públicas y verificación formal de sistemas dinámicos.

== Trampas de Pobreza, Rendimientos Crecientes y Puntos de Skiba

Desde los artículos clásicos de Skiba (1978), Majumdar y Mitra (1982) y Dechert y Nishimura (1983), es bien conocido que las tecnologías no cóncavas generan múltiples estados estacionarios separados por un umbral crítico o punto de indiferencia $S > 0$. Economías idénticas en tecnología y preferencias divergen según si su acervo inicial de capital $K_0$ se ubica por encima o por debajo de $S$. Trabajos posteriores rigurizaron las condiciones de existencia, continuidad y estática comparativa de estos umbrales (Kamihigashi y Roy, 2007; Akao, Kamihigashi y Nishimura, 2011; Akao et al., 2022) y clasificaron sus bifurcaciones globales heteroclinas (Wagener, 2003), mientras Kraay y McKenzie (2014) debatieron la relevancia empírica de las trampas de pobreza frente a episodios de crecimiento lento bajo restricciones institucionales.

A diferencia de la tradición centrada en teoremas asintóticos cualitativos o simulaciones de punto fijo en mallas finitas, Milei y Reidel (2026) propusieron certificar cotas explícitas de tiempo finito mediante *Barreras de Bellman de Primer Paso* sobre un modelo CES armónico con rendimientos crecientes ($theta = 3\/2$, $rho = -1$) y trabajo elástico. En el Paper 1 de esta serie (Segura, 2026a) afilamos las cotas analíticas deterministas de ese banco de pruebas, construimos el sintetizador *CEGIS-LP* sobre bases `log-PWL` y demostramos un teorema converso estocástico de Doob acoplado a selección óptima. El presente artículo despliega dicha maquinaria sobre preguntas centrales de economía institucional y desarrollo: cómo el diseño fiscal, la estructura industrial, la credibilidad política y el progreso técnico exógeno moldean la geometría y la supervivencia sobre esos umbrales de Skiba, sirviendo además de puente hacia las extensiones bidimensionales en economía abierta (`aegisecon-paper3-open2d`) y deuda soberana (`aegisecon-paper4-sovereign`).

== Gasto Productivo de Barro, Burocracia y Fragmentación Empresarial ($N_f$)

La modelización del gasto público productivo financiado con impuestos distorsivos proviene de Barro (1990), cuya curva en U invertida sobre la tasa de crecimiento fue ampliada hacia la composición entre gasto productivo e improductivo por Futagami, Morita y Shibata (1993), Glomm y Ravikumar (1994) y Devarajan, Swaroop y Zou (1996). Nuestro primer aporte respecto de esta literatura es trasladar el dilema de Barro desde economías linealmente crecientes ($"AK"$) sin trampas hacia un entorno CES con rendimientos crecientes y umbral de Skiba: en nuestro modelo, el error fiscal no solo reduce la tasa de crecimiento de largo plazo, sino que eleva dramáticamente el umbral crítico $S(tau_p, tau_u)$ en forma de U hasta provocar bifurcaciones silla-nodo donde desaparece todo estado estacionario próspero.

En paralelo, la literatura sobre mala asignación de factores (*misallocation*) ha documentado empíricamente cómo las regulaciones dependientes del tamaño de firma restringen el crecimiento de las plantas eficientes y fragmentan el tejido productivo (Restuccia y Rogerson, 2008; Guner, Ventura y Xu, 2008; Hsieh y Klenow, 2009; Garicano, Lelarge y Van Reenen, 2016). Bajo rendimientos crecientes agregados ($theta = 3\/2$), mostramos que dividir el capital y el trabajo agregados entre $N_f$ fragmentos subóptimos contrae la productividad efectiva en $N_f^(-(theta - 1))$ y establece un isomorfismo exacto con el desperdicio fiscal burocrático $tau_u^"eq"$.

== Volatilidad Política, Dinámica «Red Queen» y Certificación CEGIS-LP

El impacto de la inestabilidad política y la probabilidad de reversión de reformas sobre la inversión privada fue destacado por Alesina y Tabellini (1991), Rodrik (1991) y Acemoglu (2005). En programación dinámica discreta, estos choques discretos corresponden a procesos de control Markovianos con salto de régimen (Kushner, 1967; Hernández-Lerma y Lasserre, 1996; Meyn y Tweedie, 2009). Mediante la VFI estocástica continua identificamos que la presencia de un régimen malo *recuperable* induce una *huida precautoria hacia la seguridad*, fenómeno que convive con cotas constructivas uniformes obtenidas a través del teorema de parada opcional de Doob (Doob, 1953) y certificados de barrera estocástica (Prajna, Jadbabaie y Pappas, 2007).

Finalmente, el principio evolutivo *Red Queen* (Van Valen, 1973), formalizado en teoría del crecimiento multipaís y transferencia tecnológica por Howitt (2000) y Acemoglu (2009), sostiene que una economía rezagada debe acumular al menos al paso de la frontera tecnológica mundial para evitar la divergencia relativa. Demostramos que, bajo preferencias logarítmicas y homogeneidad CES, el crecimiento estocástico de la frontera colapsa exactamente en la ecuación reducida en unidades de eficiencia, posibilitando certificar el escape relativo mediante *CEGIS-LP* (Solar-Lezama, 2008; Ravanbakhsh y Sankaranarayanan, 2019; Abate et al., 2021) implementado con programación lineal dispersa HiGHS (Huangfu y Hall, 2018) y verificación por intervalos libre de `libm` (Moore, Kearfott y Cloud, 2009; Tucker, 2011).

// ============================================================================
// SECCIÓN 3: EL MODELO UNIFICADO
// ============================================================================
= El Modelo Unificado: Tríada Institucional y Frontera Tecnológica

Esta sección deduce la ecuación maestra que integra infraestructura, burocracia y fragmentación industrial dentro de un único escalar institucional $A_e$, y prueba el colapso exacto de la dinámica con olas tecnológicas globales hacia un proceso de decisión Markoviano unidimensional.

== Ecuación Maestra Institucional: Barro--CES con $N_f$

Consideremos una economía en tiempo discreto $t in {0, 1, 2, dots}$ habitada por un continuo unitario de agentes con horizonte infinito y preferencias separables en consumo $c_t > 0$ y fracción de trabajo $L_t in [0, 1)$:
$ U = E_0 sum_(t=0)^oo beta^t thin u(c_t, L_t), #h(16pt) u(c, L) = eta log c + (1 - eta) log(1 - L), $ <eq:prefs>
con factor de descuento $beta in (0, 1)$ y ponderación de consumo $eta in (0, 1)$. La tecnología agregada de base adopta la forma CES armónica simétrica con rendimientos crecientes a escala de grado $theta = 3\/2$ y complementariedad bruta $rho = -1$ (elasticidad de sustitución $sigma = 1\/(1 - rho) = 1\/2$):
$ F_A (K, L) = A [ 1 / 2 K^(-1) + 1 / 2 L^(-1) ]^(-3\/2) = A ( (2 K L) / (K + L) )^(3\/2). $ <eq:ces_prod>

En cada período $t$, dado un régimen vigente $omega_t in Omega$, las instituciones internas operan a través de tres canales simultáneos:

1. *Gasto público productivo ($tau_p$) y burocracia improductiva ($tau_u$):* El Estado aplica una alícuota impositiva agregada $tau = tau_p + tau_u in (0, 1)$ sobre el producto bruto $Y_"bruto"$. Una fracción $tau_p > 0$ se destina íntegramente al flujo de bienes e infraestructura pública productiva $G_t = tau_p Y_"bruto"$, mientras que el resto $tau_u >= 0$ representa gasto burocrático improductivo o captura rentista que no incrementa la productividad ni genera utilidad al consumidor. Adoptando la formulación clásica de Barro (1990) combinada con la tecnología CES $F_1$:
   $ Y_"bruto" = tilde(A)_0 thin G_t^gamma thin [ F_1 (K_t, L_t) ]^(1 - gamma), #h(16pt) gamma in (0, 1). $
   Sustituyendo $G_t = tau_p Y_"bruto"$ y resolviendo explícitamente para $Y_"bruto"$ resulta:
   $ Y_"bruto"^(1 - gamma) = tilde(A)_0 thin tau_p^gamma thin [ F_1 (K_t, L_t) ]^(1 - gamma) #h(8pt) ==> #h(8pt) Y_"bruto" = A_0 thin tau_p^alpha thin F_1 (K_t, L_t), $
   donde definimos la elasticidad reducida del gasto productivo $alpha := gamma \/ (1 - gamma) > 0$ y la productividad base $A_0 := tilde(A)_0^(1\/(1 - gamma))$. Obsérvese que el factor privado $[F_1 (K_t, L_t)]^(1 - gamma)$ conserva homogeneidad de grado $theta_0 = (1 - gamma) theta = 0.80 times 1.50 = 1.20 > 1$ antes de incorporar el escalado de la infraestructura pública $G_t = tau_p Y_"bruto"$. Descontando la carga fiscal total $(tau_p + tau_u)$, el ingreso privado disponible neto asciende a:
   $ Y_"disp" = (1 - tau_p - tau_u) Y_"bruto" = A_0 thin tau_p^alpha (1 - tau_p - tau_u) thin F_1 (K_t, L_t). $

2. *Fragmentación regulatoria del tamaño empresarial ($N_f >= 1$):* Supongamos que restricciones legales, umbrales laborales o segmentación crediticia obligan a repartir simétricamente el capital y el trabajo agregados $(K_t, L_t)$ entre $N_f >= 1$ establecimientos o firmas fragmentadas de escala $(K_t \/ N_f, L_t \/ N_f)$, impidiendo capturar economías de escala de nivel superior. Suponemos explícitamente congestión proporcional por establecimiento en la infraestructura pública ($g_(i,t) = G_t \/ N_f = tau_p y_(i,t)$). Dado que $F_1$ es homogénea de grado $theta = 3\/2$, cada unidad genera $F_1 (K_t \/ N_f, L_t \/ N_f) = N_f^(-theta) F_1 (K_t, L_t)$, de modo que la producción agregada neta sumada a través de las $N_f$ unidades vale:
   $ sum_(i=1)^(N_f) (1 - tau_p - tau_u) A_0 thin tau_p^alpha thin F_1 (K_t / N_f, L_t / N_f) = A_0 thin tau_p^alpha (1 - tau_p - tau_u) thin N_f^(-(theta - 1)) thin F_1 (K_t, L_t). $
   Más generalmente, bajo establecimientos heterogéneos de participaciones $\{s_i\}_(i=1)^M$ ($sum s_i = 1$), el factor exacto de pérdida de escala asciende a $sum_(i=1)^M s_i^theta equiv N_f^(-(theta - 1))$, un índice efectivo de fragmentación de tipo Herfindahl--Rényi de orden $theta$ que justifica de modo natural valores continuos $N_f in R_(>= 1)$.

En consecuencia, la restricción de recursos física en ausencia de cambio en la frontera tecnológica ($c_t + K_(t+1) = q K_t + Y_"disp"$, donde $q = 1 - delta$ es la fracción no depreciada del capital) colapsa de manera algebraicamente exacta en $c_t + K_(t+1) = q K_t + F_(A_e) (K_t, L_t)$, con el único escalar de productividad efectiva definido en @eq:master_Ae:
$ A_e (tau_p, tau_u, N_f) = A_0 thin tau_p^alpha (1 - tau_p - tau_u) thin N_f^(-(theta - 1)). $

En nuestra parametrización central fijamos los valores canónicos de MR ($q = 0.92$, $beta = 0.97$, $eta = 0.70$, $theta = 3\/2$, $rho = -1$), junto con la elasticidad de infraestructura estándar de la literatura fiscal $gamma = 0.20$ ($alpha = 1\/4$) y la escala base $A_0 = 1.45$. Esta calibración asegura que en el óptimo fiscal libre de burocracia y fragmentación ($tau_p = 0.20, tau_u = 0, N_f = 1$) el producto efectivo alcance $A_e^"pico" = 0.775739$, envolviendo con holgura al valor de referencia $A_"MVS" = 0.75$.

#obs_box([Observación 1 (Alcance del planificador fiscal y frontera multidimensional $d >= 2$)])[
  En la ecuación @eq:master_Ae, la política fiscal $(tau_p, tau_u)$ y el grado de fragmentación regulatoria $N_f$ operan como parámetros de régimen tomados como dados en un problema de **planificador fiscal** que internaliza plenamente la regla presupuestaria equilibrada período a período $G_t = tau_p Y_"bruto" (K_t, L_t)$. Dos extensiones dinámicas quedan fuera del alcance unidimensional ($d = 1$): (i) acumular un *stock público independiente* de infraestructura $K_(g,t+1) = (1 - delta_g) K_(g,t) + tau_p Y_"bruto"$; y (ii) incorporar deuda soberana o activos múltiples $(K_t, B_t)$, desarrolladas en los Papers 3 y 4 de esta serie (`aegisecon-paper3-open2d`, `aegisecon-paper4-sovereign`).
]

== Reducción Exacta en Unidades de Eficiencia y Bellman Unificada

Incorporemos ahora tanto la incertidumbre político-institucional como el progreso tecnológico global estocástico. Sea $omega_t in Omega$ una cadena de Markov finita e irreducible con matriz de transición $P = [p_(omega omega')]_(omega, omega' in Omega)$. Cada estado $omega$ determina simultáneamente el bloque institucional $(tau_(p,omega), tau_(u,omega), N_(f,omega))$ —y por tanto $A_(e,omega) = A_e (tau_(p,omega), tau_(u,omega), N_(f,omega))$— y la tasa de expansión de la frontera tecnológica exógena $E_t$:
$ E_(t+1) = (1 + g_(omega_t)) E_t, #h(16pt) E_0 > 0, #h(12pt) g_omega >= 0. $ <eq:frontier_law>

Definiendo las variables normalizadas $hat(K)_t := K_t \/ E_t$ y $hat(c)_t := c_t \/ E_t$, la tecnología homogénea de escala $E_t dot F_(A_(e,omega)) (K_t \/ E_t, L_t)$ transforma la restricción presupuestaria agregada $c_t + K_(t+1) = q K_t + E_t F_(A_(e,omega)) (K_t \/ E_t, L_t)$ en:
$ E_t hat(c)_t + (1 + g_omega) E_t hat(K)_(t+1) = q E_t hat(K)_t + E_t F_(A_(e,omega)) (hat(K)_t, L_t). $
Dividiendo ambos lados por $(1 + g_omega) E_t$ y definiendo el consumo ajustado por crecimiento $tilde(c)_t := hat(c)_t \/ (1 + g_omega) = c_t \/ E_(t+1)$, obtenemos la ley de movimiento reducida en el espacio unidimensional de eficiencia $hat(K)_t$:
$ tilde(c)_t + hat(K)_(t+1) = tilde(q)_omega hat(K)_t + tilde(A)_omega F_1 (hat(K)_t, L_t), $ <eq:eff_budget>
donde $tilde(A)_omega = A_(e,omega) \/ (1 + g_omega)$ y $tilde(q)_omega = q \/ (1 + g_omega)$ coinciden exactamente con la ecuación maestra @eq:master_markov. En niveles absolutos, la tecnología homogénea $Y_t = E_t F_(A_(e,omega)) (K_t \/ E_t, L_t)$ exhibe derivada parcial $partial Y_t \/ partial E_t prop (K_t - (1\/2) E_t L_t)\/(K_t + E_t L_t)^(5\/2)$, negativa en baja escala ($hat(K)_t < L_t \/ 2$, incluyendo el corredor $M_"pol"$) y positiva por encima de escala ($hat(K)_t > L_t \/ 2$): económicamente, formaliza un efecto de *obsolescencia tecnológica* (_vintage effect_) donde el avance de la frontera global $E_t$ eleva proporcionalmente la escala mínima viable, penalizando al capital rezagado. Al sustituir $c_t = (1 + g_omega) E_t tilde(c)_t$ en la utilidad logarítmica @eq:prefs, resulta $u(c_t, L_t) = u(tilde(c)_t, L_t) + eta log(1 + g_omega) + eta log E_t$. Como demostramos en el Teorema 2 (Sección 7), tanto el término aditivo $eta log E_t$ como el flujo constante $eta log(1 + g_omega)$ son absorbidos por el corrimiento separable $phi_omega + (eta\/(1 - beta)) log E$, de modo que la componente dependiente del capital normalizado $hat(V)(hat(K), omega)$ resuelve la ecuación de Bellman Markoviana reducida:
$ hat(V)(hat(K), omega) = max_((hat(K)' > 0, L in [0, 1) \ tilde(c) = tilde(q)_omega hat(K) + tilde(A)_omega F_1 (hat(K), L) - hat(K)' > 0)) { u(tilde(c), L) + beta sum_(omega' in Omega) p_(omega omega') hat(V)(hat(K)', omega') }. $ <eq:master_bellman>

Esta representación unificada abarca como casos especiales los tres entornos estudiados en las Secciones 4--7:
- *Régimen institucional estático (Secciones 4 y 5):* $|Omega| = 1$, $g = 0$, $tilde(A) = A_e (tau_p, tau_u, N_f)$, $tilde(q) = q$.
- *Alternancia político-fiscal Markoviana (Sección 6):* $Omega = {G, B}$, $g_G = g_B = 0$, $p_(G B) = p_"rev"$, $p_(B G) = p_"ref"$, con deterioro institucional $A_(e,G) -> A_(e,B)$.
- *Dinámica «Red Queen» estocástica (Sección 7):* $Omega = {L, H}$, instituciones internas fijas $(tau_p, tau_u, N_f)$ pero frontera global alternando entre expansión lenta $g_L = 2%$ y ola tecnológica $g_H in {3%, 5%, 7%}$, con tasas de transición $p_(L H) = p_"wave"$ y $p_(H L) = p_"end"$.

// ============================================================================
// SECCIÓN 4: TEORÍA ANALÍTICA — CURVA EN U Y EQUIVALENCIA
// ============================================================================
= Teoría Analítica: La Curva en U Institucional y Equivalencia Burocracia--Fragmentación

Esta sección extrae las propiedades analíticas exactas del bloque institucional determinista ($omega$ fijo, $g = 0$), caracterizando la Curva en U del umbral de Skiba, las bifurcaciones silla-nodo y el isomorfismo exacto entre fragmentación empresarial y gasto burocrático improductivo.

== La Curva en U Institucional y las Cuatro Fronteras Críticas

Cuando una economía fija el nivel de burocracia $tau_u in [0, 1)$ y la fragmentación $N_f >= 1$, variar la inversión en infraestructura productiva $tau_p in (0, 1 - tau_u)$ induce dos fuerzas opuestas sobre el excedente privado: mejora inicialmente la eficiencia física del capital y del trabajo vía $tau_p^alpha$, pero a partir de cierto punto la confiscación tributaria $(1 - tau_p - tau_u)$ domina y deprime los retornos privados.

#thm_box("Teorema 1 (Curva en U Institucional y Bifurcaciones Críticas)")[
  Para toda burocracia factible $tau_u in [0, 1)$ y fragmentación $N_f >= 1$, la productividad efectiva $A_e (tau_p, tau_u, N_f)$ de @eq:master_Ae es estrictamente log-cóncava en $tau_p in (0, 1 - tau_u)$ y alcanza su único máximo global en:
  $ tau_p^* (tau_u) = gamma (1 - tau_u), #h(16pt) A_e^"max" (tau_u, N_f) = A_0 thin gamma^alpha (1 - gamma) (1 - tau_u)^(1 + alpha) N_f^(-(theta - 1)). $ <eq:barro_opt>
  En la calibración de referencia ($A_0 = 1.45, gamma = 0.20, alpha = 0.25, q = 0.92, beta = 0.97, eta = 0.70$):
  1. Con burocracia nula y escala unificada ($tau_u = 0, N_f = 1$), el máximo productivo ocurre en $tau_p^* = 0.20$ con $A_e^"pico" = 1.45 times 0.20^(0.25) times 0.80 = 0.775739$, superando la cota inferior $A_"MVS"^- = 0.749$ de la caja canónica MVS sobre la estrecha isla fiscal $tau_p in [0.117245, 0.304799]$.
  2. La viabilidad física básica —existencia de algún capital $K > 0$ donde el producto bruto con trabajo máximo ($L = 1$) compense al menos la depreciación, $F_(A_e)(K, 1) >= (1 - q) K$— exige superar el piso algebraico de repulsor $A_e > A_"rep" = (3 sqrt(6) \/ 8)(1 - q) = 0.073485$ (correspondiente a $tau_p in [6.597 times 10^(-6), 0.94865]$ cuando $tau_u = 0, N_f = 1$).
  3. Con oferta laboral endógena $L^*$, el primer equilibrio estacionario interior compatible con la ecuación de Euler del planificador aparece en la bifurcación silla-nodo local $A_"SN" = 0.099524$; ligeramente por encima, en el umbral global de Skiba/Maxwell $A_* = 0.099611$, el valor estacionario alto $V_H^*(A)$ supera a la rama estrictamente contractiva $V_"contract" (K_H^*; A)$.
  4. En todo el intervalo factible $tau_p in (0, 1 - tau_u)$, la envolvente asintótica analítica de Skiba adopta una estricta forma de *U*: desciende hasta su mínimo global en $tau_p^* (tau_u)$ y diverge hacia ambos extremos, dada por:
     $ S_"env" (tau_p, tau_u, N_f) = s_oo^* [ A_e (tau_p, tau_u, N_f) ]^(-1\/r), #h(14pt) s_oo^* = 0.000800, #h(10pt) r = theta - 1 = 0.50, $ <eq:s_env_law>
     cota que la verificación numérica VFI confirma en la Tabla 2 sobre $tau_p in [0.005, 0.880]$ ($tau_u = 0$), con mínimo en $tau_p^* = 0.20$ ($S_"VFI" (0.20; 0) = 0.001498$).
]

#proof_box[
  Tomando logaritmos en @eq:master_Ae y diferenciando respecto de $tau_p$ con $(tau_u, N_f)$ constantes se obtiene $(partial log A_e) \/ (partial tau_p) = alpha \/ tau_p - 1 \/ (1 - tau_p - tau_u) = 0 <==> tau_p = tau_p^*(tau_u) = gamma (1 - tau_u)$, mientras la concavidad de $log$ garantiza el máximo global único (formalizado en Lean 4: `effectiveA_le_max`, `effectiveA_lt_max_of_ne`). Para el repulsor físico con trabajo pleno $L = 1$, la condición $A_e (2 K \/ (K + 1))^(3\/2) >= (1 - q) K$ equivale vía $4(K+1)^3 - 27 K = (2K - 1)^2 (K + 4) >= 0$ a $A_e >= (3 sqrt(6) \/ 8)(1 - q) = 0.07348469$ (formalizado en `physical_repulsor_floor`). La bifurcación silla-nodo local $A_"SN" = 0.0995245$ se caracteriza por la tangencia simultánea de Euler y la condición intratemporal de trabajo, mientras en $A_* = 0.0996111$ se igualan los valores globales de Maxwell $V_H^*(A_*) = V_"contract" (K_H^*; A_*)$. Por último, la ley @eq:s_env_law se deduce del escalado asintótico $A_e^(1\/r) S_(A_e) -> s_oo^* = 0.000800$ (formalizado en `skiba_envelope_u_curve`).
]

La Tabla 2 presenta quince puntos representativos a lo largo de la Curva en U para $tau_u = 0, N_f = 1$.

#include "tables/es/table2_u_curve_thresholds.typ"

Tres rasgos cuantitativos emergen de la Tabla 2. Primero, mientras el umbral de Skiba alcanza su mínimo estricto en $tau_p^* = 0.20$ con $S_"VFI" = 0.001498$, desatender la infraestructura pública hasta $tau_p = 0.005$ más que cuadruplica la barrera de despegue ($S_"VFI" = 0.006381$), y sobredimensionar la tributación hasta $tau_p = 0.80$ multiplica por cerca de $8.6 times$ el umbral mínimo ($S_"VFI" = 0.012816$, elevándose hasta $0.040066$ en $tau_p = 0.88$). Segundo, la razón $S_"VFI" \/ S_"env"$ permanece entre $1.12$ y $1.21$ en todo el corredor central. Tercero, al incorporar burocracia improductiva ($tau_u > 0$), el techo fiscal se estrecha a $tau_p^* (tau_u) = 0.20(1 - tau_u)$ mientras toda la Curva en U se eleva verticalmente, como muestra el Panel A de la Figura 1.

== Isomorfismo Exacto Burocracia--Fragmentación

Demostramos ahora que la fragmentación regulatoria del tamaño empresarial actúa matemáticamente como un impuesto burocrático improductivo encubierto.

#thm_box("Proposición 1 (Isomorfismo Exacto entre Fragmentación y Burocracia Improductiva)")[
  Fijado cualquier gasto productivo $tau_p in (0, 1)$, la economía con escala empresarial fragmentada en $N_f >= 1$ establecimientos y cero burocracia ($tau_u = 0$) posee exactamente la misma productividad efectiva, idéntica función valor $V(K)$, idénticas reglas de decisión óptima $(K'(K), L(K))$ y exactamente el mismo punto de Skiba $S$ que una economía de escala unificada ($N_f = 1$) gravada con una burocracia improductiva equivalente igual a:
  $ tau_u^"eq" (N_f; tau_p) = (1 - tau_p) [ 1 - N_f^(-(theta - 1)) ]. $ <eq:nf_equiv>
  Bajo la tecnología armónica ($theta = 3\/2$) y $tau_p = 0.20$:
  1. Operar con $N_f = 4$ fragmentos industriales equivale exactamente a sostener una burocracia improductiva del $tau_u^"eq" = 0.80 (1 - 4^(-0.5)) = 0.40$ ($40%$ del producto bruto).
  2. Bajo la escala canónica de referencia $A_0^"MVS" = 0.75$ ($N_f = 1$), la viabilidad económica dinámica colapsa en el umbral global de Maxwell $N_(f,*) = 56.69$ fragmentos ($A_e = A_* = 0.099611$), justo antes de la extinción silla-nodo local $N_(f,"SN") = 56.79$ ($A_e = A_"SN" = 0.099524$). Bajo el pico óptimo de Barro ($A_e^"pico" = 0.775739$), dichos umbrales de extinción se ubican en $N_(f,*)^"pico" = 60.65$ y $N_(f,"SN")^"pico" = 60.75$.
]

#proof_box[
  Igualando $A_e (tau_p, 0, N_f) = A_e (tau_p, tau_u^"eq", 1)$ en @eq:master_Ae y cancelando $A_0 tau_p^alpha > 0$ se obtiene $(1 - tau_p) N_f^(-(theta - 1)) = 1 - tau_p - tau_u^"eq"$, de donde se despeja @eq:nf_equiv (formalizado en Lean 4: `fragmentation_bureaucracy_isomorphism`, `tauUEquiv_mem_Ico` y `tauUEquiv_four_harmonic`). Con $tau_p = 0.20$ y $theta = 3\/2$, evaluar en $N_f = 4$ da $0.40$. Resolviendo $0.75 thin N_f^(-1\/2) = A_*$ se halla $N_(f,*) = 56.6901$, y para $A_"SN" = 0.0995245$ resulta $N_(f,"SN") = 56.7888$.
]

La Tabla 3 exhibe el espectro completo de esta equivalencia desde $N_f = 1$ hasta $N_f = 57$.

#include "tables/es/table3_fragmentation_equivalence.typ"

// ============================================================================
// SECCIÓN 5: CERTIFICACIÓN CONTINUA CEGIS-LP
// ============================================================================
= Certificación Continua sobre Regiones Institucionales y Escala Empresarial

Mientras la VFI puntual arroja luz sobre la curvatura del umbral de Skiba, no demuestra formalmente qué ocurre en todo el continuo de parámetros ni certifica un tiempo máximo finito de escape garantizado para toda política óptima. Esta sección despliega el atlas certificado *CEGIS-LP* (`log-PWL`) verificado mediante aritmética de intervalos libre de `libm`, multiplicando por más de cincuenta el dominio certificado de política institucional y trasladándolo de manera exacta a la escala empresarial.

== Barreras `log-PWL`, Elección de $M_"pol"$ y Transparencia Paramétrica

Dado un parámetro reducido fijo $(A_e, q, beta, eta)$ en el caso determinista ($g = 0$), el certificado almacena sobre la región de tránsito $M = [b_m, h_m)$ y el corredor intermedio $H_1 = [h_m, 0.80]$ tres splines continuas por tramos en coordenada $log K$ —una barrera de Bellman de primer paso $B(K)$, un techo superior de Bellman $Psi(K)$ y un testigo factible inferior $W(K)$, extendiéndose $B(K') := B(h_m)$ de forma constante para todo $K' >= h_m$— que satisfacen:
1. $W(K) <= V(K) <= Psi(K)$ para todo $K in M union H_1$.
2. En $M$, todo par admisible $(K, K', L) in M times [b_m, Y_"max"] times [0, 1)$ con consumo positivo $c = q K + F_(A_e)(K, L) - K' > 0$ que no pueda descartarse por suboptimalidad frente al testigo ($u(c, L) + beta Psi(K') >= W(K)$) verifica la desigualdad de barrera de permanencia:
   $ u(q K + F_(A_e)(K, L) - K', L) + beta B(K') <= B(K), #h(14pt) (K' >= h_m ==> B(K') := B(h_m)), $ <eq:cegis_det_stay>
   junto con las cotas analíticas de salida hacia $H_2 = (0.80, oo)$ verificadas en aritmética de intervalos IEEE-754 libre de `libm`.

Iterando @eq:cegis_det_stay sobre cualquier trayectoria óptima que permanezca en $M$ durante $T$ períodos consecutivos y acotando $m_"inf" := inf_(K in M) (W(K) - B(K)) > 0$ junto con $d_"stay" := sup_(K in M) (Psi(K) - B(K))$, se certifica constructivamente el plazo finito exacto $T_"cert" = min { T >= 1 : beta_+^T d_"stay" < m_"inf" }$.

#obs_box([Observación 2 (Transparencia formal sobre $M_"pol"$ y la parametrización fija del atlas)])[
  1. *Justificación económica de $M_"pol" = [0.10, 0.18)$ frente a $M = [0.10, 0.28)$:* En los módulos de extensión institucional (`barro_Ae_atlas`), volatilidad política (`political_markov`) y frontera tecnológica (`red_queen_markov`), evaluamos el escape en tiempo finito sobre $M_"pol" = [0.10, 0.18)$. Cuando las distorsiones reducen $A_e$ hacia $0.385$, el atractor superior $K^*$ desciende significativamente y $h_m = 0.28$ queda demasiado próximo a la zona de desaceleración; $h_"pol" = 0.18$ captura la *puerta de salida post-Skiba* (más de diez veces por encima de $S <= 0.014$). El módulo `mvs_canonical` conserva intacta la caja original $M = [0.10, 0.28)$ ($T_"cert" = 5$).
  2. *Dimensiones fijas en el Atlas de $63$ bandas vs. caja 4D completa:* Mientras `mvs_canonical` audita simultáneamente $(A, q, beta, eta) in [0.749, 0.751] times [0.9199, 0.9201] times [0.9699, 0.9701] times [0.6999, 0.7001]$, el atlas continuo `barro_Ae_atlas` certifica sobre $[0.385, 0.780]$ con $(q, beta, eta) = (0.92, 0.97, 0.70)$ fijos (intervalos degenerados exactos en el auditor).
]

== Expansión $53.9 times$ en el Plano Institucional $(tau_p, tau_u)$

#cert_box("Proposición 2 (Atlas Continuo en el Plano de Políticas y Expansión 53.9x)")[
  Fijados $(q, beta, eta) = (0.92, 0.97, 0.70)$ sobre la región de tránsito $M_"pol" = [0.10, 0.18)$:
  1. Las $63$ bandas contiguas satisfacen $100%$ de verificación continua por intervalos IEEE-754 sin `libm` ($union.big_(i=1)^(63) [A_(e,i)^-, A_(e,i)^+] = [0.385, 0.780]$, cero huecos), acotando el plazo determinista de escape en $T_"cert" in {4, 5, 6, 7}$ períodos ($24$ bandas en $T_"cert" = 4$, $21$ en $5$, $15$ en $6$ y $3$ en $7$).
  2. Proyectando $A_e (tau_p, tau_u, 1) in [0.385, 0.780]$ sobre el simplex fiscal $tau_p > 0, tau_u >= 0, tau_p + tau_u < 1$, el área institucional certificada asciende a $"Área"_"CEGIS" = 0.185793$, frente a $"Área"_"MVS" = 0.003445$ de $A_e >= 0.749$ —una expansión de **$53.93 times$**.
  3. En burocracia cero ($tau_u = 0$), el rango fiscal certificado se extiende desde $tau_p = 0.005072$ hasta $tau_p = 0.710831$. En $tau_p = 0.20$, la economía tolera una burocracia improductiva certificada de hasta $tau_u^"max" = 0.402959$ (más de $14.6 times$ el máximo $tau_u^"MVS" = 0.02758$).
]

#figure(
  image("figures/es/fig1_u_curve_and_policy_plane.svg", width: 100%),
  caption: [Curva en U institucional y plano de políticas certificado. *Panel A:* umbral de Skiba VFI $S_"VFI" (tau_p; tau_u)$ para $tau_u in {0, 0.15, 0.30}$ junto con la envolvente $S_"env"$ ($tau_u = 0$). *Panel B:* curvas de nivel de productividad efectiva $A_e (tau_p, tau_u)$ mostrando la expansión de $53.9 times$ hasta $A_e = 0.385$ ($tau_u^"max" = 0.403$).],
) <fig:u_curve_plane>

== Transferencia al Atlas de Fragmentación Industrial ($N_f$)

Por el isomorfismo exacto de la Proposición 1, el mismo archivo certificado de $63$ bandas proporciona de inmediato una garantía continua sobre la fragmentación empresarial en $tau_p = 0.20, tau_u = 0$ mediante $N_f (A_e) = (A_e^"pico" \/ A_e)^2$:

#cert_box([Proposición 3 (Atlas Continuo en Fragmentación Empresarial $N_f$)])[
  En $(tau_p, tau_u) = (0.20, 0)$ ($A_e^"pico" = 0.775739$), las $63$ bandas certificadas cubren sin interrupciones toda estructura industrial desde la firma integrada ($N_f = 1.00$) hasta la fragmentación crítica certificada:
  $ N_f^("max,cert") = ( 0.775739 / 0.385 )^2 = 4.059846, $
  asegurando el escape de $M_"pol" = [0.10, 0.18)$ en un plazo determinista $T_"cert" in {4, 5, 6, 7}$ períodos (o $N_f^"max" (0.75) = 3.794906$ bajo $A_0^"MVS" = 0.75$).
]

#figure(
  image("figures/es/fig2_fragmentation_equivalence.svg", width: 100%),
  caption: [Distorsión de tamaño empresarial y certificación continua. *Panel A:* caída hiperbólica de $A_e (N_f)$ y correspondencia exacta con $tau_u^"eq" (N_f)$ en $tau_p = 0.20$ ($N_f = 4 <==> tau_u^"eq" = 0.40$, colapso $N_(f,*) = 56.69$). *Panel B:* plazo certificado $T_"cert" in {4, 5, 6, 7}$ y margen mínimo de salida por intervalos en $M_"pol"$ a través de las $63$ bandas contiguas.],
) <fig:frag_equiv>

// ============================================================================
// SECCIÓN 6: VOLATILIDAD POLÍTICO-FISCAL
// ============================================================================
= Volatilidad Político-Fiscal: Regresión de Reformas y Trampas Estocásticas

Modelamos la alternancia político-fiscal mediante una cadena de Markov de dos estados $Omega = {G, B}$ ($A_G = 0.775739$, $A_B = 0.45$, $g_G = g_B = 0$) con matriz de transición $P = mat(1 - p_"rev", p_"rev"; p_"ref", 1 - p_"ref")$, donde $p_"rev" in [0.02, 0.18]$ y $p_"ref" in {0.25, 1\/3, 0.50}$.

== Formulación Markoviana Bilateral $(G, B)$ y Barreras de Permanencia de Doob

Aplicando el teorema converso estocástico de Doob acoplado a selección óptima (Segura, 2026a), las barreras de permanencia acopladas $(B_G, B_B)$, techos $(Psi_G, Psi_B)$ y testigos $(W_G, W_B)$ satisfacen en $M_"pol" = [0.10, 0.18)$:
$ u(q K + F_(A_omega)(K, L) - K', L) + beta sum_(omega' in {G, B}) p_(omega omega') B_(omega') (K') <= B_omega (K), $ <eq:doob_markov>
con extensión constante en el borde superior $B_(omega')(K') := B_(omega')(h_"pol")$ para $K' >= h_"pol"$. Definiendo $m_"inf" := min_omega inf_(M_"pol") (W_omega - B_omega) > 0$, $d_"stay" := max_omega sup_(M_"pol") (Psi_omega - B_omega)$ y $d_"exit" := max_omega (Psi_omega (Y_"max") - B_omega (h_"pol")) > 0$, el Teorema de Parada Opcional de Doob (Apéndice A.3) rinde:
$ epsilon.alt_0 (T_0) = (m_"inf" - beta_+^(T_0) d_"stay") / (beta_+ d_"exit" - beta_+^(T_0) d_"stay") > 0, #h(14pt) sup_((K_0, omega_0) in M_"pol" times {G, B}) E_(K_0, omega_0) [ tau_"exit" ] <= (T_0^"opt") / (epsilon.alt_0^"opt") =: E_tau^"opt". $ <eq:doob_bound>

== Curvas Iso-Skiba y Huida Precautoria hacia la Seguridad

La Figura 3A grafica las *curvas iso-Skiba* $S_G (p_"rev", tau_(u,G))$: la incertidumbre política eleva el umbral mínimo de despegue en el régimen bueno. Asimismo, evaluamos dos regímenes adversos extremos ($A_B = 0.35$ y $A_B = 0.095 < A_"SN"$, Tabla A.2). Al comparar la cota certificada de Doob frente al tiempo esperado exacto VFI (Tabla 4 y Figura 3B), surge una bifurcación notable: mientras $sup E[tau]_"CEGIS"$ sube de `22.94` ($p_"rev" = 2%$) a `24.05` ($p_"rev" = 18%$), el máximo esperado VFI $max_(M_"pol" times Omega) E_"VFI" [tau_H]$ **desciende de `3.483` a `3.444` períodos**. Esta *huida precautoria hacia la seguridad* responde a que cruzar rápidamente $h_"pol" = 0.18$ en el régimen $G$ actúa como un seguro real frente a reversiones futuras.

#cert_box("Proposición 4 (Certificación Estocástica de Doob bajo Alternancia Política)")[
  Para el sistema Markoviano $(A_G = 0.775739, A_B = 0.45)$ sobre $M_"pol" = [0.10, 0.18)$ con $(q, beta, eta) = (0.92, 0.97, 0.70)$:
  1. Todas las 7/7 configuraciones evaluadas —$p_"rev" in {0.02, 0.05, 0.08, 0.12, 0.18}$ con $p_"ref" = 1\/3$, más $p_"rev" = 0.08$ con $p_"ref" in {0.25, 0.50}$— poseen parejas acopladas certificadas $(B_G, B_B)$ auditadas por intervalos IEEE-754 libres de `libm`, con $epsilon.alt_0^"opt" in [0.4159, 0.4361]$ y $sup E[tau] in [20.82, 25.52]$ períodos ($T_0^"opt" in {9, 10, 11}$).
  2. Al reducirse $p_"ref"$ de $0.50$ a $0.25$ en $p_"rev" = 8%$, la cota certificada crece de $20.82$ a $25.52$ períodos.
]

#include "tables/es/table4_political_markov.typ"

#figure(
  image("figures/es/fig3_political_volatility.svg", width: 100%),
  caption: [Volatilidad político-fiscal y huida precautoria. *Panel A:* curvas iso-Skiba $S_G^"VFI" (p_"rev", tau_(u,G))$. *Panel B:* evolución opuesta de la cota certificada de Doob ($sup E[tau]$ de `22.94` a `24.05`) frente al máximo esperado VFI ($max E_"VFI" [tau_H]$ cayendo de `3.483` a `3.444`).],
) <fig:political_markov>

// ============================================================================
// SECCIÓN 7: DINÁMICA RED QUEEN ESTOCÁSTICA
// ============================================================================
= Dinámica «Red Queen» Estocástica: Olas Tecnológicas y Divergencia Institucional

En un mundo donde la frontera tecnológica avanza de manera irregular mediante olas de innovación $E_(t+1) = (1 + g_(omega_t)) E_t$, demostramos que instituciones burocráticas tolerables bajo crecimiento lento pueden desencadenar un colapso irreversible en unidades de eficiencia en cuanto irrumpe una ola acelerada.

== Teorema de Invarianza Homotética en Unidades de Eficiencia

#thm_box("Teorema 2 (Reducción Exacta Homotética en Dinámica Red Queen)")[
  Consideremos una economía con preferencias logarítmicas @eq:prefs, frontera tecnológica exógena Markoviana $E_(t+1) = (1 + g_(omega_t)) E_t$ y tecnología agregada $Y_t = E_t F_(A_(e,omega)) (K_t \/ E_t, L_t)$:
  1. Para todo $(K, E, omega) in (0, oo)^2 times Omega$, la función valor óptima bidimensional $V(K, E, omega)$ admite la descomposición aditiva exacta:
     $ V(K, E, omega) = hat(V)(K / E, omega) + phi_omega + (eta / (1 - beta)) log E, $ <eq:rq_decomp>
     donde $hat(V)(hat(K), omega)$ resuelve la Bellman reducida @eq:master_bellman con $(tilde(A)_omega, tilde(q)_omega) = (A_(e,omega)\/(1 + g_omega), q\/(1 + g_omega))$, y $phi = (phi_omega)_(omega in Omega)$ es la solución única del sistema contráctil $(I - beta P) phi = (eta / (1 - beta)) log(1 + g)$.
  2. La política óptima satisface $K'(K, E, omega) = (1 + g_omega) E thin hat(K)'(K \/ E, omega)$ y $L(K, E, omega) = hat(L)(K \/ E, omega)$.
  3. En la parametrización de referencia ($g_L = 0.02, g_H = 0.05, p_"wave" = 0.10, p_"end" = 0.25, tau_u = 0$), el desplazamiento vale $phi = [21.3207, 23.1512]$ y el error residual del operador de Bellman alcanza $5.684 times 10^(-14)$.
]

#proof_box[
  Sustituyendo @eq:rq_decomp en el operador de Bellman bidimensional, realizando el cambio exacto $hat(K) = K \/ E$, $hat(K)' = K' \/ [(1 + g_omega) E]$ y $tilde(c) = c \/ [(1 + g_omega) E]$, y factorizando $eta log c = eta log tilde(c) + eta log(1 + g_omega) + eta log E$, los términos proporcionales a $log E$ y $log(1 + g_omega)$ cancelan exactamente gracias a $(I - beta P) phi = (eta\/(1-beta)) log(1 + g)$, cuya unicidad se sigue de la contracción $beta < 1$ en norma del supremo (formalizado íntegramente en Lean 4: `red_queen_budget_rescaling`, `red_queen_bellman_identity` y `red_queen_shift_unique`).
]

== La Paradoja «Red Queen» Pura y Superficie Certificada 9/9

Fijando $(tau_p = 0.20, N_f = 1)$ y arrancando en $hat(K)_0 = 0.03400$:
- Un país burocrático ($tau_u = 0.55$, $A_e = 0.24242$) posee $hat(S)_L = 0.02731 < hat(K)_0 < hat(K)_H^* = 0.04987$: sobrevive sin ola ($hat(K)_(45) = 0.1231$), pero al recibir una ola $g_H = 5%$ en $t in [1, 16)$ se desliza por debajo de $hat(S)_L$ y colapsa hasta $hat(K)_(45) = 0.01099$.
- El país reformado ($tau_u = 0$) despega en «palo de hockey» hasta $hat(K)_(45) = 2.4507$ (Figura 4A).

#figure(
  image("figures/es/fig4_red_queen_dynamics.svg", width: 100%),
  caption: [Dinámica «Red Queen» estocástica. *Panel A:* trayectorias simuladas ($T=45$) desde $hat(K)_0 = 0.03400$ bajo ola $t in [1, 16)$. *Panel B:* superficie certificada Doob $sup E[tau]$ sobre $(g_H, tau_u)$, verificada `9/9` hasta $tau_u^"max" = 0.30$ con frontera en $tau_u = 0.40$.],
) <fig:red_queen>

#cert_box("Proposición 5 (Superficie Certificada Red Queen 9/9 y Techo de Burocracia)")[
  En @eq:master_bellman con $tau_p = 0.20, N_f = 1$:
  1. Las 9/9 configuraciones $(g_H, tau_u) in {3%, 5%, 7%} times {0.00, 0.15, 0.30}$ quedan certificadas y auditadas por intervalos libres de `libm`, con $sup E[tau] in [15.26, 31.84]$ períodos ($T_0^"opt" in [6, 13]$).
  2. En $tau_u = 0.40$ ($A_e = 0.3879$), la deflación combinada $(tilde(A)_H, tilde(q)_H)$ durante la ola empuja $tilde(A)_H < 0.377$, fijando en $tau_u^"max" = 0.30$ el techo certificable de la superficie.
]

#include "tables/es/table5_red_queen_markov.typ"

// ============================================================================
// SECCIÓN 8: ARQUITECTURA DE VERIFICACIÓN ZERO-TRUST
// ============================================================================
= Arquitectura de Verificación Zero-Trust y Reproducibilidad

En línea con el estándar de verificación independiente de la serie AegisEcon, este repositorio público separa estrictamente el *generador privado* (el sintetizador CEGIS-LP y el solucionador VFI de alta resolución permanecen privados dentro de AegisEcon) del **auditor público zero-trust**, que verifica de forma autocontenida cada certificado sin confiar en el código que los produjo:

1. *Auditor independiente (`auditor/audit_standalone.py`):* escrito exclusivamente en la biblioteca estándar de Python (`non_std == []`, verificado por AST), implementa aritmética de intervalos IEEE-754 y `Decimal` de $50$ dígitos sin `libm`. Valida la huella SHA-256 del archivo maestro `certificates/cegis_certificates.json.xz` y audita el `100%` de los certificados en modo `--pure-python` o delegando los lazos Branch-and-Bound continuos al núcleo Rust.
2. *Núcleo TCB Rust libre de `libm` (`rust_verifier/src/lib.rs`):* compilado directamente con `rustc` sin crates externos. Todo logaritmo de intervalo se acota por reducción en potencias de dos, cuatro raíces cuadradas encajonadas y serie de potencias positiva de $2 "atanh"((z-1)\/(z+1))$ con cota de residuo explícita y redondeo dirigido bit a bit (`next_down`/`next_up`); la función exponencial auxiliar emplea reducción de rango pura y polinomio de Horner. El script `rust_verifier/build.py --check-only` inspecciona la tabla de importaciones PE/ELF para garantizar **cero símbolos trascendentes `libm`**.
3. *Formalización mecanizada en Lean 4 (`lean/InstitutionalBellman/`):* demuestra sin `sorry` y bajo los tres axiomas estándar (`[propext, Classical.choice, Quot.sound]`, verificados por `lean/CheckAxioms.lean`) los resultados analíticos principales: Curva en U y repulsor físico (`InstitutionalUCurve.lean`), isomorfismo burocracia--fragmentación (`FragmentationIsomorphism.lean`) y reducción homotética exacta *Red Queen* (`RedQueenHomothetic.lean`).
4. *Batería adversaria de mutaciones (`tests/test_audit_mutations.py`, `7/7 PASSED`):* ejecuta `6` mutaciones dirigidas (`M1–M6`) sobre SHA-256, testigos $W$, techos $Psi$, barreras $B$, matrices de transición $P$ y horizontes de Doob $T_0^"opt"$, más `1` control negativo limpio, verificando que el auditor rechace toda corrupción sin falsos positivos.

#include "tables/es/table6_audit_summary.typ"

// ============================================================================
// SECCIÓN 9: CONCLUSIONES Y AGENDA EMPÍRICA
// ============================================================================
= Conclusiones y Agenda Empírica ($d >= 2$)

Este artículo ha integrado en un marco analítico y formal unificado cuatro determinantes centrales de las trampas de pobreza bajo rendimientos crecientes: infraestructura pública ($tau_p$), burocracia improductiva ($tau_u$), fragmentación empresarial ($N_f$) y el doble riesgo de reversión política y aceleración tecnológica global (*Red Queen*). Tres conclusiones emergen con nitidez: (1) las reformas parciales son insuficientes cuando $N_f = 4$ destruye el equivalente a $40%$ de burocracia improductiva; (2) el riesgo político reversible induce una *huida precautoria hacia la seguridad* que acorta $max E_"VFI" [tau_H]$ de `3.483` a `3.444`; y (3) tolerar burocracia elevada en épocas de crecimiento lento condena al colapso en cuanto irrumpe una ola tecnológica global. La extensión de esta arquitectura a $d >= 2$ variables de estado continuas (economía abierta con deuda y riesgo soberano) se desarrolla en los Papers 3 y 4 de esta serie (`aegisecon-paper3-open2d`, `aegisecon-paper4-sovereign`).

// ============================================================================
// REFERENCIAS BIBLIOGRÁFICAS
// ============================================================================
#v(0.8em)
#heading(numbering: none)[Referencias]
#set text(size: 9.2pt)

- Abate, A., Ahmed, D., Giacobbe, M., & Peruffo, A. (2021). Formal synthesis of Lyapunov neural networks. _IEEE Control Systems Letters_, 5(3), 773--778.
- Acemoglu, D. (2005). Politics and economics in weak and strong states. _Journal of Monetary Economics_, 52(7), 1199--1226.
- Acemoglu, D. (2009). _Introduction to Modern Economic Growth_. Princeton University Press.
- Akao, K., Ishii, H., Kamihigashi, T., & Nishimura, K. (2022). Existence of an optimal path in a continuous-time nonconcave Ramsey model. _Pure and Applied Functional Analysis_, 7(6), 1939--1952.
- Akao, K., Kamihigashi, T., & Nishimura, K. (2011). Monotonicity and continuity of the critical capital stock in the Dechert--Nishimura model. _Journal of Mathematical Economics_, 47(6), 677--682.
- Alesina, A., & Tabellini, G. (1991). A positive theory of fiscal deficits and government debt. _Review of Economic Studies_, 57(3), 403--414.
- Barro, R. J. (1990). Government spending in a simple model of endogenous growth. _Journal of Political Economy_, 98(5, Part 2), S103--S125.
- Dechert, W. D., & Nishimura, K. (1983). A complete characterization of optimal growth paths in an aggregated model with a non-concave production function. _Journal of Economic Theory_, 31(2), 332--354.
- Devarajan, S., Swaroop, V., & Zou, H. (1996). The composition of public expenditure and economic growth. _Journal of Monetary Economics_, 37(2), 313--344.
- Doob, J. L. (1953). _Stochastic Processes_. Wiley.
- Futagami, K., Morita, Y., & Shibata, A. (1993). Dynamic analysis of an endogenous growth model with public capital. _Scandinavian Journal of Economics_, 95(4), 607--625.
- Garicano, L., Lelarge, C., & Van Reenen, J. (2016). Firm size distortions and the productivity distribution: Evidence from France. _American Economic Review_, 106(11), 3439--3479.
- Glomm, G., & Ravikumar, B. (1994). Public investment in infrastructure in a simple growth model. _Journal of Economic Dynamics and Control_, 18(6), 1173--1187.
- Guner, N., Ventura, G., & Xu, Y. (2008). Macroeconomic implications of size-dependent policies. _Review of Economic Dynamics_, 11(4), 721--744.
- Hernández-Lerma, O., & Lasserre, J. B. (1996). _Discrete-Time Markov Control Processes: Basic Optimality Criteria_. Springer.
- Howitt, P. (2000). Endogenous growth and cross-country income differences. _American Economic Review_, 90(4), 829--846.
- Hsieh, C.-T., & Klenow, P. J. (2009). Misallocation and manufacturing TFP in China and India. _Quarterly Journal of Economics_, 124(4), 1403--1448.
- Huangfu, Q., & Hall, J. A. J. (2018). Parallelizing the dual revised simplex method. _Mathematical Programming Computation_, 10, 119--142.
- Kamihigashi, T., & Roy, S. (2007). A nonsmooth, nonconvex model of optimal growth. _Journal of Economic Theory_, 132(1), 435--460.
- Kraay, A., & McKenzie, D. (2014). Do poverty traps exist? Assessing the evidence. _Journal of Economic Perspectives_, 28(3), 127--148.
- Kushner, H. J. (1967). _Stochastic Stability and Control_. Academic Press.
- Majumdar, M., & Mitra, T. (1982). Intertemporal allocation with a non-convex technology: The aggregative framework. _Journal of Economic Theory_, 27(1), 101--136.
- Meyn, S. P., & Tweedie, R. L. (2009). _Markov Chains and Stochastic Stability_ (2.ª ed.). Cambridge University Press.
- Milei, J., & Reidel, D. (2026). _Minimum Viable Scale: Bellman Barriers and the Economics of Survival_. Working paper (`minscale.org/paper/mvs.pdf`).
- Moore, R. E., Kearfott, R. B., & Cloud, M. J. (2009). _Introduction to Interval Analysis_. SIAM.
- Prajna, S., Jadbabaie, A., & Pappas, G. J. (2007). A framework for worst-case and stochastic safety verification using barrier certificates. _IEEE Transactions on Automatic Control_, 52(8), 1415--1428.
- Ravanbakhsh, H., & Sankaranarayanan, S. (2019). Learning control Lyapunov functions from counterexamples and demonstrations. _Autonomous Robots_, 43, 275--307.
- Restuccia, D., & Rogerson, R. (2008). Policy distortions and aggregate productivity with heterogeneous establishments. _Review of Economic Dynamics_, 11(4), 707--720.
- Rodrik, D. (1991). Policy uncertainty and private investment in developing countries. _Journal of Development Economics_, 36(2), 229--242.
- Segura, M. (2026a). _Barreras de Bellman Afiladas, Equivalencia Asintótica y Supervivencia Estocástica Certificada bajo Rendimientos Crecientes_. AegisEcon Research Series — Paper 1 / 4 (`aegisecon-paper1-mvs`).
- Segura, M. (2026c). _Trampas de Deuda, Fuga de Capitales y Escala Mínima Viable: Barreras de Bellman Bidimensionales Certificadas bajo Riesgo País y Volatilidad Política_. AegisEcon Research Series — Paper 3 / 4 (`aegisecon-paper3-open2d`).
- Segura, M. (2026d). _El Valle de la Muerte de las Reformas, Salida de Controles y Riesgo Soberano Certificado: Barreras de Bellman Bidimensionales con Transiciones Endógenas_. AegisEcon Research Series — Paper 4 / 4 (`aegisecon-paper4-sovereign`).
- Skiba, A. K. (1978). Optimal growth with a convex-concave production function. _Econometrica_, 46(3), 527--539.
- Solar-Lezama, A. (2008). _Program Synthesis by Sketching_. Tesis doctoral, UC Berkeley.
- Tucker, W. (2011). _Validated Numerics: A Short Introduction to Rigorous Computations_. Princeton University Press.
- Van Valen, L. (1973). A new evolutionary law. _Evolutionary Theory_, 1, 1--30.
- Wagener, F. O. O. (2003). Skiba points and heteroclinic bifurcations, with applications to the shallow lake system. _Journal of Economic Dynamics and Control_, 27(9), 1533--1561.

// ============================================================================
// APÉNDICE TÉCNICO
// ============================================================================
#pagebreak()
#set heading(numbering: "A.1.")
#counter(heading).update(0)
#counter(figure.where(kind: table)).update(0)
#show figure.where(kind: table): set figure(numbering: n => "A." + str(n))
#set text(size: 9.0pt)
#set par(leading: 0.46em, spacing: 0.46em)
#show heading.where(level: 2): set block(above: 0.58em, below: 0.28em)
#show math.equation: set block(above: 0.36em, below: 0.36em)

= Apéndice Técnico

== Lemas de Homogenización CES y Derivadas del Punto Silla-Nodo

Sea $F_1 (K, L) = [ (1\/2) K^(-1) + (1\/2) L^(-1) ]^(-3\/2) = (2 K L \/ (K + L))^(3\/2)$. Para todo escalar $lambda > 0$, $F_1 (lambda K, lambda L) = lambda^(3\/2) F_1 (K, L)$. Las derivadas parciales de $F_(A_e) (K, L) = A_e F_1 (K, L)$ valen:
$ partial_K F_(A_e) (K, L) = 3 A_e sqrt(2) (K^(1\/2) L^(5\/2)) / (K + L)^(5\/2), #h(16pt) partial_L F_(A_e) (K, L) = 3 A_e sqrt(2) (L^(1\/2) K^(5\/2)) / (K + L)^(5\/2). $
La bifurcación silla-nodo local ocurre en $A_"SN" = 0.099524495$, el umbral global de Skiba/Maxwell en $A_* = 0.099611121$ y el cruce numérico con la envolvente de producto medio en $A_"cross" = 0.110400460$.

== Especificación `log-PWL`, Cotas de Salida y Aritmética sin `libm`

Las tripletas `log-PWL` $(B_omega, Psi_omega, W_omega)$ de las Proposiciones 2--5 cubren $M_"pol" = [0.10, 0.18)$ ($B_omega$ constante para $K >= 0.18$), $W_omega$ sobre $[0.10, 5.5]$, y $Psi_omega$ sobre $[10^(-4), 90.0]$ con cola analítica logarítmica de pendiente $s_"hi" = eta\/(1 - beta) = 23.333dots$. Tanto `auditor/audit_standalone.py` (`Decimal` $50$ dígitos) como `rust_verifier/src/lib.rs` reducen $x = 2^m dot y$ ($y in [1, 2)$), aplican cuatro raíces cuadradas encajonadas hasta $z in [1, 2^(1\/16))$ y evalúan $2 sum_(k=0)^5 s^(2k+1)\/(2k+1)$ en $s = (z - 1)\/(z + 1)$ sumando la cota geométrica $(2 s^(13))\/(13(1 - s^2))$ con ajuste ULP dirigido.

#include "tables/es/tableA1_atlas_tiers.typ"

== Cota de Parada Opcional de Doob Acoplada a Selección Óptima

Para todo par inicial $(K_0, omega_0) in M_"pol" times Omega$, sea $tau_"exit" := inf {t >= 0 : K_t >= h_"pol"}$. El proceso detenido $Z_t := sum_(s=0)^(t-1) beta^s u(c_s, L_s) + beta^t B_(omega_t) (K_t)$ en $t <= tau_"exit"$ forma una supermartingala discreta por @eq:doob_markov. Aplicando el Teorema de Parada Opcional de Doob al tiempo acotado $tau_"exit" and T_0$ se obtiene $p_(T_0) >= epsilon.alt_0 (T_0) > 0$ y $sup E_(K_0, omega_0)[tau_"exit"] <= T_0^"opt" \/ epsilon.alt_0^"opt"$.

#include "tables/es/tableA2_flight_to_safety.typ"

== Verificación Numérica del Teorema 2 e Independencia del Desplazamiento $phi$

Evaluando el operador bidimensional sobre $E in {1.0, 2.5, 10.0}$ en $hat(K) in [10^(-4), 50.0]$ ($g_L = 0.02, g_H = 0.05, p_"wave" = 0.10, p_"end" = 0.25, tau_u = 0$), $(I - beta P)phi = (eta\/(1 - beta))log(1 + g)$ arroja $phi_L = 21.320704$ y $phi_H = 23.151232$, con residual máximo $5.68434 times 10^(-14)$.

== Protocolo de Reproducción Integral y Verificación Automatizada

Desde la raíz del repositorio (`https://github.com/lordtiva/aegisecon-paper2-institutional`):
```bash
python verify_all.py
```
Este comando ejecuta de extremo a extremo: `cargo test` en `rust_verifier/`, comprobación de cero importaciones `libm` (`python rust_verifier/build.py --check-only`), auditoría completa de los `80/80` certificados congelados con Rust, auditoría en Python puro (`--pure-python --model mvs_canonical`), pruebas adversarias (`pytest -v tests/test_audit_mutations.py`), compilación y auditoría de axiomas en Lean 4 (`lake build && lake env lean CheckAxioms.lean`), regeneración bilingüe de figuras y tablas (`--lang all`) y compilación de `paper/main_es.pdf` y `paper/main_en.pdf`.
