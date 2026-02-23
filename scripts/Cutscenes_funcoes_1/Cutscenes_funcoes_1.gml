#region FUNCOES DE UTILIDADE DA CUSTSCENE

#region CUTSCENE ESPERAR ANALOGIA PARA ENTEDIMENTO
/*Analogia do Micro-ondas:
O Micro-ondas está desligado (timer = -1).

Você chega e coloca 30 segundos (timer = 30).

Ele começa a apitar: 29, 28, 27...

Quando chega em 0, ele faz "BIP!", termina a tarefa (return true)
e volta a ficar desligado esperando o próximo uso (timer = -1).
*/
#endregion

function cutscene_esperar(_frames)
{

static _timer = -1;

if (_timer == -1 ) _timer = _frames

_timer --
	
	if (_timer <= 0)
	{
	
	_timer = -1
	return true
	
	}
	
	return false
	
	
}

function cutscene_dialogo (_texto_array, _portrait_array)
{
    static _criou_caixa = false;

    if (!instance_exists(obj_caixa_dialogo) && _criou_caixa == false)
    {
        var _inst = instance_create_depth(0, 0, 1, obj_caixa_dialogo);    
        _inst.dialogo_dados = {
			
			texto : _texto_array, 
			portrait : _portrait_array 
			};
			
        _criou_caixa = true;
        return false;
    }

    if (_criou_caixa == true && !instance_exists(obj_caixa_dialogo))
    {
        _criou_caixa = false; // Reseta para a próxima vez
        return true; // AVISA O MANAGER QUE ACABOU!
    }

    return false;
}


#endregion


#region  CUTSCENES!!

function EXEMPLO()
{
	
		
	with(obj_pl)
	{
		troca_estado(estado_cutscene,[spr_pl_idle_no_combat])	
	}
	
	var _inst = instance_create_depth(0, 0, -99999, obj_cutscene_manager)

	
	with(_inst)
	{
		ativa = true
		
	cena_lista = [
    [cutscene_esperar, [40]], // PASSO 0 (Função, [Arg])
    
    [cutscene_dialogo, [["Ahhh... que cheiro PODRE!","Aqui fede mais que o celeiro da Vanny....."], [spr_emika_portrait,spr_emika_portrait]]], // PASSO 1
    
    [cutscene_esperar, [40]]  // PASSO 2
];

			
		
		
	}
	
}

function cutscene_tocar_som(_args)
{
	
	var som = _args
	
	if (is_array(_args))
	{
		som = _args[0]	
	}
	
	audio_play_sound(som,10,false);
	
	return true;
	
}




function fade_in_out(_args)
{
	
	var _tipo = _args; // "in" ou "out"
    static _criou = false;

    if (!_criou && !instance_exists(obj_fade)) {
        var _inst = instance_create_depth(0, 0, -10000, obj_fade);
        if (_tipo == "in") {
            _inst.alpha = 1;
            _inst.alvo_alpha = 0; // Vai clarear
        } else {
            _inst.alpha = 0;
            _inst.alvo_alpha = 1; // Vai escurecer
        }
        _criou = true;
        return false;
    }

    if (instance_exists(obj_fade) && obj_fade.finalizou) {
        instance_destroy(obj_fade);
        _criou = false;
        return true;
    }

    return false;
}
	


// Se o objeto foi destruído (porque acabou a array), avançamos a Playlist










#endregion