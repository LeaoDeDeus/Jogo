
// Deixando o jogo aleatorio
randomize();

function desenha_sombra(_escala = .5)
{
    // Mudando a escala da sombra com base na altura do sprite
    var _val = 1-(-z/20);
    
    //draw_text(x,y-30,_val)
    // Desenhando a sombra do objeto drop
   var _y = y- sprite_yoffset+sprite_height;
   draw_sprite_ext(spr_sombra,0,x,y,_escala*_val,_escala*_val,0,c_white,.25*_val);

}

function ajusta_depth()
{
    depth = -y;
}

// Inicia o efeito de stretch and squash
function ini_boing(_xscale = 1,_yscale = 1)
{
    xscale_original = _xscale;
    yscale_original = _yscale;
    
    xscale = xscale_original;
    yscale = yscale_original;
}

function aplica_boing(_xscale = 2, _yscale = 2)
{
    xscale = _xscale;
    yscale = _yscale;
}

function efeito_boing()
{
    xscale = lerp(xscale,xscale_original,0.1);
    yscale = lerp(yscale,yscale_original,0.1);
}

function desenha_boing()
{
    draw_sprite_ext(sprite_index,image_index,x,y,xscale,yscale,image_angle,image_blend,image_alpha);
}

//Criando o efeito do brilho
function efeito_brilho(_cor = c_white,_tempo = 30) constructor 
{
    cor = _cor;
    valor =  1/_tempo;
    alpha = 1;
    // Saber se eudevo ou nao brilhar
    brilho = false;
    
    // Criando os meus metodos 
    
    // Metodo de iniciar o efeito de brilho
    static inicia_brilho = function ()
    {
        //show_message("agora vai");
        brilho = true;
        alpha = 1;
        
    }
    
    // Brilhando no step
    static  brilhando = function () 
    {
        //show_debug_message(alpha);
        //Checando se eu devo brilhar
        if (brilho) 
        {
            // Se o alpha ainda nao zerou ,diminuo o valor dele com bas no tempo dele
        	if (alpha > 0) 
            {
            	alpha -= valor;
            }
            else // Se ele chegou no zero mando ele pararde brilhar 
           {
           	    brilho = false;
           }
        }
        
    }
    
    // Metodo para de fato desenhar o efeito do brilho
    
    static  desenha_brilho  = function ()
    {
        // Medesenhando SE eu devo brilhar
        if (brilho) 
        {
        	// Desenhando quem esta chamando o meu brilho
            
            // Criando variaveis temporario para facilitar o uso das minha variaveis
            var _alpha = alpha;
            var _cor   = cor;
            with (other) 
            {
                shader_set(sh_brilho);
                // Esse codigo esta rodando dentro do outro cara
            	draw_sprite_ext(sprite_index,image_index,x,y+z,xscale,yscale,image_angle,_cor,_alpha);
                shader_reset();
            }
        }
    }
}


