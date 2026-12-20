meu_brilho.brilhando();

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