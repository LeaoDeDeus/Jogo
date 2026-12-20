// Checando se ele terminou o movimento

terminou = false;
sendo_usada = false;

// Metodo de picaretar
golpe  = function ()
{
    if (image_xscale >= 1)
    {
        
           // Codigo para girar
           
           //show_debug_message(image_angle);
           
           // Vou girar ate chegar em -150
           if (image_angle > -150 && terminou == false) 
           {
               sendo_usada = true;
           	//image_angle -= 23;
               image_angle = lerp(image_angle,-180,0.15);
           }
           else  // Ele ao menos chegou ao -150
           {
           	terminou = true;
           }
           // Fazendo ele voltar
           
           if (terminou) 
           {
               if (image_angle < 0) 
               {
               	image_angle = lerp(image_angle,2,0.2);
               }
               else 
               {
               	image_angle = 0;
                   // Terminou tudo 
                   
                   terminou = false;
                   
                   sendo_usada = false;
               }
           	
           }
    } 
    else 
    {
        
       if (image_angle < 150 && terminou == false) 
       {
               sendo_usada = true;
               //image_angle -= 23;
               image_angle = lerp(image_angle,180,0.15);
       }
       else  // Ele ao menos chegou ao -150
       {
               terminou = true;
       }
        
        
        
       if (terminou) 
       {
           if (image_angle > 0) 
           {
               image_angle = lerp(image_angle,-2,0.2);
           }
           else 
           {
               image_angle = 0;
               // Terminou tudo 
               
               terminou = false;
               
               sendo_usada = false;
           }
           
       }
    }
    
    // Eu vu devolver sendo usada
    return sendo_usada;
}