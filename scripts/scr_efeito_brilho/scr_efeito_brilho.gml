
//iniciar o efeito de brilho, coloque no CREATE

//essa função inicia as variaveis de brilho
//voce pode definir a cor inicial
function inicia_efeito_brilho()
{
    
    xscale = 1
   yscale = 1
    dir = 1
    alpha_brilho     = 0
    cor_brilho     = c_white //cor inicial
    
    
    
}

//voce usa essa funcao para fazer ele brilhar
//aqui voce  pode definir a cor
//no parametro 2 voce define a intensidade do brilho
// 1 é forte 2 é inexistente
function aplica_brilho(_cor = c_white, _valor = 1)
{
    
    alpha_brilho = _valor
    cor_brilho = _cor
    
}


//essa funcao faz o brilho sumir
//voce pode mudar a velocidade disso
// 1 é instantaneo
//e 0 nunca acontece nada
//escolha entre 0.algo entre eles
function retorna_brilho(_vel = .1)
{
    
    
    alpha_brilho = lerp(alpha_brilho,0,_vel)
    
}


//funcao para DESENHAR o brilho
// use essa funcao APOS usar o efeito brilho
//

function desenha_brilho()

{
    
    if (alpha_brilho <= 0.01)  return;
 
    
    shader_set(sh_muda_cor)
draw_sprite_ext(sprite_index,image_index,x,y, xscale * dir, yscale, 0 , cor_brilho,alpha_brilho)

shader_set(-1)
    
    
}

