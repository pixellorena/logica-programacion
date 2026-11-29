Algoritmo RecogerBasura
	Definir mantenerlimpio_sinbasura Como Cadena
	Escribir 'recoger la basura'
	Escribir 'Buscar una bolsa de basura'
	Escribir '¿Hay una bolsa disponible? (si/no)'
	Leer hayBolsa
	
		Si hayBolsa='si' Entonces
			Escribir 'Tomar la bolsa de basura'
		SiNo
			Escribir 'Conseguir una bolsa de basura'
			Escribir '¿Hay una bolsa disponible? (si/no)'
			Leer hayBolsa
		FinSi
		
		Si hayBolsa='si' Entonces
			Escribir '¿Hay basura para recoger? (si/no)'
			Leer hayBolsa
			bolsaLlena="si"
		SiNo
			Escribir "no poder recoger basura"

	FinSi

	Si bolsaLlena="si" Entonces
		Escribir 'poner los residuos en la bolsa'
		Escribir 'Cerrar la bolsa'
		Escribir 'Llevarla al lugar destinado para la basura'
		Escribir 'Depositarla en el contenedor'
	FinSi
	si basurarecoger ="no" entonces
		Escribir 'Cerrar la bolsa con los residuos recogidos'
		Escribir 'Llevarla al contenedor'
	FinSi
	
	si bolsaLlena ="si" Entonces
	Escribir 'Lavarse las manos'
	Escribir 'El lugar queda limpio y ordenado'
FinSi
FinAlgoritmo
