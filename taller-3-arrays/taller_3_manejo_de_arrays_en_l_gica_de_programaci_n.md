# Taller 3: Manejo de arrays en lógica de programación

**Estudiante:** Lorena Acuña  
**Documento:** 1141319270  
**Programa:** Análisis y Desarrollo de Software  
**Ficha:** 3601847  
**Fecha:** 27/11/2026

## Parte 1. Resumen

Un arreglo es un conjunto de datos del mismo tipo que se guardan bajo un mismo nombre. En vez de crear una variable para cada nota, por ejemplo, puedo crear un vector `notas` y guardar todas las notas en posiciones diferentes. Para acceder a un dato uso un índice, que es un número entero que indica la posición.

Todo arreglo tiene un nombre, una dimensión, un índice y un tamaño. La dimensión es la cantidad de posiciones que reservo, y no conviene exagerarla porque se desperdicia memoria. Los datos deben ser del mismo tipo: no puedo guardar en un vector de enteros una cadena de texto.

Trejos Buriticá lo explica como una fila de personas en un banco: si el cajero dice “pase la quinta persona”, todos saben que se refiere a la que está en la posición 5. Con los arreglos pasa algo parecido: `notas[3]` es la nota que está en la tercera posición.

Hay dos tipos principales. Un **vector** es un arreglo de una sola dimensión, así que necesita un solo índice, por ejemplo `notas[5]`. Una **matriz** es un arreglo de dos dimensiones, organizado en filas y columnas, y necesita dos índices: `tabla[2,4]` sería el dato de la fila 2 y la columna 4. En PSeInt los índices empiezan en 1, y las matrices se escriben con corchetes y coma, no con dos corchetes separados.

Los arreglos se recorren con ciclos. Para un vector basta un `Para`; para una matriz se necesitan dos `Para`, uno para las filas y otro para las columnas.

## Parte 2. Ejercicios resueltos

### Ejercicio 1. Llenar y mostrar un vector

Creé un vector de 8 enteros. Primero lo lleno con un ciclo y después lo recorro otra vez para mostrar los datos en el mismo orden.

```pseint
Algoritmo Llenar_Mostrar_Vector
    Definir vec Como Entero;
    Definir i Como Entero;
    Dimension vec[8];

    Para i <- 1 Hasta 8 Con Paso 1 Hacer
        Escribir "Digite el numero ", i, ":";
        Leer vec[i];
    FinPara

    Escribir "Elementos ingresados:";
    Para i <- 1 Hasta 8 Con Paso 1 Hacer
        Escribir vec[i];
    FinPara
FinAlgoritmo
```

**Prueba de escritorio.** Entrada: 5, 12, 8, 3, 9, 1, 7, 4.

| `i` | `vec[i]` | Pantalla |
|---:|---:|---|
| 1 | 5 | 5 |
| 2 | 12 | 12 |
| 3 | 8 | 8 |
| 4 | 3 | 3 |
| 5 | 9 | 9 |
| 6 | 1 | 1 |
| 7 | 7 | 7 |
| 8 | 4 | 4 |

### Ejercicio 2. Suma de un vector

Usé un vector de 6 reales y una variable `suma` que empieza en 0. Cada vez que leo un número, lo voy sumando.

```pseint
Algoritmo Suma_Vector
    Definir numeros, suma Como Real;
    Definir i Como Entero;
    Dimension numeros[6];

    suma <- 0;

    Para i <- 1 Hasta 6 Con Paso 1 Hacer
        Escribir "Digite el numero real ", i, ":";
        Leer numeros[i];
        suma <- suma + numeros[i];
    FinPara

    Escribir "La suma total es: ", suma;
FinAlgoritmo
```

**Prueba de escritorio.** Entrada: 1.5, 2.0, 3.5, 4.0, 1.0, 2.5.

| `i` | `numeros[i]` | `suma` |
|---:|---:|---:|
| 1 | 1.5 | 1.5 |
| 2 | 2.0 | 3.5 |
| 3 | 3.5 | 7.0 |
| 4 | 4.0 | 11.0 |
| 5 | 1.0 | 12.0 |
| 6 | 2.5 | 14.5 |

La suma es 14.5.

### Ejercicio 3. Contar números pares e impares

Para saber si un número es par uso `MOD 2`. Si el residuo es 0, es par; si no, es impar. Uso dos contadores.

```pseint
Algoritmo Contar_Pares_Impares
    Definir datos Como Entero;
    Definir i, pares, impares Como Entero;
    Dimension datos[10];

    pares <- 0;
    impares <- 0;

    Para i <- 1 Hasta 10 Con Paso 1 Hacer
        Escribir "Digite el numero ", i, ":";
        Leer datos[i];

        Si (datos[i] MOD 2) = 0 Entonces
            pares <- pares + 1;
        Sino
            impares <- impares + 1;
        FinSi
    FinPara

    Escribir "Cantidad de pares: ", pares;
    Escribir "Cantidad de impares: ", impares;
FinAlgoritmo
```

**Prueba de escritorio.** Entrada: 2, 5, 8, 11, 14, 17, 20, 3, 6, 9.

| `i` | `datos[i]` | `datos[i] MOD 2` | `pares` | `impares` |
|---:|---:|---:|---:|---:|
| 1 | 2 | 0 | 1 | 0 |
| 2 | 5 | 1 | 1 | 1 |
| 3 | 8 | 0 | 2 | 1 |
| 4 | 11 | 1 | 2 | 2 |
| 5 | 14 | 0 | 3 | 2 |
| 6 | 17 | 1 | 3 | 3 |
| 7 | 20 | 0 | 4 | 3 |
| 8 | 3 | 1 | 4 | 4 |
| 9 | 6 | 0 | 5 | 4 |
| 10 | 9 | 1 | 5 | 5 |

Hay 5 pares y 5 impares.

### Ejercicio 4. Promedio de un vector

Las notas y el promedio son reales. Voy sumando las notas mientras las leo y al final divido entre 5.

```pseint
Algoritmo Promedio_Notas
    Definir notas, suma, promedio Como Real;
    Definir i Como Entero;
    Dimension notas[5];

    suma <- 0;

    Para i <- 1 Hasta 5 Con Paso 1 Hacer
        Escribir "Digite la nota ", i, ":";
        Leer notas[i];
        suma <- suma + notas[i];
    FinPara

    promedio <- suma / 5;

    Escribir "El promedio es: ", promedio;
FinAlgoritmo
```

**Prueba de escritorio.** Entrada: 4.0, 3.5, 5.0, 4.5, 3.0.

| `i` | `notas[i]` | `suma` |
|---:|---:|---:|
| 1 | 4.0 | 4.0 |
| 2 | 3.5 | 7.5 |
| 3 | 5.0 | 12.5 |
| 4 | 4.5 | 17.0 |
| 5 | 3.0 | 20.0 |

El promedio es 20.0 / 5 = 4.0.

### Ejercicio 5. Mostrar en orden inverso

Para recorrer al revés uso un `Para` con paso -1, desde 7 hasta 1.

```pseint
Algoritmo Mostrar_Inverso
    Definir vec Como Entero;
    Definir i Como Entero;
    Dimension vec[7];

    Para i <- 1 Hasta 7 Con Paso 1 Hacer
        Escribir "Digite el numero ", i, ":";
        Leer vec[i];
    FinPara

    Escribir "Vector en orden inverso:";
    Para i <- 7 Hasta 1 Con Paso -1 Hacer
        Escribir vec[i];
    FinPara
FinAlgoritmo
```

**Prueba de escritorio.** Vector: 10, 20, 30, 40, 50, 60, 70.

| `i` | `vec[i]` | Pantalla |
|---:|---:|---|
| 7 | 70 | 70 |
| 6 | 60 | 60 |
| 5 | 50 | 50 |
| 4 | 40 | 40 |
| 3 | 30 | 30 |
| 2 | 20 | 20 |
| 1 | 10 | 10 |

### Ejercicio 6. Buscar el menor y su posición

Guardo el primer elemento como menor y su posición como 1. Después comparo con los demás y actualizo si encuentro uno más pequeño.

```pseint
Algoritmo Buscar_Menor
    Definir vec Como Entero;
    Definir i, menor, pos Como Entero;
    Dimension vec[8];

    Para i <- 1 Hasta 8 Con Paso 1 Hacer
        Escribir "Digite el numero ", i, ":";
        Leer vec[i];
    FinPara

    menor <- vec[1];
    pos <- 1;

    Para i <- 2 Hasta 8 Con Paso 1 Hacer
        Si vec[i] < menor Entonces
            menor <- vec[i];
            pos <- i;
        FinSi
    FinPara

    Escribir "El menor es ", menor, " y esta en la posicion ", pos;
FinAlgoritmo
```

**Prueba de escritorio.** Vector: 15, 8, 22, 4, 19, 4, 11, 30.

| `i` | `vec[i]` | `vec[i] < menor` | `menor` | `pos` |
|---:|---:|---|---:|---:|
| inicio | - | - | 15 | 1 |
| 2 | 8 | Verdadero | 8 | 2 |
| 3 | 22 | Falso | 8 | 2 |
| 4 | 4 | Verdadero | 4 | 4 |
| 5 | 19 | Falso | 4 | 4 |
| 6 | 4 | Falso | 4 | 4 |
| 7 | 11 | Falso | 4 | 4 |
| 8 | 30 | Falso | 4 | 4 |

El menor es 4 y está en la posición 4. Como el 4 se repite en la posición 6, el programa se queda con la primera.

### Ejercicio 7. Contar un valor específico

Leo los 10 números, pido el valor a buscar y recorro el vector contando cuántas veces aparece.

```pseint
Algoritmo Contar_Ocurrencias
    Definir vec Como Entero;
    Definir i, buscado, contador Como Entero;
    Dimension vec[10];

    Para i <- 1 Hasta 10 Con Paso 1 Hacer
        Escribir "Digite el numero ", i, ":";
        Leer vec[i];
    FinPara

    Escribir "Digite el numero que desea buscar:";
    Leer buscado;

    contador <- 0;

    Para i <- 1 Hasta 10 Con Paso 1 Hacer
        Si vec[i] = buscado Entonces
            contador <- contador + 1;
        FinSi
    FinPara

    Escribir "El numero ", buscado, " aparece ", contador, " veces.";
FinAlgoritmo
```

**Prueba de escritorio.** Vector: 3, 7, 3, 1, 9, 3, 2, 8, 3, 5. Buscado: 3.

| `i` | `vec[i]` | `vec[i] = 3` | `contador` |
|---:|---:|---|---:|
| 1 | 3 | Verdadero | 1 |
| 2 | 7 | Falso | 1 |
| 3 | 3 | Verdadero | 2 |
| 4 | 1 | Falso | 2 |
| 5 | 9 | Falso | 2 |
| 6 | 3 | Verdadero | 3 |
| 7 | 2 | Falso | 3 |
| 8 | 8 | Falso | 3 |
| 9 | 3 | Verdadero | 4 |
| 10 | 5 | Falso | 4 |

El número 3 aparece 4 veces.

### Ejercicio 8. Vector de factoriales

Leo 5 números y calculo el factorial de cada uno en otro vector. Si el número es negativo, no calculo el factorial y guardo 0, porque el factorial de un negativo no está definido.

```pseint
Algoritmo Vector_Factoriales
    Definir nums, fact Como Entero;
    Definir i, j, f Como Entero;
    Dimension nums[5];
    Dimension fact[5];

    Para i <- 1 Hasta 5 Con Paso 1 Hacer
        Escribir "Digite el numero ", i, ":";
        Leer nums[i];

        Si nums[i] < 0 Entonces
            fact[i] <- 0;
            Escribir "El factorial de un negativo no esta definido.";
        Sino
            f <- 1;
            Para j <- 1 Hasta nums[i] Con Paso 1 Hacer
                f <- f * j;
            FinPara
            fact[i] <- f;
        FinSi
    FinPara

    Escribir "Numero | Factorial";
    Para i <- 1 Hasta 5 Con Paso 1 Hacer
        Escribir nums[i], " | ", fact[i];
    FinPara
FinAlgoritmo
```

**Prueba de escritorio.** Entrada: 3, 4, 5, 0, 2.

| `i` | `nums[i]` | Cálculo | `fact[i]` |
|---:|---:|---|---:|
| 1 | 3 | 1 × 2 × 3 | 6 |
| 2 | 4 | 1 × 2 × 3 × 4 | 24 |
| 3 | 5 | 1 × 2 × 3 × 4 × 5 | 120 |
| 4 | 0 | El ciclo no se ejecuta | 1 |
| 5 | 2 | 1 × 2 | 2 |

Si se ingresa un número negativo, por ejemplo -2, el programa avisa que el factorial no está definido y guarda 0. Para números mayores a 12 el factorial puede desbordar el entero; en ese caso habría que usar `Real` o limitar la entrada.

### Ejercicio 9. Invertir un vector en otro vector

Para invertir uso la fórmula `7 - i`. Cuando `i` vale 1, tomo la posición 6; cuando vale 2, tomo la 5, y así hasta la 1.

```pseint
Algoritmo Invertir_Vector
    Definir original, invertido Como Entero;
    Definir i Como Entero;
    Dimension original[6];
    Dimension invertido[6];

    Para i <- 1 Hasta 6 Con Paso 1 Hacer
        Escribir "Digite el numero ", i, ":";
        Leer original[i];
    FinPara

    Para i <- 1 Hasta 6 Con Paso 1 Hacer
        invertido[i] <- original[7 - i];
    FinPara

    Escribir "Original | Invertido";
    Para i <- 1 Hasta 6 Con Paso 1 Hacer
        Escribir original[i], " | ", invertido[i];
    FinPara
FinAlgoritmo
```

**Prueba de escritorio.** Original: 10, 20, 30, 40, 50, 60.

| `i` | `7 - i` | `original[7 - i]` | `invertido[i]` |
|---:|---:|---:|---:|
| 1 | 6 | 60 | 60 |
| 2 | 5 | 50 | 50 |
| 3 | 4 | 40 | 40 |
| 4 | 3 | 30 | 30 |
| 5 | 2 | 20 | 20 |
| 6 | 1 | 10 | 10 |

### Ejercicio 10. Suma de vectores

Leo dos vectores de 5 elementos y guardo la suma de cada posición en un tercer vector.

```pseint
Algoritmo Suma_Dos_Vectores
    Definir a, b, c Como Entero;
    Definir i Como Entero;
    Dimension a[5];
    Dimension b[5];
    Dimension c[5];

    Escribir "Vector A:";
    Para i <- 1 Hasta 5 Con Paso 1 Hacer
        Escribir "A[", i, "]:";
        Leer a[i];
    FinPara

    Escribir "Vector B:";
    Para i <- 1 Hasta 5 Con Paso 1 Hacer
        Escribir "B[", i, "]:";
        Leer b[i];
    FinPara

    Escribir "Vector C:";
    Para i <- 1 Hasta 5 Con Paso 1 Hacer
        c[i] <- a[i] + b[i];
        Escribir "C[", i, "] = ", c[i];
    FinPara
FinAlgoritmo
```

**Prueba de escritorio.** `a = [2, 4, 6, 8, 10]`, `b = [1, 3, 5, 7, 9]`.

| `i` | `a[i]` | `b[i]` | `c[i]` |
|---:|---:|---:|---:|
| 1 | 2 | 1 | 3 |
| 2 | 4 | 3 | 7 |
| 3 | 6 | 5 | 11 |
| 4 | 8 | 7 | 15 |
| 5 | 10 | 9 | 19 |

### Ejercicio 11. Llenar y mostrar una matriz

Aquí usé dos ciclos: uno para las filas y otro para las columnas. En PSeInt la matriz se declara `Dimension mat[3,3]` y se accede con `mat[i,j]`.

```pseint
Algoritmo Llenar_Mostrar_Matriz
    Definir mat Como Entero;
    Definir i, j Como Entero;
    Dimension mat[3,3];

    Para i <- 1 Hasta 3 Con Paso 1 Hacer
        Para j <- 1 Hasta 3 Con Paso 1 Hacer
            Escribir "Digite el valor [", i, ",", j, "]:";
            Leer mat[i,j];
        FinPara
    FinPara

    Escribir "Matriz resultante:";
    Para i <- 1 Hasta 3 Con Paso 1 Hacer
        Para j <- 1 Hasta 3 Con Paso 1 Hacer
            Escribir Sin Saltar mat[i,j], "  ";
        FinPara
        Escribir "";
    FinPara
FinAlgoritmo
```

**Prueba de escritorio.** Entrada: 1, 2, 3, 4, 5, 6, 7, 8, 9.

| Fila `i` | Columna 1 | Columna 2 | Columna 3 | Salida |
|---:|---:|---:|---:|---|
| 1 | 1 | 2 | 3 | 1  2  3 |
| 2 | 4 | 5 | 6 | 4  5  6 |
| 3 | 7 | 8 | 9 | 7  8  9 |

### Ejercicio 12. Suma de filas y columnas

Para las filas recorro cada fila y sumo sus columnas. Para las columnas hago lo contrario: recorro cada columna y sumo sus filas.

```pseint
Algoritmo Suma_Filas_Columnas
    Definir mat Como Entero;
    Definir i, j, suma_fila, suma_col Como Entero;
    Dimension mat[4,4];

    Para i <- 1 Hasta 4 Con Paso 1 Hacer
        Para j <- 1 Hasta 4 Con Paso 1 Hacer
            Escribir "Digite el valor [", i, ",", j, "]:";
            Leer mat[i,j];
        FinPara
    FinPara

    Para i <- 1 Hasta 4 Con Paso 1 Hacer
        suma_fila <- 0;
        Para j <- 1 Hasta 4 Con Paso 1 Hacer
            suma_fila <- suma_fila + mat[i,j];
        FinPara
        Escribir "Suma de la fila ", i, ": ", suma_fila;
    FinPara

    Para j <- 1 Hasta 4 Con Paso 1 Hacer
        suma_col <- 0;
        Para i <- 1 Hasta 4 Con Paso 1 Hacer
            suma_col <- suma_col + mat[i,j];
        FinPara
        Escribir "Suma de la columna ", j, ": ", suma_col;
    FinPara
FinAlgoritmo
```

**Prueba de escritorio.** Matriz con los números del 1 al 16:

| | Col 1 | Col 2 | Col 3 | Col 4 | Suma fila |
|---|---:|---:|---:|---:|---:|
| Fila 1 | 1 | 2 | 3 | 4 | 10 |
| Fila 2 | 5 | 6 | 7 | 8 | 26 |
| Fila 3 | 9 | 10 | 11 | 12 | 42 |
| Fila 4 | 13 | 14 | 15 | 16 | 58 |
| Suma columna | 28 | 32 | 36 | 40 | |

### Ejercicio 13. Buscar un valor en una matriz

Recorro la matriz y comparo cada dato con el número buscado. Si lo encuentro, muestro la fila y la columna, y al final reviso la variable `encontrado` para saber si debo mostrar el mensaje de que no está.

```pseint
Algoritmo Buscar_En_Matriz
    Definir mat Como Entero;
    Definir i, j, buscado Como Entero;
    Definir encontrado Como Logico;
    Dimension mat[3,3];

    Para i <- 1 Hasta 3 Con Paso 1 Hacer
        Para j <- 1 Hasta 3 Con Paso 1 Hacer
            Escribir "Digite el valor [", i, ",", j, "]:";
            Leer mat[i,j];
        FinPara
    FinPara

    Escribir "Digite el numero a buscar:";
    Leer buscado;

    encontrado <- Falso;

    Para i <- 1 Hasta 3 Con Paso 1 Hacer
        Para j <- 1 Hasta 3 Con Paso 1 Hacer
            Si mat[i,j] = buscado Entonces
                Escribir "Encontrado en fila ", i, ", columna ", j;
                encontrado <- Verdadero;
            FinSi
        FinPara
    FinPara

    Si NO (encontrado) Entonces
        Escribir "El numero no esta en la matriz.";
    FinSi
FinAlgoritmo
```

**Prueba de escritorio.** Matriz:

| | Col 1 | Col 2 | Col 3 |
|---|---:|---:|---:|
| Fila 1 | 4 | 8 | 2 |
| Fila 2 | 9 | 5 | 1 |
| Fila 3 | 7 | 3 | 6 |

Buscado: 5. Se encuentra en la fila 2, columna 2. El programa muestra `Encontrado en fila 2, columna 2` y no muestra el mensaje de error.

### Ejercicio 14. Transponer una matriz

La transpuesta cambia filas por columnas. El dato que está en `original[i,j]` pasa a `transpuesta[j,i]`. Aproveché el mismo ciclo de lectura para llenar la transpuesta.

```pseint
Algoritmo Transponer_Matriz
    Definir original, transpuesta Como Entero;
    Definir i, j Como Entero;
    Dimension original[3,3];
    Dimension transpuesta[3,3];

    Para i <- 1 Hasta 3 Con Paso 1 Hacer
        Para j <- 1 Hasta 3 Con Paso 1 Hacer
            Escribir "Digite el valor [", i, ",", j, "]:";
            Leer original[i,j];
            transpuesta[j,i] <- original[i,j];
        FinPara
    FinPara

    Escribir "Matriz original:";
    Para i <- 1 Hasta 3 Con Paso 1 Hacer
        Para j <- 1 Hasta 3 Con Paso 1 Hacer
            Escribir Sin Saltar original[i,j], "  ";
        FinPara
        Escribir "";
    FinPara

    Escribir "Matriz transpuesta:";
    Para i <- 1 Hasta 3 Con Paso 1 Hacer
        Para j <- 1 Hasta 3 Con Paso 1 Hacer
            Escribir Sin Saltar transpuesta[i,j], "  ";
        FinPara
        Escribir "";
    FinPara
FinAlgoritmo
```

**Prueba de escritorio.** Original: 1, 2, 3, 4, 5, 6, 7, 8, 9.

| `[i,j]` | Valor | `[j,i]` | Transpuesta |
|---|---:|---|---|
| [1,1] | 1 | [1,1] | 1 |
| [1,2] | 2 | [2,1] | 2 |
| [1,3] | 3 | [3,1] | 3 |
| [2,1] | 4 | [1,2] | 4 |
| [2,2] | 5 | [2,2] | 5 |
| [2,3] | 6 | [3,2] | 6 |
| [3,1] | 7 | [1,3] | 7 |
| [3,2] | 8 | [2,3] | 8 |
| [3,3] | 9 | [3,3] | 9 |

La matriz transpuesta queda:

| | Col 1 | Col 2 | Col 3 |
|---|---:|---:|---:|
| Fila 1 | 1 | 4 | 7 |
| Fila 2 | 2 | 5 | 8 |
| Fila 3 | 3 | 6 | 9 |

### Ejercicio 15. Contar números primos en una matriz

Para saber si un número es primo cuento cuántos divisores tiene. Si tiene exactamente 2 divisores (el 1 y él mismo), es primo. El 1 y los negativos no los cuento.

```pseint
Algoritmo Contar_Primos_Matriz
    Definir mat Como Entero;
    Definir i, j, k, divisores, total_primos Como Entero;
    Dimension mat[4,4];

    total_primos <- 0;

    Para i <- 1 Hasta 4 Con Paso 1 Hacer
        Para j <- 1 Hasta 4 Con Paso 1 Hacer
            Escribir "Digite el valor [", i, ",", j, "]:";
            Leer mat[i,j];

            Si mat[i,j] > 1 Entonces
                divisores <- 0;
                Para k <- 1 Hasta mat[i,j] Con Paso 1 Hacer
                    Si (mat[i,j] MOD k) = 0 Entonces
                        divisores <- divisores + 1;
                    FinSi
                FinPara

                Si divisores = 2 Entonces
                    total_primos <- total_primos + 1;
                FinSi
            FinSi
        FinPara
    FinPara

    Escribir "Total de numeros primos: ", total_primos;
FinAlgoritmo
```

**Prueba de escritorio.** Matriz con los números del 1 al 16:

| | Col 1 | Col 2 | Col 3 | Col 4 |
|---|---:|---:|---:|---:|
| Fila 1 | 1 | 2 | 3 | 4 |
| Fila 2 | 5 | 6 | 7 | 8 |
| Fila 3 | 9 | 10 | 11 | 12 |
| Fila 4 | 13 | 14 | 15 | 16 |

Los primos son 2, 3, 5, 7, 11 y 13. En total hay 6 números primos.

## Parte 3. Reflexión

Lo que más me costó fue entender las matrices. Al principio escribía `mat[i][j]`, como en otros lenguajes, y en PSeInt me marcaba error; después entendí que se escribe `mat[i,j]`. También me confundía con los ciclos anidados, porque si uno se equivoca en el orden de `i` y `j`, la matriz se llena al revés.

Para comprobar los ejercicios hice pruebas de escritorio con pocos datos, porque con 10 o 16 números es fácil perderse. Así pude ver que el acumulador de la suma debe empezar en 0, que el contador de pares debe empezar en 0 y que el factorial de 0 es 1. Aprendí que los arreglos sirven para no repetir variables y que los ciclos son los que hacen el trabajo de recorrerlos.
