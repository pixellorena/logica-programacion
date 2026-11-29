# Taller 6: Tablas de verdad y operadores lógicos

**Estudiante:** Lorena Acuña  
**Documento:** 1141319270  
**Programa:** Análisis y Desarrollo de Software  
**Ficha:** 3601847  
**Fecha:** 27/11/2026

## Parte 1. Resumen

Una tabla de verdad sirve para ver todos los casos posibles de una condición lógica. En vez de probar solo un ejemplo, uno escribe las combinaciones de verdadero y falso y mira cuándo la expresión completa queda verdadera.

Trejos Buriticá, en el capítulo 4.4.3 de *Lógica de programación*, explica que el operador **Y** (AND) solo da verdadero cuando las dos condiciones son verdaderas. El operador **O** (OR) da verdadero cuando al menos una condición es verdadera. El operador **NO** (NOT) cambia el valor: lo verdadero pasa a falso y lo falso pasa a verdadero.

Por ejemplo, si tengo `A = Verdadero`, `B = Falso` y `C = Verdadero`, la expresión `(A Y B) O C` se resuelve primero como `(Verdadero Y Falso)`, que da `Falso`, y después `Falso O Verdadero`, que da `Verdadero`. Por eso es importante usar paréntesis cuando se combinan operadores.

Estas tablas se usan mucho en programación porque las condiciones de un `Si` o de un `Mientras` pueden tener varios operadores. Si uno no revisa todos los casos, es fácil escribir una condición que parezca correcta pero que falle en algún caso. La tabla de verdad ayuda a detectar esos errores antes de ejecutar el programa.

## Parte 2. Ejercicios resueltos

### Ejercicio 1. Operador Y

La condición es `(edad >= 18) Y (tiene_licencia = Verdadero)`. Definí `A` como “tiene 18 años o más” y `B` como “tiene licencia”.

| A | B | A Y B |
| --- | --- | --- |
| F | F | F |
| F | V | F |
| V | F | F |
| V | V | V |

```pseint
Algoritmo Puede_Conducir
    Definir edad Como Entero;
    Definir tiene_licencia Como Logico;
    Definir resp Como Cadena;

    Escribir "Digite su edad:";
    Leer edad;
    Escribir "Tiene licencia? (V/F):";
    Leer resp;
    resp <- Mayusculas(resp);
    tiene_licencia <- (resp = "V") O (resp = "VERDADERO");

    Si (edad >= 18) Y tiene_licencia Entonces
        Escribir "Puede conducir.";
    Sino
        Escribir "No puede conducir.";
    FinSi
FinAlgoritmo
```

La condición solo es verdadera cuando la persona tiene 18 años o más **y** además tiene licencia. Si falla una de las dos, no puede conducir.

### Ejercicio 2. Operador O

La condición es `(dia = "sabado") O (dia = "domingo")`. Definí `A` como “el día es sábado” y `B` como “el día es domingo”.

| A | B | A O B |
| --- | --- | --- |
| F | F | F |
| F | V | V |
| V | F | V |
| V | V | V |

```pseint
Algoritmo Fin_De_Semana
    Definir dia Como Cadena;

    Escribir "Digite el dia (sabado/domingo):";
    Leer dia;
    dia <- Minusculas(dia);

    Si (dia = "sabado") O (dia = "domingo") Entonces
        Escribir "Es fin de semana.";
    Sino
        Escribir "Es un dia entre semana.";
    FinSi
FinAlgoritmo
```

La condición es verdadera si el día es sábado **o** domingo. Basta con que una de las dos partes se cumpla.

### Ejercicio 3. Operador NO

La condición es `NO (esta_lloviendo)`. Definí `A` como “está lloviendo”.

| A | NO A |
| --- | --- |
| F | V |
| V | F |

```pseint
Algoritmo Salir_Sin_Paraguas
    Definir esta_lloviendo Como Logico;
    Definir resp Como Cadena;

    Escribir "Esta lloviendo? (V/F):";
    Leer resp;
    resp <- Mayusculas(resp);
    esta_lloviendo <- (resp = "V") O (resp = "VERDADERO");

    Si NO (esta_lloviendo) Entonces
        Escribir "Puede salir sin paraguas.";
    Sino
        Escribir "Debe llevar paraguas.";
    FinSi
FinAlgoritmo
```

La condición es verdadera cuando **no** está lloviendo, porque `NO` invierte el valor de la variable.

### Ejercicio 4. Combinación de Y con NO

La condición es `(tengo_dinero) Y NO (esta_cerrado)`. Definí `A` como “tengo dinero” y `B` como “la tienda está cerrada”.

| A | B | NO B | A Y NO B |
| --- | --- | --- | --- |
| F | F | V | F |
| F | V | F | F |
| V | F | V | V |
| V | V | F | F |

```pseint
Algoritmo Comprar_En_Tienda
    Definir tengo_dinero, esta_cerrado Como Logico;
    Definir resp Como Cadena;

    Escribir "Tiene dinero? (V/F):";
    Leer resp;
    resp <- Mayusculas(resp);
    tengo_dinero <- (resp = "V") O (resp = "VERDADERO");

    Escribir "La tienda esta cerrada? (V/F):";
    Leer resp;
    resp <- Mayusculas(resp);
    esta_cerrado <- (resp = "V") O (resp = "VERDADERO");

    Si tengo_dinero Y NO (esta_cerrado) Entonces
        Escribir "Puede comprar en la tienda.";
    Sino
        Escribir "No puede comprar en la tienda.";
    FinSi
FinAlgoritmo
```

La condición es verdadera solo cuando tengo dinero y la tienda está abierta. Si la tienda está cerrada, no importa que tenga dinero.

### Ejercicio 5. Combinación de O con NO

La condición es `NO (tengo_tarea) O (es_fin_de_semana)`. Definí `A` como “tengo tarea” y `B` como “es fin de semana”.

| A | B | NO A | NO A O B |
| --- | --- | --- | --- |
| F | F | V | V |
| F | V | V | V |
| V | F | F | F |
| V | V | F | V |

```pseint
Algoritmo Salir_A_Jugar
    Definir tengo_tarea, es_fin_de_semana Como Logico;
    Definir resp Como Cadena;

    Escribir "Tiene tarea? (V/F):";
    Leer resp;
    resp <- Mayusculas(resp);
    tengo_tarea <- (resp = "V") O (resp = "VERDADERO");

    Escribir "Es fin de semana? (V/F):";
    Leer resp;
    resp <- Mayusculas(resp);
    es_fin_de_semana <- (resp = "V") O (resp = "VERDADERO");

    Si (NO tengo_tarea) O es_fin_de_semana Entonces
        Escribir "Puede salir a jugar.";
    Sino
        Escribir "No puede salir a jugar.";
    FinSi
FinAlgoritmo
```

La condición es verdadera cuando no tengo tarea, cuando es fin de semana o cuando se cumplen las dos cosas.

### Ejercicio 6. Acceso a un sistema

La condición es `password_correcta Y NO (cuenta_bloqueada)`. Definí `A` como “la contraseña es correcta” y `B` como “la cuenta está bloqueada”.

| A | B | NO B | A Y NO B |
| --- | --- | --- | --- |
| F | F | V | F |
| F | V | F | F |
| V | F | V | V |
| V | V | F | F |

```pseint
Algoritmo Acceso_Sistema
    Definir password_correcta, cuenta_bloqueada Como Logico;
    Definir resp Como Cadena;

    Escribir "La contrasena es correcta? (V/F):";
    Leer resp;
    resp <- Mayusculas(resp);
    password_correcta <- (resp = "V") O (resp = "VERDADERO");

    Escribir "La cuenta esta bloqueada? (V/F):";
    Leer resp;
    resp <- Mayusculas(resp);
    cuenta_bloqueada <- (resp = "V") O (resp = "VERDADERO");

    Si password_correcta Y NO (cuenta_bloqueada) Entonces
        Escribir "Acceso permitido.";
    Sino
        Escribir "Acceso denegado.";
    FinSi
FinAlgoritmo
```

El usuario puede entrar cuando la contraseña es correcta y la cuenta no está bloqueada.

### Ejercicio 7. Descuento en una tienda

La condición es `(compra_mayor_100 Y cliente_frecuente) O compra_mayor_200`. Definí `A` como “compra mayor a 100”, `B` como “cliente frecuente” y `C` como “compra mayor a 200”.

| A | B | C | A Y B | Resultado |
| --- | --- | --- | --- | --- |
| F | F | F | F | F |
| F | F | V | F | V |
| F | V | F | F | F |
| F | V | V | F | V |
| V | F | F | F | F |
| V | F | V | F | V |
| V | V | F | V | V |
| V | V | V | V | V |

```pseint
Algoritmo Descuento_Tienda
    Definir compra Como Real;
    Definir cliente_frecuente Como Logico;
    Definir resp Como Cadena;

    Escribir "Digite el valor de la compra:";
    Leer compra;
    Escribir "Es cliente frecuente? (V/F):";
    Leer resp;
    resp <- Mayusculas(resp);
    cliente_frecuente <- (resp = "V") O (resp = "VERDADERO");

    Si (compra > 100 Y cliente_frecuente) O (compra > 200) Entonces
        Escribir "El cliente recibe descuento.";
    Sino
        Escribir "El cliente no recibe descuento.";
    FinSi
FinAlgoritmo
```

El cliente recibe descuento si compra más de 100 y es frecuente, o si su compra supera los 200 aunque no sea frecuente.

### Ejercicio 8. Aprobación de un crédito

La condición es `(ingresos_mayores_1000 Y sin_deudas) O tiene_fiador`. Definí `A` como “ingresos mayores a 1000”, `B` como “no tiene deudas” y `C` como “tiene fiador”.

| A | B | C | A Y B | Resultado |
| --- | --- | --- | --- | --- |
| F | F | F | F | F |
| F | F | V | F | V |
| F | V | F | F | F |
| F | V | V | F | V |
| V | F | F | F | F |
| V | F | V | F | V |
| V | V | F | V | V |
| V | V | V | V | V |

```pseint
Algoritmo Aprobar_Credito
    Definir ingresos Como Real;
    Definir sin_deudas, tiene_fiador Como Logico;
    Definir resp Como Cadena;

    Escribir "Digite los ingresos:";
    Leer ingresos;
    Escribir "No tiene deudas? (V/F):";
    Leer resp;
    resp <- Mayusculas(resp);
    sin_deudas <- (resp = "V") O (resp = "VERDADERO");

    Escribir "Tiene fiador? (V/F):";
    Leer resp;
    resp <- Mayusculas(resp);
    tiene_fiador <- (resp = "V") O (resp = "VERDADERO");

    Si (ingresos > 1000 Y sin_deudas) O tiene_fiador Entonces
        Escribir "Credito aprobado.";
    Sino
        Escribir "Credito rechazado.";
    FinSi
FinAlgoritmo
```

El crédito se aprueba si la persona tiene ingresos mayores a 1000 y no tiene deudas, o si tiene un fiador.

### Ejercicio 9. Validación de un triángulo

La condición es `(a + b > c) Y (a + c > b) Y (b + c > a)`. Definí `A` como `a + b > c`, `B` como `a + c > b` y `C` como `b + c > a`.

| A | B | C | A Y B Y C |
| --- | --- | --- | --- |
| F | F | F | F |
| F | F | V | F |
| F | V | F | F |
| F | V | V | F |
| V | F | F | F |
| V | F | V | F |
| V | V | F | F |
| V | V | V | V |

```pseint
Algoritmo Validar_Triangulo
    Definir a, b, c Como Real;

    Escribir "Digite el primer lado:";
    Leer a;
    Escribir "Digite el segundo lado:";
    Leer b;
    Escribir "Digite el tercer lado:";
    Leer c;

    Si (a + b > c) Y (a + c > b) Y (b + c > a) Entonces
        Escribir "Los lados forman un triangulo.";
    Sino
        Escribir "Los lados no forman un triangulo.";
    FinSi
FinAlgoritmo
```

Se forma un triángulo solo cuando las tres sumas de dos lados superan al tercer lado. Si una sola falla, la condición completa es falsa.

### Ejercicio 10. Clasificación de un número

La condición es `(es_positivo Y es_par) O (es_negativo Y es_impar)`. Usé las cuatro variables del enunciado para que la tabla quedara completa.

| P | Par | N | Impar | Resultado |
| --- | --- | --- | --- | --- |
| F | F | F | F | F |
| F | F | F | V | F |
| F | F | V | F | F |
| F | F | V | V | V |
| F | V | F | F | F |
| F | V | F | V | F |
| F | V | V | F | F |
| F | V | V | V | V |
| V | F | F | F | F |
| V | F | F | V | F |
| V | F | V | F | F |
| V | F | V | V | V |
| V | V | F | F | V |
| V | V | F | V | V |
| V | V | V | F | V |
| V | V | V | V | V |

Las filas donde el número es positivo y negativo a la vez, o par e impar a la vez, no pueden darse en la realidad; las dejé para completar las 16 combinaciones.

```pseint
Algoritmo Numero_Especial
    Definir numero Como Entero;
    Definir es_positivo, es_par, es_negativo, es_impar Como Logico;

    Escribir "Digite un numero entero:";
    Leer numero;

    es_positivo <- (numero > 0);
    es_par <- (numero MOD 2 = 0);
    es_negativo <- (numero < 0);
    es_impar <- (numero MOD 2 <> 0);

    Si (es_positivo Y es_par) O (es_negativo Y es_impar) Entonces
        Escribir "El numero es especial.";
    Sino
        Escribir "El numero no es especial.";
    FinSi
FinAlgoritmo
```

Un número es especial si es positivo y par, o si es negativo e impar. El cero no cumple ninguna de las dos condiciones.

### Ejercicio 11. Sistema de login con múltiples condiciones

La condición es `usuario_correcto Y password_correcta Y NO (cuenta_bloqueada) Y (correo_verificado O telefono_verificado)`. Como el enunciado permite agrupar variables, usé `X` para usuario y contraseña correctos, `Y` para cuenta no bloqueada y `Z` para correo o teléfono verificado.

| X | Y | Z | Resultado |
| --- | --- | --- | --- |
| F | F | F | F |
| F | F | V | F |
| F | V | F | F |
| F | V | V | F |
| V | F | F | F |
| V | F | V | F |
| V | V | F | F |
| V | V | V | V |

```pseint
Algoritmo Sistema_Login
    Definir usuario_correcto, password_correcta Como Logico;
    Definir cuenta_bloqueada, correo_verificado, telefono_verificado Como Logico;
    Definir resp Como Cadena;

    Escribir "El usuario es correcto? (V/F):";
    Leer resp;
    resp <- Mayusculas(resp);
    usuario_correcto <- (resp = "V") O (resp = "VERDADERO");

    Escribir "La contrasena es correcta? (V/F):";
    Leer resp;
    resp <- Mayusculas(resp);
    password_correcta <- (resp = "V") O (resp = "VERDADERO");

    Escribir "La cuenta esta bloqueada? (V/F):";
    Leer resp;
    resp <- Mayusculas(resp);
    cuenta_bloqueada <- (resp = "V") O (resp = "VERDADERO");

    Escribir "El correo esta verificado? (V/F):";
    Leer resp;
    resp <- Mayusculas(resp);
    correo_verificado <- (resp = "V") O (resp = "VERDADERO");

    Escribir "El telefono esta verificado? (V/F):";
    Leer resp;
    resp <- Mayusculas(resp);
    telefono_verificado <- (resp = "V") O (resp = "VERDADERO");

    Si usuario_correcto Y password_correcta Y NO (cuenta_bloqueada) Y (correo_verificado O telefono_verificado) Entonces
        Escribir "Inicio de sesion exitoso.";
    Sino
        Escribir "No puede iniciar sesion.";
    FinSi
FinAlgoritmo
```

El usuario puede entrar cuando el usuario y la contraseña son correctos, la cuenta no está bloqueada y además tiene verificado el correo o el teléfono.

### Ejercicio 12. Elegibilidad para una beca

La condición es `(promedio_ge_8_5 Y sin_reprobadas) O (promedio_ge_9_0 Y tiene_publicaciones)`. Usé `A = promedio >= 8.5`, `B = sin reprobadas`, `C = promedio >= 9.0` y `D = tiene publicaciones`.

| A | B | C | D | Resultado |
| --- | --- | --- | --- | --- |
| F | F | F | F | F |
| F | F | F | V | F |
| F | F | V | F | F |
| F | F | V | V | V |
| F | V | F | F | F |
| F | V | F | V | F |
| F | V | V | F | F |
| F | V | V | V | V |
| V | F | F | F | F |
| V | F | F | V | F |
| V | F | V | F | F |
| V | F | V | V | V |
| V | V | F | F | V |
| V | V | F | V | V |
| V | V | V | F | V |
| V | V | V | V | V |

Las filas con `C = V` y `A = F` no pueden darse, porque si el promedio es 9.0 o más, también es 8.5 o más. Las dejé para completar la tabla.

```pseint
Algoritmo Beca_Estudiantil
    Definir promedio Como Real;
    Definir sin_reprobadas, tiene_publicaciones Como Logico;
    Definir resp Como Cadena;

    Escribir "Digite el promedio:";
    Leer promedio;
    Escribir "No tiene materias reprobadas? (V/F):";
    Leer resp;
    resp <- Mayusculas(resp);
    sin_reprobadas <- (resp = "V") O (resp = "VERDADERO");

    Escribir "Tiene al menos 2 publicaciones? (V/F):";
    Leer resp;
    resp <- Mayusculas(resp);
    tiene_publicaciones <- (resp = "V") O (resp = "VERDADERO");

    Si (promedio >= 8.5 Y sin_reprobadas) O (promedio >= 9.0 Y tiene_publicaciones) Entonces
        Escribir "El estudiante puede recibir la beca.";
    Sino
        Escribir "El estudiante no puede recibir la beca.";
    FinSi
FinAlgoritmo
```

El estudiante puede recibir la beca si tiene promedio de 8.5 o más y no tiene reprobadas, o si tiene promedio de 9.0 o más y al menos dos publicaciones.

### Ejercicio 13. Control de acceso a una sala VIP

La condición es `(tiene_invitacion Y es_mayor) O (es_socio Y NO (acompanado_menores))`. Usé las cuatro variables del enunciado.

| Invitacion | Mayor | Socio | Acompanado | Resultado |
| --- | --- | --- | --- | --- |
| F | F | F | F | F |
| F | F | F | V | F |
| F | F | V | F | V |
| F | F | V | V | F |
| F | V | F | F | F |
| F | V | F | V | F |
| F | V | V | F | V |
| F | V | V | V | F |
| V | F | F | F | F |
| V | F | F | V | F |
| V | F | V | F | V |
| V | F | V | V | F |
| V | V | F | F | V |
| V | V | F | V | V |
| V | V | V | F | V |
| V | V | V | V | V |

```pseint
Algoritmo Acceso_Sala_VIP
    Definir tiene_invitacion, es_mayor Como Logico;
    Definir es_socio, acompanado_menores Como Logico;
    Definir resp Como Cadena;

    Escribir "Tiene invitacion? (V/F):";
    Leer resp;
    resp <- Mayusculas(resp);
    tiene_invitacion <- (resp = "V") O (resp = "VERDADERO");

    Escribir "Es mayor de edad? (V/F):";
    Leer resp;
    resp <- Mayusculas(resp);
    es_mayor <- (resp = "V") O (resp = "VERDADERO");

    Escribir "Es socio del club? (V/F):";
    Leer resp;
    resp <- Mayusculas(resp);
    es_socio <- (resp = "V") O (resp = "VERDADERO");

    Escribir "Esta acompanado de menores? (V/F):";
    Leer resp;
    resp <- Mayusculas(resp);
    acompanado_menores <- (resp = "V") O (resp = "VERDADERO");

    Si (tiene_invitacion Y es_mayor) O (es_socio Y NO (acompanado_menores)) Entonces
        Escribir "Puede ingresar a la sala VIP.";
    Sino
        Escribir "No puede ingresar a la sala VIP.";
    FinSi
FinAlgoritmo
```

La persona puede entrar si tiene invitación y es mayor de edad, o si es socio y no está acompañada de menores.

### Ejercicio 14. Validación de una contraseña segura

La condición es `longitud_ok Y tiene_mayuscula Y tiene_numero Y tiene_especial`. Para no complicar el ejercicio, pedí las cuatro condiciones como `V/F`.

| A | B | C | D | Resultado |
| --- | --- | --- | --- | --- |
| F | F | F | F | F |
| F | F | F | V | F |
| F | F | V | F | F |
| F | F | V | V | F |
| F | V | F | F | F |
| F | V | F | V | F |
| F | V | V | F | F |
| F | V | V | V | F |
| V | F | F | F | F |
| V | F | F | V | F |
| V | F | V | F | F |
| V | F | V | V | F |
| V | V | F | F | F |
| V | V | F | V | F |
| V | V | V | F | F |
| V | V | V | V | V |

```pseint
Algoritmo Contrasena_Segura
    Definir longitud_ok, tiene_mayuscula Como Logico;
    Definir tiene_numero, tiene_especial Como Logico;
    Definir resp Como Cadena;

    Escribir "Tiene al menos 8 caracteres? (V/F):";
    Leer resp;
    resp <- Mayusculas(resp);
    longitud_ok <- (resp = "V") O (resp = "VERDADERO");

    Escribir "Tiene al menos una mayuscula? (V/F):";
    Leer resp;
    resp <- Mayusculas(resp);
    tiene_mayuscula <- (resp = "V") O (resp = "VERDADERO");

    Escribir "Tiene al menos un numero? (V/F):";
    Leer resp;
    resp <- Mayusculas(resp);
    tiene_numero <- (resp = "V") O (resp = "VERDADERO");

    Escribir "Tiene al menos un caracter especial? (V/F):";
    Leer resp;
    resp <- Mayusculas(resp);
    tiene_especial <- (resp = "V") O (resp = "VERDADERO");

    Si longitud_ok Y tiene_mayuscula Y tiene_numero Y tiene_especial Entonces
        Escribir "La contrasena es segura.";
    Sino
        Escribir "La contrasena no es segura.";
    FinSi
FinAlgoritmo
```

La contraseña es segura solo cuando cumple las cuatro condiciones. Si falta una, la condición completa es falsa.

### Ejercicio 15. Sistema de alerta de temperatura

La condición es `(temp_mayor_40 Y humedad_mayor_80) O (temp_menor_0 Y viento_fuerte)`. Usé las cuatro variables del enunciado.

| T40 | H80 | T0 | Viento | Resultado |
| --- | --- | --- | --- | --- |
| F | F | F | F | F |
| F | F | F | V | F |
| F | F | V | F | F |
| F | F | V | V | V |
| F | V | F | F | F |
| F | V | F | V | F |
| F | V | V | F | F |
| F | V | V | V | V |
| V | F | F | F | F |
| V | F | F | V | F |
| V | F | V | F | F |
| V | F | V | V | V |
| V | V | F | F | V |
| V | V | F | V | V |
| V | V | V | F | V |
| V | V | V | V | V |

Las filas con `T40 = V` y `T0 = V` no pueden darse, porque la temperatura no puede ser mayor a 40 y menor a 0 al mismo tiempo. Las dejé para completar la tabla.

```pseint
Algoritmo Alerta_Temperatura
    Definir temperatura, humedad Como Real;
    Definir viento_fuerte Como Logico;
    Definir resp Como Cadena;

    Escribir "Digite la temperatura:";
    Leer temperatura;
    Escribir "Digite la humedad (0 a 100):";
    Leer humedad;
    Escribir "Hay viento fuerte? (V/F):";
    Leer resp;
    resp <- Mayusculas(resp);
    viento_fuerte <- (resp = "V") O (resp = "VERDADERO");

    Si (temperatura > 40 Y humedad > 80) O (temperatura < 0 Y viento_fuerte) Entonces
        Escribir "ALERTA: condiciones de temperatura peligrosas.";
    Sino
        Escribir "No hay alerta de temperatura.";
    FinSi
FinAlgoritmo
```

La alarma se activa cuando la temperatura supera los 40 °C y la humedad supera el 80%, o cuando la temperatura es menor a 0 °C y hay viento fuerte.

## Parte 3. Reflexión

Al hacer este taller entendí que las tablas de verdad no son solo un tema teórico. Cuando empecé a escribir las condiciones en PSeInt me di cuenta de que era fácil equivocarse con los paréntesis y con el orden de `Y` y `O`. Hacer la tabla completa me obligó a revisar caso por caso y a darme cuenta de que algunas combinaciones ni siquiera pueden pasar en la realidad, como que un número sea positivo y negativo al mismo tiempo.

También tuve que adaptar la lectura de las variables lógicas, porque en PSeInt no es tan directo leer un `Logico` desde el teclado. Lo resolví leyendo `V` o `F` como texto y convirtiéndolo con una comparación. Eso me sirvió para entender que el programa tiene que pensar en cómo entra el dato, no solo en la condición final.
