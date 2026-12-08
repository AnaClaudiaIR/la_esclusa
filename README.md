PRUEBA INICIAL:
	Tanto el dron como el jugador pueden abrir la puerta al tocar el sensor. Para solucionarlo, se modifica la máscara del dron para que no afecte lo que esté en la capa 2, siendo el sensor.
	
	Pruebas: 
		* el jugador pisa el sensor por primera vez (puerta abierta --> contador 1)
		* el dron cruza antes (puerta cerrada --> contador 0)
		* el jugador sale y vuelve a entrar (puerta abierta --> contador 1).

MODIFICACIONES:
	* Se modifica para que el número de activaciones no suba de 1, al ser solo el jugador quien lo cambia.
	* El dron se convierte en un bebé que hay que cargar hasta el final, además de recoger las pilas. No activa la puerta. Si no llevas al Nano, pone un mensaje que hace falta cargar al Nano a la salida también.
	* Se ha cambiado el segundo dron para que tenga un Area2D y detecte el jugador si lo toca.
	* Tres baterías de cinco para abrir la puerta.
	* Cuenta atrás de 30s desde que se abre la puerta; si se agota, llama a la función "fin partida".

QUÉ TIENE QUE HACER EL JUGADOR:
	Coger 3 baterías para abrir la puerta, coger las otras 2, llevar a Nano a la salida a tiempo y esquivar al segundo dron.

CASOS DE PRUEBA:
	* Sensor con 3 baterías: se abre la puerta y empieza el tiempo. Con 2 baterías: sigue cerrada y sale el mensaje.
	* Tocar al segundo dron: fin de la partida. Pasar cerca sin tocarlo: el juego sigue.

Para las modificaciones, se ha usado la IA para la parte del temporizador y el segundo dron.

DEPURAR LAS COLISIONES:
	Antes de modificarlo, el dron y el jugador bloquean el paso, junto a las paredes y obstáculos. Son nodos de tipo CharacterBody y StaticBody. El sensor detecta la entrada y no bloquea. La puerta corta el paso mientras está cerrada.
	
