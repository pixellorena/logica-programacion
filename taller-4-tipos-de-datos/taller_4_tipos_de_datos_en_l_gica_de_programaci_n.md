# Taller 4: Tipos de datos en lógica de programación

**Estudiante:** Lorena Acuña  
**Documento:** 1141319270  
**Programa:** Análisis y Desarrollo de Software  
**Ficha:** 3601847  
**Fecha:** 27/11/2026

## Parte 1. Resumen

Un tipo de dato es la clase de información que puedo guardar en una variable. No es lo mismo guardar una edad que un nombre o una nota con decimales. Si escojo mal el tipo, el programa puede perder información, mostrar resultados raros o marcar error.

En el libro de Trejos Buriticá se explican los tipos básicos: **Entero**, **Real**, **Carácter**, **Lógico** y **Cadena**. El entero sirve para contar cosas completas, como personas o materias. El real se usa cuando hay decimales, por ejemplo precios o promedios. El carácter es un solo símbolo, como una letra. La cadena es un conjunto de caracteres, como un nombre completo. El lógico solo tiene dos valores: `Verdadero` o `Falso`, y se usa para las condiciones.

La diferencia más importante para este taller está entre entero y real. Si divido dos enteros, el resultado no debería tener decimales; por eso `10 / 3` da `3` en aritmética entera. En cambio, `10.0 / 3.0` da `3.333...` porque estoy usando reales. Elegir bien el tipo evita que se pierda la parte decimal de una nota o de un salario.

## Parte 2. Ejercicios resueltos

### Ejercicio 1. Área de un triángulo

Para la base y la altura usé `Real`, porque pueden tener decimales, por ejemplo `5.5`. Si las declarara como `Entero`, se perdería esa parte. El área también debe ser `Real`, porque la fórmula divide entre 2 y el resultado puede tener decimales.

```pseint
Algoritmo Area_Triangulo
    Definir base, altura, area Como Real;

    Escribir "Digite la base del triangulo:";
    Leer base;
    Escribir "Digite la altura del triangulo:";
    Leer altura;

    area <- (base * altura) / 2;

    Escribir "El area del triangulo es: ", area;
FinAlgoritmo
```

**Prueba de escritorio.** Con base = 6 y altura = 4:

| Variable | Valor |
|---|---:|
| `base` | 6 |
| `altura` | 4 |
| `area` | (6 × 4) / 2 = 12 |

El programa muestra `El area del triangulo es: 12`.

### Ejercicio 2. Determinar si un número es positivo

Usé `Real` para el número porque puede tener decimales; si el ejercicio pidiera solo enteros, podría usar `Entero`. También usé una variable lógica, `es_positivo`, para guardar el resultado de la comparación y que la condición quede más clara.

```pseint
Algoritmo Numero_Positivo
    Definir num Como Real;
    Definir es_positivo Como Logico;

    Escribir "Digite un numero:";
    Leer num;

    es_positivo <- (num > 0);

    Si es_positivo Entonces
        Escribir "El numero es positivo.";
    Sino
        Si num = 0 Entonces
            Escribir "El numero es cero.";
        Sino
            Escribir "El numero no es positivo.";
        FinSi
    FinSi
FinAlgoritmo
```

**Prueba de escritorio.**

| `num` | `es_positivo` | Salida |
|---:|---|---|
| 7 | Verdadero | El numero es positivo. |
| -3 | Falso | El numero no es positivo. |
| 0 | Falso | El numero es cero. |

### Ejercicio 3. Convertir una letra a mayúscula

Para la letra usé `Cadena`. En PSeInt, `Caracter` y `Cadena` son equivalentes, pero con `Cadena` puedo usar `Mayusculas` sin problema. El pseudocódigo del libro haría `letra - 32` usando el código ASCII, pero PSeInt no permite restar caracteres directamente. Por eso usé `Mayusculas`, que hace la conversión internamente.

Si el usuario ingresa un número en lugar de una letra, el programa lo toma como texto. `Mayusculas` lo deja igual y no lo convierte en letra. Para validar eso habría que comparar el carácter con las letras, pero para este ejercicio se supone que el usuario ingresa una letra.

```pseint
Algoritmo Letra_Mayuscula
    Definir letra, mayuscula Como Cadena;

    Escribir "Digite una letra minuscula:";
    Leer letra;

    // En pseudocodigo teorico seria: mayuscula <- letra - 32
    letra <- Subcadena(letra, 1, 1);
    mayuscula <- Mayusculas(letra);

    Escribir "La letra en mayuscula es: ", mayuscula;
FinAlgoritmo
```

**Prueba de escritorio.** Si el usuario escribe `g`, `Subcadena` toma `g` y `Mayusculas` devuelve `G`. El programa muestra `La letra en mayuscula es: G`.

### Ejercicio 4. Promedio de tres notas

Las tres notas y el promedio deben ser `Real`, porque las notas pueden tener decimales y el promedio también. Si las declarara como `Entero`, el promedio se truncaría y no sería exacto.

```pseint
Algoritmo Promedio_Tres_Notas
    Definir nota1, nota2, nota3, promedio Como Real;

    Escribir "Digite la primera nota:";
    Leer nota1;
    Escribir "Digite la segunda nota:";
    Leer nota2;
    Escribir "Digite la tercera nota:";
    Leer nota3;

    promedio <- (nota1 + nota2 + nota3) / 3;

    Escribir "El promedio es: ", promedio;
FinAlgoritmo
```

**Prueba de escritorio.** Con notas 4.0, 3.5 y 5.0:

| Variable | Valor |
|---|---:|
| `nota1` | 4.0 |
| `nota2` | 3.5 |
| `nota3` | 5.0 |
| `promedio` | (4.0 + 3.5 + 5.0) / 3 = 4.1666... |

El programa muestra `El promedio es: 4.1666...`.

### Ejercicio 5. Validar si una persona puede votar

Usé `Entero` para la edad porque los años se cuentan completos, no con decimales. La variable lógica `puede_votar` guarda el resultado de la comparación. Es útil porque después puedo usar esa variable directamente en el `Si`.

```pseint
Algoritmo Puede_Votar
    Definir edad Como Entero;
    Definir puede_votar Como Logico;

    Escribir "Digite su edad:";
    Leer edad;

    puede_votar <- (edad >= 18);

    Si puede_votar Entonces
        Escribir "Puede votar.";
    Sino
        Escribir "No puede votar.";
    FinSi
FinAlgoritmo
```

**Prueba de escritorio.**

| `edad` | `puede_votar` | Salida |
|---:|---|---|
| 18 | Verdadero | Puede votar. |
| 17 | Falso | No puede votar. |

### Ejercicio 6. Concatenar nombre y apellido

Usé `Cadena` para el nombre, el apellido y el nombre completo, porque son textos de varios caracteres. No usaría `Caracter` si sé que el nombre tiene más de una letra. En PSeInt las cadenas se pueden unir con `Concatenar` o con el operador `+`; en este caso usé `Concatenar` para que se entienda mejor.

```pseint
Algoritmo Nombre_Completo
    Definir nombre, apellido, completo Como Cadena;

    Escribir "Digite el nombre:";
    Leer nombre;
    Escribir "Digite el apellido:";
    Leer apellido;

    completo <- Concatenar(Concatenar(nombre, " "), apellido);

    Escribir "El nombre completo es: ", completo;
FinAlgoritmo
```

**Prueba de escritorio.** Con nombre = `Lorena` y apellido = `Acuña`, el programa arma `Lorena` + ` ` + `Acuña` y muestra `El nombre completo es: Lorena Acuña`.

### Ejercicio 7. Diferencia entre aritmética entera y real

Para el primer resultado usé `Entero` y para el segundo `Real`. En PSeInt la división `/` siempre devuelve real, así que para simular la división entera usé `trunc`, que quita los decimales. Así se ve la diferencia entre los dos tipos.

```pseint
Algoritmo Aritmetica_Entera_Real
    Definir a Como Entero;
    Definir b Como Real;

    // Division entera: se descartan los decimales
    a <- trunc(10 / 3);

    // Division real: se conservan los decimales
    b <- 10.0 / 3.0;

    Escribir "Resultado entero: ", a;
    Escribir "Resultado real: ", b;
FinAlgoritmo
```

**Prueba de escritorio.**

| Expresión | Resultado | Tipo |
|---|---:|---|
| `10 / 3` con enteros | 3 | Entero |
| `10.0 / 3.0` con reales | 3.333... | Real |

La diferencia ocurre porque la aritmética entera no maneja decimales; la real sí.

### Ejercicio 8. Calcular el salario neto

Usé `Real` para el salario, el descuento y el salario neto, porque el dinero puede tener centavos. El descuento lo pedí en decimal: `0.10` significa 10%. Si el usuario lo ingresa como `10`, el resultado quedaría mal; en ese caso habría que dividir entre 100 antes de hacer el cálculo.

```pseint
Algoritmo Salario_Neto
    Definir salario, descuento, neto Como Real;

    Escribir "Digite el salario bruto:";
    Leer salario;
    Escribir "Digite el descuento en decimal (0.10 = 10%):";
    Leer descuento;

    neto <- salario - (salario * descuento);

    Escribir "El salario neto es: ", neto;
FinAlgoritmo
```

**Prueba de escritorio.** Con salario = 1000 y descuento = 0.10:

| Variable | Valor |
|---|---:|
| `salario` | 1000 |
| `descuento` | 0.10 |
| `neto` | 1000 - (1000 × 0.10) = 900 |

El programa muestra `El salario neto es: 900`.

### Ejercicio 9. Determinar si un carácter es una vocal

Usé `Cadena` para la letra porque voy a compararla con textos. Primero la paso a minúscula con `Minusculas` y tomo solo el primer carácter con `Subcadena`, para que también funcione si el usuario escribe `E` o `A`. Después comparo con las cinco vocales usando `O`.

```pseint
Algoritmo Caracter_Vocal
    Definir letra Como Cadena;
    Definir es_vocal Como Logico;

    Escribir "Digite una letra:";
    Leer letra;

    letra <- Minusculas(Subcadena(letra, 1, 1));

    es_vocal <- (letra = "a") O (letra = "e") O (letra = "i") O (letra = "o") O (letra = "u");

    Si es_vocal Entonces
        Escribir "La letra es una vocal.";
    Sino
        Escribir "La letra no es una vocal.";
    FinSi
FinAlgoritmo
```

**Prueba de escritorio.**

| Entrada | `letra` después de `Minusculas` | `es_vocal` | Salida |
|---|---|---|---|
| `E` | `e` | Verdadero | La letra es una vocal. |
| `z` | `z` | Falso | La letra no es una vocal. |

### Ejercicio 10. Calcular el factorial de un número

Usé `Entero` para el número y para el factorial, porque el factorial de un entero positivo es un entero. Si el número es muy grande, el resultado puede desbordar el entero; para evitarlo se podría usar `Real`, aunque se perdería exactitud, o limitar el número. En este ejercicio se supone que el usuario ingresa un número pequeño.

```pseint
Algoritmo Factorial_Numero
    Definir n, i, factorial Como Entero;

    Escribir "Digite un numero entero positivo:";
    Leer n;

    Si n < 0 Entonces
        Escribir "El factorial no esta definido para numeros negativos.";
    Sino
        factorial <- 1;
        Para i <- 1 Hasta n Con Paso 1 Hacer
            factorial <- factorial * i;
        FinPara
        Escribir "El factorial de ", n, " es: ", factorial;
    FinSi
FinAlgoritmo
```

**Prueba de escritorio.**

| `n` | Cálculo | `factorial` |
|---:|---|---:|
| 5 | 1 × 1 × 2 × 3 × 4 × 5 | 120 |
| 0 | El ciclo no se ejecuta | 1 |
| -3 | No se calcula | Muestra mensaje de error |

## Parte 3. Reflexión

Lo que más me costó de este taller fue entender que el tipo de dato no es un adorno. Al principio pensaba que podía usar `Entero` para todo, pero cuando probé el promedio y la división vi que se perdían los decimales. También me di cuenta de que en PSeInt no puedo restar caracteres como en el pseudocódigo del libro, y que para convertir una letra a mayúscula tengo que usar `Mayusculas`.

Aprendí que antes de escribir el código debo pensar qué valores va a recibir cada variable y qué operaciones voy a hacer con ellos. Si voy a dividir o a manejar dinero, lo más seguro es usar `Real`; si voy a contar, `Entero`; y si voy a tomar decisiones, `Logico`. Eso hace que el programa sea más claro y que no se pierdan datos.
