function salvar_jogo() {
    // Garante que o player existe antes de salvar
    if (!instance_exists(obj_pl)) return;
	


    var _dados = {
        check_room : room,
        check_x : obj_pl.x,
        check_y : obj_pl.y,
        hp : obj_pl.vida,
		
    };
    
    var _string = json_stringify(_dados);
    
    // Criando o buffer
    var _buffer = buffer_create(string_byte_length(_string) + 1, buffer_fixed, 1);
    buffer_write(_buffer, buffer_string, _string);
    buffer_save(_buffer, "save_emika.json");
    buffer_delete(_buffer);
    
    show_debug_message("ARQUIVO SALVO EM: " + game_save_id + "save_emika.json");
}

function carregar_jogo() {
    if (!file_exists("save_emika.json")) {
        show_debug_message("ERRO: Arquivo de save não encontrado!");
        return;
    }





    var _buffer = buffer_load("save_emika.json");
    // buffer_string aqui lê até encontrar o caractere nulo que o buffer_write colocou
    var _string = buffer_read(_buffer, buffer_string);
    buffer_delete(_buffer);

    var _dados = json_parse(_string);

    // Salva nas globais
    global.target_x = _dados.check_x;
    global.target_y = _dados.check_y;
    
    // Vai para a sala
  var _tran = instance_create_depth(0, 0, -9999, obj_loading_screen);
		_tran.alvo_room = _dados.check_room;
    

	
    show_debug_message("DADOS CARREGADOS: Indo para a sala " + room_get_name(_dados.check_room));
}