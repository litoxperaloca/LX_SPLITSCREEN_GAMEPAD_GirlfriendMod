# Cambios

## 0.1.0 (2027-01-01)

Primera versión, para Girlfriend Mod (In the Spirit of Kate) 1.1.2 y el juego 42.23. Probada solo fuera del juego.

### Pantalla partida y mando

- Cada jugador local, de uno a cuatro, tiene su propia pareja: nombre, aspecto, bolso, equipo, casa, reglas y charlas. En el original hay una sola y cambia de dueño sola.
- La rueda de cada mando abre el menú de la pareja de ese jugador. Al lado de un vehículo o de un animal, su nombre se suma a la rueda que ya abre el juego.
- Equipo, bolso y apariencia se abren dentro de la parte de pantalla de quien las pidió, entran en 640x720 y en 640x360, y se manejan enteras con el mando.
- El nombre se escribe con el teclado en pantalla del juego, angostado para entrar en media pantalla.
- La pareja se ve bien en todas las pantallas, no solo en una.
- La ayuda del comienzo nombra el botón del mando a quien juega con mando.
- Las parejas ayudan a todos los jugadores, no se pelean entre ellas y dejan asientos del auto para los jugadores.
- Cada pareja se puede apagar y prender desde las opciones, también en una partida empezada.

### Arreglos

- Para limpiar copias viejas, el original borraba zombis comunes que llevaran la misma ropa. Ahora solo toca los que son de la pareja.
- Mientras la pareja viajaba, ningún auto de la partida recibía daño por choque.
- Si tu personaje moría, el siguiente perdía el bolso, el equipo y la casa de la pareja.
- Las armas prestadas volvían sin balas, cargador, accesorios, filo ni reparaciones.
- La ropa volvía sin agujeros, parches, sangre ni suciedad.
- Atacaba a la gente amiga de Bandits 2, y Bandits la trataba como a un zombi: le sacaba lo que tenía en las manos y la despertaba.
- Se quedaba trabada si desaparecía la puerta que acababa de abrir.
- Al salir y cargar otra partida dentro de los 30 segundos, la pareja no aparecía.
- Ya no escribe datos en cada zombi que mira, que agrandaban la partida guardada.
- Un error en una tarea ya no corta todo lo que venía después.

### Rendimiento

- Una sola mirada a los zombis por cuadro, para todas las parejas.
- La casa se mira de a poco antes de elegir la próxima tarea, y lo visto sirve para todas las parejas que viven ahí.
- Vaciar el bolso en casa usa una sola recorrida, no una por objeto.
- Las pruebas de desarrollo que traía el original no se cargan.
- Medido fuera del juego, con 300 zombis cerca: el original gasta 3,8 ms por cuadro con una pareja; este, 2,7 ms con dos. En casa, 5,6 contra 2,7 ms.

### Límites

- Se ocupa solo del piso donde está marcada la casa, igual que el original.
- Un parche cosido vuelve como parche sin agujero debajo: el juego no deja leer ese dato.
- Los menús del original están en inglés y turco.
