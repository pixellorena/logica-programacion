Algoritmo Viajar_a_un_avion
	Definir tenerdocumento, poderviajar Como Caracter
	Escribir "Elegir el destino al que se desea viajar"
	Escribir "Buscar una aerolínea"
	Escribir "Consultar los precios y horarios de los vuelos"
	Escribir  "Comprar el tiquete de avión"
	Escribir "¿Compro el tiquete de avion? (si/no)"
	Leer tienetiquete
	Si tienetiquete = "no" Entonces
		Escribir "no puede viajar"
	
	SiNo
		
		Escribir "Preparar la maleta con cosas necesarios"
		Escribir "Llegar al aeropuerto con anticipación"
		Escribir "Presentar el documento de identidad y el tiquete"
		Escribir "Registrar el equipaje"
		Escribir "Pasar por el control de seguridad"
		Escribir "¿paso el control de seguridad? (si/no)"
		Leer seguridad
	si seguridad = "no" Entonces
		Escribir "devolverse"
		Escribir "no puede viajar"
	
		SiNo
	
		Escribir "Buscar la sala de abordaje"
		Escribir "Esperar el llamado para abordar"
		Escribir "Subir al avión y ocupar el asiento asignado"
		Escribir "Esperar el despegue"
		Escribir "Llegar al destino"
		FinSi
			FinSi

FinAlgoritmo
