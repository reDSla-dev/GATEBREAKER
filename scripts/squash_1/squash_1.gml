//SQUASH AND STRETCH
//SQUASH AND STRETCH

function inicia_efeito_mola(){
	//inicia o efeito
    
	xscale = 1
	yscale =1
	
}

function  efeito_mola (_xscale =1,
_yscale = 1){
// faz o efeito
    
yscale = _yscale
xscale = _xscale
}


function retorna_mola(qtd = .1)

{
    
    //desfaz, coloque no step
xscale = lerp (xscale,1,qtd)	
yscale = lerp (yscale,1,qtd)	
	
}