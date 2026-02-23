/// @function realiza_transicao(_sensor_instancia)
/// @description Gerencia a mudança de sala e define o ponto de spawn para o player persistente.
/// @param {instance} _sensor_instancia O ID da instância do gatilho/sensor que contém as variáveis de destino.

function transicao_salas (_destino)
{
	

if !instance_exists(o_transition)
{
	var inst = instance_create_layer(x,y,layer,o_transition)	

	
	
	inst.target_room = _destino
	
	
	
	
	
}
	
	
}	

/*REALIZA TRASNSICAO É PARA TRANSICOES DE MAPA, ROOMS DE MAPA, 
ENQUANTO A FUNCAO TRANSICAO SALAS, É O INTERMEDIO ENTRE SALAS COMO MENU PARA CUTSCENE
CUTSCENE PARA GAME ETC

*/




function realiza_transicao(_sensor_instancia) {
    // 1. Prevenção: Só inicia se não houver outra transição em curso
    if (!instance_exists(o_transition)) {
        
        // 2. Passagem de bastão: Salva a "etiqueta" (String) do spawn. 
        // Na nova sala, o obj_pl lerá isso no Room Start para saber onde se posicionar.
		//o transição gatilho é posicionado na room, e la voce fala seu id destino
		//apos isso ele vai procurar(na sala de destino) pelo evento
		//Room start com a global spawn id se tem alguma instancia do obj spawn
		//com o destino que lhe foi passado
        global.spawn_id = _sensor_instancia.id_destino;
        
        // 3. Execução: Cria o objeto de transição visual
        var _inst = instance_create_layer(x, y, "interativos", o_transition);
        
        // 4. Destino: Informa ao objeto de transição para qual sala o jogo deve mudar
        _inst.target_room = _sensor_instancia.sala_de_destino;
    }
}