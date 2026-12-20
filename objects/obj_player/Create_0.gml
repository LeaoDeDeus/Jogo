// Presiso saber do velocidade de movimento

vel     = 2;
// Velociade horizontal
velh    = 0;
velv    = 0;

z = 0;
// Variaveis dos controles

left    = 0;
right   = 0;
up      = 0;
down    = 0;
action  = 0;

colisao = [obj_colisao,obj_arvore,obj_mineravel_colisao];

// Variavel com que eu vou coledir
tiles_col = layer_tilemap_get_id("tl_colisao");

// Criando o seletor
meu_seletor  = instance_create_layer(x,y,layer,obj_seletor);
seletor_dist = 48;

// Variavel para saber se eu tenho picareta
picareta = noone;

// Se eu estou atualmente usando o equipamento
usando_equipamneto  = false;

// Variavel para saber a direçao que estou olhando
dir     = 1;

// Variaveis para controlar a minha maquina de estados
estado  = 0;

estado_txt  = "Parado";
debug = false;

//  Pegando os controles do usuario

controles  =  function ()
{
    left    = keyboard_check(ord("A")); // pegando a letra A , Se apertou  A  o left fica ativo
    right   = keyboard_check(ord("D"));
    up      = keyboard_check(ord("W"));
    down    = keyboard_check(ord("S"));
    
    // Atribuindo valor a minha velocidade horizontal
    
    velh = (right- left)*vel;
    
    // Atribuindo valor a  minha velocidade vertical
    velv = (down-up)*vel;

    // Garantindo que a colisao de tiles sera a ultima colisao
    // Eu vou checar se por ventura esta na lista de colisao
    var _esta_na_lista = array_contains(colisao,tiles_col);
    //Se ele nao esta nalista eu adiciono ele no final
    if (!_esta_na_lista) 
    {
    	var _incide  = array_length(colisao);
        colisao[_incide] = tiles_col;
    }

    // Criando a minha movimentacao e colisao
    
    move_and_collide(velh,0,colisao,12);
    move_and_collide(0,velv,colisao,12);
    
    
}

// Criando o estado de parado do meu jogador
estado_parado = function ()
{
    // Definindo a sprite dele
    sprite_index = spr_player_idle;
    
    estado_txt = "parado";
    
    //Indo para o estado andando
    if( (up xor down) or (left xor right))  
    {
    	// Se estou me movendo logo devo irpara o estado andando
        estado = estado_andando;
    }
}

// Criando o estadao andando
estado_andando  = function ()
{
    // Definindo a sprite dele
    sprite_index = spr_player_run;
    estado_txt = "Andando";
    
    // Indo para o estado parado
    if (velh == 0 and velv ==0)
    {
        //Estou parado logo meu estado tem que ser parado
    	estado = estado_parado;
    }
}

// Usa equipamento
usa_equipamneto  = function ()
{
    var _click  =  mouse_check_button(mb_left);
    
    // So posso usar  o equipamento se , somente se, nao estou usando ele
    if (usando_equipamneto == false) 
    {
    	// Codigo para usar o equipamento
        // Checando se o player clicou
        if (_click) 
        {
            if (meu_seletor.alvo) 
            {
            	//Dando o efeito de boing no alvo
                with (meu_seletor.alvo) 
                {
                	aplica_meu_efeito();
                    
                    // Aplica dano
                    perde_vida();
                }
            }
            
            usando_equipamneto = true;
        }
    }
    else  // Se o equipamento esta sendo usada atualmente
    {
    	// Codigo de USO do equipamento
        usando_equipamneto =  picareta.golpe();
    }
}

// Metodo para segurar a picareta
segura_picareta  = function ()
{
    
    if (!picareta) exit;
        
    usa_equipamneto();
    // Distancia 
    var _len = point_distance(26*dir,40,24*dir,32);
    
    // Direçao 
    var _dir = point_direction(26*dir,40,24*dir,32);
    
    var _x   = x + lengthdir_x(_len,_dir);
    var _y   = y + lengthdir_y(_len,_dir);
    
    picareta.x = _x;
    picareta.y = _y;
    
    picareta.depth = depth-5;
    
    picareta.image_xscale = dir;
} 

seletor = function ()
{
    // Checando se eu estou perto de um objeto que eu posso selecionar
    // Checando minha distancia para a entidade mineravel mais proxima
    
    var _proximo =  instance_nearest(x,y,obj_mineravel);
    // Checando a dintacia SE existe alguem proximo de fato
    if (_proximo &&  instance_exists(meu_seletor)) 
    {
    	 var _dist = point_distance(x,y,_proximo.x,_proximo.y);
        // Eu vou desenhar a selecao encima do objeto se a distancia for menor que 28 pixel
        if (_dist <seletor_dist) 
        {
            global.seletor_visivel = true;
            
        	meu_seletor.x = _proximo.x;
            meu_seletor.y = _proximo.y;
        }
        else 
        {
        	global.seletor_visivel = false;
        }
    }
    else 
    {
    	global.seletor_visivel = false;
    }
    
}

// Criando a picareta da raposa
picareta = instance_create_depth(x,y,depth,obj_picareta);

//Definindo o estado inicial do player

estado  =  estado_parado;