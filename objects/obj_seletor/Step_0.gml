//x = mouse_x;
//y = mouse_y;

// Se eu devo ficar visivel, eu fico visivel
visible = global.seletor_visivel;

// Detectando meu alvo
if (visible) 
{
	alvo = instance_place(x,y,obj_mineravel);
}
else 
{
	alvo = noone;
   
}

if (alvo) 
{
	image_blend = c_red;
}
else 
{
	image_blend = c_white;
}