ini_boing();




vida_max    = 2;
vida        = vida_max;

meu_brilho = new efeito_brilho();

z = 0;
velz = 0;
gra = 0.25;

aplica_meu_efeito = function ()
{
    aplica_boing(0.8,1.2);
    meu_brilho.inicia_brilho();
}

perde_vida = function (_dano = 1)
{
    vida -= _dano;
    if (vida <=0) 
    {
    	dropa_item(); 
    }
}

dropa_item = function ()
{
    var _ind = 0;
    var _chance  = random(100);
    
    switch (dropavel) 
    {
    	case "madeira": _ind       = 0; break;
    	case "bronze": _ind        = 1; break;
    	case "prata": _ind         = 2; break;
    	case "ouro": _ind          = 3; break;
    	case "pedra": _ind         = 4; break;
    	case "pedra_bronze": _ind  = 5; break;
    	case "pedra_prata": _ind   = 6; break;
    	case "pedra_ouro": _ind    = 7; break;
    	case "cereja": _ind        = 8; break;
    	case "flor": _ind          = 9; break;
    	case "peixe": _ind         = 10; break;
    	case "circulo": _ind       = 11; break;
    	case "tabua": _ind         = 12; break;
    }
        var _repte = 1;
    
        if (_chance >=99) 
        {
        	_repte = 10;
        }
        else if(_chance >=90) 
        {
        	_repte = 10;
        }else if (_chance >=50) 
        {
        	_repte = 2
        }
        
        repeat (_repte) 
        {
        	var _x =  x+ random_range(-15,15);
        	var _y =  y+ random_range(-15,15);
        
            //Criando o meu dropavel de fato
            var _drop =  instance_create_depth(_x,_y,depth,obj_drop);
            _drop.image_index = _ind;
            instance_destroy();
        }
}