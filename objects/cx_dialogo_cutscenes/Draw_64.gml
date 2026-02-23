// [ SISTEMA DE DESENHO DO DIALOGO]
// SE NAO TEM DIALOGO SAIO

if (!variable_instance_exists(id, "dialogo_dados") || dialogo_dados == noone) exit;

	

	var pass = keyboard_check_pressed(vk_enter) 
	var gui_W = display_get_gui_width();
	var gui_H = display_get_gui_height()
	var spr_W = sprite_get_width(spr_cx_dialogo)
	var spr_H = sprite_get_height(spr_cx_dialogo)
	
	
	
	var Larg_gui_em_px = (gui_W / spr_W)
	_Escala_X = lerp(_Escala_X,Larg_gui_em_px, 0.06);
	var Escala_y = (gui_H * 0.2) / spr_H
	var _yy = gui_H - (Escala_y * spr_H);
	
	draw_sprite_ext(spr_cx_dialogo, 0, 0, _yy, _Escala_X, Escala_y, 0, c_white, 1)
	
	// Desenhando o portrait agora
	var _retrato = dialogo_dados.portrait[page]
	var Escala_retrato = (gui_H * 0.2) / sprite_get_height(_retrato);
var _ret_larg = Escala_retrato * sprite_get_width(_retrato);
draw_sprite_ext(_retrato, 0, 0, _yy, Escala_retrato, Escala_retrato, 0, c_white, 1);


// AGORA O TEXTOOO
var _txt = scribble(dialogo_dados.texto[page]).starting_format("Pixel", c_white)
_txt = _txt.scale(.5)

var _txt_tam = string_length(dialogo_dados.texto[page]) + 1;
var array_tam_txt = array_length(dialogo_dados.texto);


typist.function_per_char(soma_indice);


if (pass)
{
	if (indice < _txt_tam)
	{
		typist.skip(_txt_tam)	// se o texto nao acabou e eu aperto enter
		// o texto inteiro  renderiza
	}
}




//se apertar e a pagina nao for a ultima
if pass and  (page < array_tam_txt - 1 )
	{
	
	if  indice	>= _txt_tam
	// se o indice tive do tamanho do txt o tt acabou
		{
	 // eu passo a page
			indice = 0 //zero o indice
			typist.reset()//e por garantia resero o typist
			page++
		}
	}
	
	
//se clicar pra passar, tiver no ultimo texto,
//e todo teto tiver renderizado, destroi
if			 pass			 &&
(page == array_tam_txt - 1 ) &&
indice >= _txt_tam
{
	
instance_destroy()

}

var margem = 32; 
_txt.wrap(gui_W - margem - 200).draw(margem + _ret_larg + 30, _yy + margem, typist);

