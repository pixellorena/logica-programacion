# Taller 5: Pruebas de escritorio en lógica de programación

**Estudiante:** Lorena Acuña  
**Documento:** 1141319270  
**Programa:** Análisis y Desarrollo de Software  
**Ficha:** 3601847  
**Fecha:** 27/11/2026

## Parte 1. ¿Qué es una prueba de escritorio?

Una prueba de escritorio es hacer de cuenta que uno es el computador. Se toma el algoritmo y se ejecuta paso por paso, sin saltarse instrucciones y sin adivinar resultados. En una tabla se van anotando los valores de las variables y lo que aparece en pantalla.

Trejos Buriticá dice que la prueba de escritorio es “la simulación de la puesta en marcha de un algoritmo”. También afirma que un algoritmo al que no se le ha hecho una prueba rigurosa no es más que un conjunto de órdenes que pueden estar incoherentes. Por eso no basta con que el pseudocódigo se vea bonito: hay que comprobar qué pasa con datos concretos.

Sirve para detectar errores antes de programar. A veces uno cree que un ciclo va a terminar bien, pero al hacer la tabla se da cuenta de que el contador nunca cambia o de que la condición está al revés. Corregir eso en papel es mucho más fácil que corregirlo después en el computador.

Para hacerla necesito el algoritmo, una tabla de memoria, un espacio para la pantalla y valores de entrada. Lo importante es no “razonar” de más: hay que seguir las instrucciones como si uno fuera la máquina.

## Parte 2. Ejercicios resueltos

### Ejercicio 1. Área de un círculo

```pseint
Algoritmo Area_Circulo
    Definir radio, area, pi Como Real;

    pi <- 3.1416;

    Escribir "Digite el radio del circulo:";
    Leer radio;

    area <- pi * radio * radio;

    Escribir "El area es: ", area;
FinAlgoritmo
```

**Prueba de escritorio con radio = 5.**

| Paso | Instrucción | `pi` | `radio` | `area` | Pantalla |
|---:|---|---:|---:|---:|---|
| 1 | `pi <- 3.1416` | 3.1416 | - | - | (vacía) |
| 2 | `Escribir "Digite el radio..."` | 3.1416 | - | - | Digite el radio del circulo: |
| 3 | `Leer radio` | 3.1416 | 5 | - | Digite el radio del circulo: |
| 4 | `area <- pi * radio * radio` | 3.1416 | 5 | 78.54 | Digite el radio del circulo: |
| 5 | `Escribir "El area es: ", area` | 3.1416 | 5 | 78.54 | Digite el radio del circulo: / El area es: 78.54 |

El cálculo manual es 3.1416 × 5 × 5 = 78.54. El algoritmo sí cumple el objetivo.

### Ejercicio 2. Determinar el mayor de dos números

```pseint
Algoritmo Mayor_Dos_Numeros
    Definir a, b Como Entero;

    Escribir "Digite el primer numero:";
    Leer a;
    Escribir "Digite el segundo numero:";
    Leer b;

    Si a > b Entonces
        Escribir "El mayor es: ", a;
    Sino
        Si a = b Entonces
            Escribir "Los dos numeros son iguales.";
        Sino
            Escribir "El mayor es: ", b;
        FinSi
    FinSi
FinAlgoritmo
```

**Caso 1: a = 10, b = 7.**

| Paso | Instrucción | `a` | `b` | Pantalla |
|---:|---|---:|---:|---|
| 1 | `Leer a` | 10 | - | Digite el primer numero: |
| 2 | `Leer b` | 10 | 7 | Digite el segundo numero: |
| 3 | `Si a > b` → 10 > 7 | 10 | 7 | (sin cambios) |
| 4 | `Escribir "El mayor es: ", a` | 10 | 7 | El mayor es: 10 |

**Caso 2: a = 3, b = 12.**

| Paso | Instrucción | `a` | `b` | Pantalla |
|---:|---|---:|---:|---|
| 1 | `Leer a` | 3 | - | Digite el primer numero: |
| 2 | `Leer b` | 3 | 12 | Digite el segundo numero: |
| 3 | `Si a > b` → 3 > 12 es falso | 3 | 12 | (sin cambios) |
| 4 | `Si a = b` → 3 = 12 es falso | 3 | 12 | (sin cambios) |
| 5 | `Escribir "El mayor es: ", b` | 3 | 12 | El mayor es: 12 |

En los dos casos el algoritmo muestra el número correcto. Si `a = b`, ahora muestra que los dos números son iguales, en vez de decir que uno es el mayor.

### Ejercicio 3. Suma de los primeros N números

```pseint
Algoritmo Suma_N_Numeros
    Definir n, i, suma Como Entero;

    Escribir "Digite un numero entero positivo:";
    Leer n;

    Si n < 1 Entonces
        Escribir "El numero debe ser positivo.";
    Sino
        suma <- 0;
        Para i <- 1 Hasta n Con Paso 1 Hacer
            suma <- suma + i;
        FinPara
        Escribir "La suma de 1 a ", n, " es: ", suma;
    FinSi
FinAlgoritmo
```

**Prueba de escritorio con n = 5.**

| Paso | Instrucción | `n` | `i` | `suma` | Pantalla |
|---:|---|---:|---:|---:|---|
| 1 | `Leer n` | 5 | - | - | Digite un numero entero positivo: |
| 2 | `suma <- 0` | 5 | - | 0 | (sin cambios) |
| 3 | `i <- 1` | 5 | 1 | 0 | (sin cambios) |
| 4 | `suma <- suma + i` | 5 | 1 | 1 | (sin cambios) |
| 5 | `i <- 2` | 5 | 2 | 1 | (sin cambios) |
| 6 | `suma <- suma + i` | 5 | 2 | 3 | (sin cambios) |
| 7 | `i <- 3` | 5 | 3 | 3 | (sin cambios) |
| 8 | `suma <- suma + i` | 5 | 3 | 6 | (sin cambios) |
| 9 | `i <- 4` | 5 | 4 | 6 | (sin cambios) |
| 10 | `suma <- suma + i` | 5 | 4 | 10 | (sin cambios) |
| 11 | `i <- 5` | 5 | 5 | 10 | (sin cambios) |
| 12 | `suma <- suma + i` | 5 | 5 | 15 | (sin cambios) |
| 13 | `i <- 6`, sale del ciclo | 5 | 6 | 15 | La suma de 1 a 5 es: 15 |

La suma es 15. Si `n = 1`, el ciclo se ejecuta una vez y la suma es 1.

### Ejercicio 4. Contar números pares e impares en un vector

```pseint
Algoritmo Contar_Pares_Impares
    Definir v Como Entero;
    Definir i, pares, impares Como Entero;
    Dimension v[5];

    Para i <- 1 Hasta 5 Con Paso 1 Hacer
        Escribir "Digite el numero ", i, ":";
        Leer v[i];
    FinPara

    pares <- 0;
    impares <- 0;

    Para i <- 1 Hasta 5 Con Paso 1 Hacer
        Si (v[i] MOD 2) = 0 Entonces
            pares <- pares + 1;
        Sino
            impares <- impares + 1;
        FinSi
    FinPara

    Escribir "Cantidad de pares: ", pares;
    Escribir "Cantidad de impares: ", impares;
FinAlgoritmo
```

**Prueba de escritorio con v = [8, 3, 10, 7, 2].**

| Paso | Instrucción | `i` | `v` | `pares` | `impares` | Pantalla |
|---:|---|---:|---|---:|---:|---|
| 1 | Lectura | 1 | [8, -, -, -, -] | - | - | Digite el numero 1: |
| 2 | Lectura | 2 | [8, 3, -, -, -] | - | - | Digite el numero 2: |
| 3 | Lectura | 3 | [8, 3, 10, -, -] | - | - | Digite el numero 3: |
| 4 | Lectura | 4 | [8, 3, 10, 7, -] | - | - | Digite el numero 4: |
| 5 | Lectura | 5 | [8, 3, 10, 7, 2] | - | - | Digite el numero 5: |
| 6 | `pares <- 0`, `impares <- 0` | 6 | [8, 3, 10, 7, 2] | 0 | 0 | (sin cambios) |
| 7 | `v[1] MOD 2 = 0` → 8 es par | 1 | [8, 3, 10, 7, 2] | 1 | 0 | (sin cambios) |
| 8 | `v[2] MOD 2 = 0` → 3 no es par | 2 | [8, 3, 10, 7, 2] | 1 | 1 | (sin cambios) |
| 9 | `v[3] MOD 2 = 0` → 10 es par | 3 | [8, 3, 10, 7, 2] | 2 | 1 | (sin cambios) |
| 10 | `v[4] MOD 2 = 0` → 7 no es par | 4 | [8, 3, 10, 7, 2] | 2 | 2 | (sin cambios) |
| 11 | `v[5] MOD 2 = 0` → 2 es par | 5 | [8, 3, 10, 7, 2] | 3 | 2 | (sin cambios) |
| 12 | Fin del ciclo | 6 | [8, 3, 10, 7, 2] | 3 | 2 | Cantidad de pares: 3 / Cantidad de impares: 2 |

Hay 3 pares (8, 10, 2) y 2 impares (3, 7). El algoritmo cumple el objetivo.

### Ejercicio 5. Validar contraseña con 3 intentos

```pseint
Algoritmo Login
    Definir password Como Cadena;
    Definir intentos Como Entero;
    Definir acceso Como Logico;

    intentos <- 0;
    acceso <- Falso;

    Mientras intentos < 3 Y NO (acceso) Hacer
        Escribir "Digite la contrasena:";
        Leer password;

        Si password = "12345" Entonces
            acceso <- Verdadero;
        Sino
            intentos <- intentos + 1;
            Escribir "Contrasena incorrecta. Intento ", intentos, " de 3";
        FinSi
    FinMientras

    Si acceso Entonces
        Escribir "Bienvenido";
    Sino
        Escribir "Cuenta bloqueada";
    FinSi
FinAlgoritmo
```

**Caso 1: el usuario ingresa “12345” en el primer intento.**

| Paso | Instrucción | `password` | `intentos` | `acceso` | Pantalla |
|---:|---|---:|---:|---|---|
| 1 | `intentos <- 0`, `acceso <- Falso` | - | 0 | Falso | (vacía) |
| 2 | `Mientras 0 < 3 Y NO Falso` | - | 0 | Falso | (vacía) |
| 3 | `Leer password` | 12345 | 0 | Falso | Digite la contrasena: |
| 4 | `password = "12345"` → verdadero | 12345 | 0 | Falso | (sin cambios) |
| 5 | `acceso <- Verdadero` | 12345 | 0 | Verdadero | (sin cambios) |
| 6 | Vuelve al `Mientras`: `0 < 3 Y NO Verdadero` → falso | 12345 | 0 | Verdadero | (sin cambios) |
| 7 | `Si acceso` → verdadero | 12345 | 0 | Verdadero | Bienvenido |

**Caso 2: el usuario ingresa “111”, “222” y “333”.**

| Paso | Instrucción | `password` | `intentos` | `acceso` | Pantalla |
|---:|---|---:|---:|---|---|
| 1 | `intentos <- 0`, `acceso <- Falso` | - | 0 | Falso | (vacía) |
| 2 | `Leer password` | 111 | 0 | Falso | Digite la contrasena: |
| 3 | `password = "12345"` → falso; `intentos <- 1` | 111 | 1 | Falso | Contrasena incorrecta. Intento 1 de 3 |
| 4 | `Leer password` | 222 | 1 | Falso | Digite la contrasena: |
| 5 | `password = "12345"` → falso; `intentos <- 2` | 222 | 2 | Falso | Contrasena incorrecta. Intento 2 de 3 |
| 6 | `Leer password` | 333 | 2 | Falso | Digite la contrasena: |
| 7 | `password = "12345"` → falso; `intentos <- 3` | 333 | 3 | Falso | Contrasena incorrecta. Intento 3 de 3 |
| 8 | Vuelve al `Mientras`: `3 < 3` → falso | 333 | 3 | Falso | (sin cambios) |
| 9 | `Si acceso` → falso | 333 | 3 | Falso | Cuenta bloqueada |

En el primer caso aparece “Bienvenido”. En el segundo aparecen los tres mensajes de error y al final “Cuenta bloqueada”. El algoritmo sí cumple el objetivo.

## Parte 3. Reflexión

Hacer estas pruebas de escritorio me hizo ver que uno se equivoca más de lo que cree. Varias veces pensé que un ciclo iba a dar el resultado correcto, pero al llenar la tabla me di cuenta de que el contador no cambiaba o de que la condición se evaluaba al revés. También entendí que el caso de `a = b` no estaba contemplado en el algoritmo original y que era mejor agregarlo.

Lo que más me sirvió fue usar pocos datos y anotar todo. No hay que confiar en la memoria ni en “yo creo que da 15”; hay que escribir cada paso. Así el error aparece antes de estar frente al computador.
