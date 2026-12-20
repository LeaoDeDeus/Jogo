meu_brilho.brilhando();


if (place_meeting(x,y,obj_player) && !destruir and posso_destruir) 
{
	destruir = true;
    instance_create_depth(x,y,depth-10,obj_brilho);
}


junta_item();

// Vou checar se eu posso me destruir

if (destruir) 
{
	me_destruir();
}


// Checando se eu nao estou no chao
if (z>=0) // Estou no chao
{
	velz = 0;
    z    = 0;
    
    if (keyboard_check(ord("Z"))) 
    {
        velz = -4;    	
    }
}
else //nao estou no chao
{
	velz+=grav;
}

z+=velz;

speed  = lerp(speed,0,0.1);