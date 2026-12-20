image_speed = 0;

image_xscale = 0.5;
image_yscale = image_xscale;


xscale = image_xscale;
yscale = image_yscale;
z = -1;
velz = -3;
grav = 0.25;

direction   = random(364);
speed       = 3;

destruir = false;
posso_destruir = false;

// Criando o larme para pode se destruir
alarm[0] = 60;

//iniciando meu brilho
meu_brilho  = new efeito_brilho(c_white,20);
//meu_brilho.inicia_brilho()




t=-10;
brilhar = true;

// Funçao de reflexo
desenha_reflexo = function ()
{
    t++;
    
    if (t >=200) 
    {
    	t = random_range(-20,0);
        // Aviso que ele pode brilhar novamente
        brilhar = true;
    }
    // Escolhendo a posisao do meu x do meu reflexo
    var _x = x+lengthdir_x(t,225);
    var _y = y+lengthdir_y(t,225);
    
    if (_x < x-sprite_width/2) 
    {
        if (brilhar) 
        {
        	meu_brilho.inicia_brilho();
            brilhar = false;
        }
    	
    }
    
    // Iniciando o stencio
    gpu_set_stencil_enable(1);
    gpu_set_stencil_func(cmpfunc_notequal);
    gpu_set_stencil_pass(stencilop_replace);
    gpu_set_stencil_ref(1);
    
    draw_clear_stencil(0);
    gpu_set_alphatestenable(1);
    draw_sprite_ext(sprite_index,
                    image_index,x,y+z,
                    xscale,yscale,
                    image_angle,image_blend,image_alpha)
    gpu_set_stencil_ref(0);
    gpu_set_alphatestenable(0);
    
    draw_sprite(spr_reflexo,0,_x,_y);
    
  
    gpu_set_stencil_enable(0);
}

me_destruir = function ()
{
    image_alpha = lerp(image_alpha,0,0.15);
    
    if (image_alpha <= 0.01) 
    {
    	instance_destroy();
    }
}

// Checando se eu to perto do outro item
junta_item = function ()
{
    // Que outro drop esta coledindo comigo
    var _prox = collision_rectangle(bbox_left-30,bbox_top - 30,bbox_right+30,bbox_bottom+30,obj_drop,0,1);
    
    if (destruir)exit;
        
    if (_prox) 
    {
    	// Se eu coledir com outro mano falo para ele se destruir
        if (_prox.posso_destruir) 
        {
            // Criando o brilho so uma vez
            if (_prox.destruir == false) 
            {
                with (_prox) 
                {
                    instance_create_depth(x,y,depth-10,obj_brilho);
                	destruir = true;
                }
            }
           
        }
       
    }
}