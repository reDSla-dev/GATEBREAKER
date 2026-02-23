	hspd = 0;		 //vel horizontal
	vspd = 0;	   	//velocidade vertical
	max_spd = 2.5;	//velocidade max
	accel = .75;		//aceleração
	fric = 1.25;		//frenagem
	right = false;
	left = false;
	jump = false;    
	jump_force = -3; // força do pulo
	grav = .3; //força da gravidade
	coyote_timer_max = 10
	coyote_timer = 0

    spell = noone

dir = 1;
lista_sprites = [spr_idle_pl] // lista padrao

	indice_sprite = 0; // qual sprite esta



//VARIAVEIS DE ESTADO
vida = 5
vida_max = 5
estado = noone; 
chao = false;
debug_estado = ""
debug = false
global.spawn_id = -1 // começa sem destino

colisoes = [obj_colisao];

mask_index = spr_idle_pl

//VARIAVEIS DE CUTSCENE
//================================//




//INICIANDO FUNÇÕES DE SCRIPTS
inicia_efeito_mola()


//FUNÇÃO DE TROCA DE SALA
metodo_checar_transicao = function()
{
  // 4. Checar Gatilho de Transição (Se ela tocou o sensor no fundo do buraco)
    var _sensor = instance_place(x, y, obj_transicao_gatilho);
	
    if (_sensor) 
	{
	   realiza_transicao(_sensor);
    }
}

//FUNÇÕES DE SPRITES
//======================//
troca_sprite = function(_sprite = spr_parede)
{
    //Função para quando a sprite trocar
	//caso o indice esteja no 2 ele volte para 0
	
    if (sprite_index != _sprite )
	{
	    sprite_index = _sprite
	    image_index = 0
	}  
}

//[/]//
 ajusta_escala = function ()
{
    if (hspd != 0)
	dir= sign(hspd)
    
}
//[/]//
acabou_animacao = function (){
    
 var _spd = sprite_get_speed(sprite_index) / FPS
    
	
        if (image_index + _spd >= image_number)
 {
    
  return true
      
 }   
}
//[/]//
//METODO PARA CORRER PELO ARRAY DAS SPRITES
metodo_transicao_sprite = function()
{
	
	troca_sprite(lista_sprites[indice_sprite]);
	var qtd = array_length(lista_sprites ) - 1;
			
	if acabou_animacao() && indice_sprite < qtd
		{
			indice_sprite++	
		}

}
//[/]//

pega_input = function()
{
	
	 right = keyboard_check(ord("D"))
	left = keyboard_check(ord("A"))
	 jump = keyboard_check(vk_space);
   
    
    var move = right - left
    
    if move
        return true
	
}


function approach(atual,destino,quantidade)
{

    if (atual < destino)    
    {
        return min(atual + quantidade,destino)
    }
    else {
    	return max(atual - quantidade , destino)
    }
}

checa_chao = function()
{
	if(is_array(colisoes))
    chao = place_meeting(x , y + 1 ,colisoes)
}

troca_estado = function(_estado =  estado_parado, _lista_sprites = lista_sprites[spr_idle_pl])
{

	estado = _estado
	indice_sprite = 0
	lista_sprites = _lista_sprites;
	sprite_index = lista_sprites[indice_sprite]
	
}

aplica_velocidade = function()
{

checa_chao()
    
    var target = ( ( right - left ) * max_spd );
    
    
    
 if (target != 0) // se direita diferente de esquerda
	 {
		image_xscale = dir
		 // objeto da velocidade é atingir a velocidade maxima baseada na direcao
		hspd = approach(hspd, target, accel)
		
	 }else {  hspd = approach(hspd, 0 , fric )} // senao eu começo a parar
	 
 
 //SISTEMA DE COLISAO HORIZONTAL
 //------------------//
 if place_meeting(x + hspd , y , colisoes )
 {	
	 var safety = 0;
	 
	while (( !place_meeting( x + sign( hspd ), y , colisoes )) && safety < 100) // ele tenta por 100 frames pra nao sr infinito e travar o jogo
	{
        x += sign(hspd); 
		safety++
	 }
 hspd = 0;
 }
 
 
x += hspd;
//-------------------//

//SISTEMA DE COLISAO VERTICAL E PULO
//---------------------------//
if (chao) // se encosto no chao
{
	
coyote_timer = coyote_timer_max // tenhgo tempo do coyote timer pra pular

}
	else // SE SAIO DO CHAO	
	{
		
	coyote_timer-- //o coyote timer começa a diminuir, o tempo pra pular esta acabando!
	var grav_atual = grav
		
		if ((vspd < 0) && !jump) //s eu solto o botao de pular enquanto estou no ar, dobro
				 {
					grav_atual = grav * 2	 
				 }	 
		//CONTUDO EU MUDO ISSO SE EU JA ESTIVER NO ALTO
		
		 if (abs(vspd) < 1.5 )
		 {
			 grav_atual = grav * .5
			
		 }
		 vspd += grav_atual
		 
	}



	if (jump && coyote_timer > 0) // SE EU PULO E O COYOTE TA NA JANELA DE TEMPO
	{
		vspd = jump_force  // e eu aplico a força do pulo
		coyote_timer = 0 //nao tem mais coyote
		
	}


if place_meeting( x , y + vspd , colisoes )
{
	var safety = 0
	while(!place_meeting(x,y + sign(vspd),colisoes) && safety < 100)
	{
		y += sign(vspd)	
		safety++
	}
	vspd = 0
}

	y += vspd
}
//------------------------------//

cast = function()
{
    
    var l_click = mouse_check_button_pressed(mb_left)
        
    if l_click && global.magia_equipada != noone
    {
        tremer(15)
        var atk = instance_create_layer(x,y - sprite_height/2,"spells_bullets",active_spell_control)
        atk.sprite = global.magia_equipada.sprite_spell
        atk.speed = global.magia_equipada.vel   
    }
    
    
}

#region CADEIA DE ESTADOS!!!!!!!!!!!!!!!!!!!!!!!!!

//ESTADO PARADO
//-----------------------------------------------------------//
estado_parado = function()
{
debug_estado = "estado_parado"
aplica_velocidade()
metodo_transicao_sprite()

if (right xor left)
{
troca_estado(estado_andando,[spr_pl_walk])
}

if !chao  
{
//troca_estado(estado_pulo,[suas sprites])	
}

	
	
	
}

estado_andando = function ()
{
    
    aplica_velocidade()
    if (right == left)
    {
        troca_estado(estado_parado,[spr_idle_pl])
        
    }
    

}

estado = estado_parado