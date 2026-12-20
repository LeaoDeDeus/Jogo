if (keyboard_check_released(vk_tab)) 
{
    // Inverter o valor do debug
	debug = !debug;
}

// Reiniciando a room
if (keyboard_check_pressed(vk_backspace)) 
{
	room_restart();
}

controles();
ajusta_depth();
segura_picareta();
seletor();

// Olhando na direçao do mouse

if (mouse_x > x)// O mouse esta  na minha direita 
{
	dir  = 1;
}
else // O mouse esta na minha esquerda ou encima de mim
{
	dir = -1;
}



// Usando o meu estado
estado();