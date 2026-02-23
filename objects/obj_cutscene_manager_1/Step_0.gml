// --- EVENTO STEP DO obj_cutscene_manager ---

// 1. Trava de segurança: se não estiver ativa, não processa nada.
if (!ativa) exit;

// 2. Verifica se ainda existem ações pendentes na "Playlist" (cena_lista)
if (passo_atual < array_length(cena_lista)) 
{
	//BASICAMENTE AQUI EU VOU ETIQEUTAR OS 2 ARGUMENTOS DO ARRAY
    // Pega os dados do passo atual: [NomeDaFunção, [ArrayDeArgumentos]]
    var _passo = cena_lista[passo_atual];
    var _script = _passo[0]; // A função (ex: cutscene_esperar)
    var _args = _passo[1];   // Os dados (ex: [40])
    
    // 3. A GRANDE SACADA: 
/*
	Esse if script execute ext me deu dor de cabeça pra entender, ams basicamente
	// nesse objeto a cena lista vai receber um array com a funcoes que vai fazer

*/
    if (script_execute_ext(_script, _args)) 
    {
        passo_atual++; // Se a função retornou TRUE, pula para a próxima ação
    }
} 
else 
{
    // 4. FIM DA LINHA: Se não há mais passos, encerra a cutscene.
    ativa = false;
    
    // Devolve o controle ao player (tira ele do estado de cutscene)
    if (instance_exists(obj_pl)) obj_pl.estado = obj_pl.estado_parado;
    
    // Auto-destruição para limpar a memória da sala
    instance_destroy(); 
}