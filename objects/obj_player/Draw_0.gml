// Eu quero desenhar o meu player
//draw_self();


// Desenhando a sombra do objeto 
desenha_sombra(.6);

// Desenhando o meu personagem e fazendo ele olhar para o lado certo
draw_sprite_ext(sprite_index,
                image_index,x,y,
                dir,image_yscale,
                image_angle,image_blend
                ,image_alpha);

// Debug de estado

if (debug== true) 
{
    // Desenhando o estqado atual na cabeça da raposa
	draw_text(x-sprite_width/2,y-sprite_height,estado_txt);
}
