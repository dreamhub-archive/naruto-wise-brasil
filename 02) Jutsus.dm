obj/jutsu
	icon='hotkeys.dmi'
	layer=802
	desc="No"
	MouseEntered()
		usr.DeSC.maptext="<text align=top><font color=black>[desc]"
		if(name=="Jutsu de Disfarce")desc={"Jutsu de Disfarce: Esta técnica permite que um ninja possa parecer algo usando um pano ou um pedaço de pano se misturando com um objeto, tornando-se invisível. Konohamaru usa esta técnica constantemente no início da série para tentar enganar Naruto Uzumaki, mas usa disfarces baratos, como a rocha quadrada com os buracos para os olhos, capas com estampas incorretas ou giradas em uma orientação diferente do ambiente, ou simplesmente não cobrindo-se completamente, dessa forma desfazendo a ilusão.
		Esquiva + [usr.JutsudeDisfarceTot]"}
		..()
	proc/Ini_Jutsu()
		..()
	New()
		spawn(0.2)Ini_Jutsu()
		..()

	Jutsu_de_Disfarce
		desc={"Jutsu de Disfarce: Esta técnica permite que um ninja possa parecer algo usando um pano ou um pedaço de pano se misturando com um objeto, tornando-se invisível. Konohamaru usa esta técnica constantemente no início da série para tentar enganar Naruto Uzumaki, mas usa disfarces baratos, como a rocha quadrada com os buracos para os olhos, capas com estampas incorretas ou giradas em uma orientação diferente do ambiente, ou simplesmente não cobrindo-se completamente, dessa forma desfazendo a ilusão.
		Esquiva + ?"}
	Assassinato_Silencioso
		desc={" Assassinato Silencioso: Como o nome sugere, trata-se de um método de assassinato shinobi que consiste em eliminar o alvo de maneira efetiva e silenciosa, geralmente, por trás com uma lâmina. Dado que o shinobi se desloca em silêncio, seus ataques dificilmente podem ser defendidos, já que não podem ser previstos em virtude da movimentação que o usuário executa até alcançar seu alvo. O usuário, muitas vezes, corta a garganta do oponente, impedindo qualquer grito ou outras manifestações da vítima, que revelariam a posição do assassino.
		 Ataque: 110% TaiJutsu
		 _ 120% TaiJutsu se o acerto for nas costas
		 . 120% TaiJutsu se o acerto for nas costas"}
	Corte_Voador
		desc={" Corte Voador: O usuário joga a Kubikiribouchou em seu oponente, causando dano à medida que gira em direção a ele. Se a Kubikiribouchou ficar presa em algo ou acerta o inimigo, o usuário pode ficar sobre ela.
		 Ataque: 110% TaiJutsu"}
	Grande_Arvore
		desc={" Grande Árvore: Um ataque a distância
		 Ataque: 90% Ninjutsu"}
	Grande_Raiz
		desc={" Grande Raíz: Um ataque a próximo
		 Ataque: 53% Ninjutsu"}
	Fuuma_Shuriken
		desc={" Fuuma Shuriken: Um ataque a distância
		 Ataque: 105% Ninjutsu"}
	Clo_Nor
		desc={" Clones: Jutsu básico, cria 3 clones com 1 de vida."}
	Clo_Som
		desc={"Clones das Sombras: Cria 6 Kage Bunshins com
		 vida = Owner/24 / dano = Owner/24 / demais status 1"}
	Sab_Tai
		desc={"Sabaku Taisou: "}
	Regenerar
		desc={"Descansar: Você começará a se curar"}
	Byakugan
		desc={"Byakugan: "}
	Bak_Hek
		desc={"Bakuryu Heki: "}
	Hakke_K
		desc={"Hakke Kuushou: Desloca o oponente
		Ataque: 108% Taijutsu"}
	Funeral
		desc={"Funeral do Deserto: Utilizando a areia de sua cabaça, Gaara captura os alvos e os deixa semienterradas e imobilizados. Como a areia pode assumir qualquer forma, por mais que o alvo tente se defender, é difícil escapar.
		Ataque: 120% Ninjutsu"}
	Chi_Kou
		desc={"Chidori Kouken: "}
	Rai_Kir
		desc={"Raiton Kirin: "}
	Chi_Nag
		desc={"Chidori Nagashi: "}
	Chi_Sen
		desc={"Chidori Senbon: "}
	Kat_Hou
		desc={"Katon Housenka: "}
	Atc_Amb_Lad
		desc={"Atacando em Ambos os Lados: "}
	Som_Fol_Dan
		desc={"Sombra da Folha Dançante: "}
	Tat_Atq_Sur
		desc={"Tática de Ataque Surpresa: "}
	Pun_Ada
		desc={"Punho Adamantino:
		Ataque: 130% Taijustu"}
	Ent_Din
		desc={"Entrada Dinâmica:
		Ataque: 120% Taijutsu"}
	Flux
		desc={"Fluxo da Cachoeira de Areia Movediça:
		Ataque: 91% Ninjutsu"}
	Lan
		desc={"Lança de Areia de Ferro:
		Ataque: 95% Ninjutsu"}
	Armadura_de_areia
		desc={"Armadura de areia: técnica de proteção de Gaara que consiste em envolver o seu próprio corpo com areia para aumentar sua defesa.
		Defesa: 400% Defesa"}
	Escudo_de_areia
		desc={"Escudo de areia: Sempre que Gaara está prestes a ser golpeado, a areia o cerca automaticamente e o protege.
		Defesa: 200% Defesa"}
	Sennem_Goroshi
		desc={"Sennem Goroshi: o dano acontece caso oponente esteja de costas
		Ataque: 300% Taijutsu"}
	Cabecada
		desc={" Cabeçada: Um ataque básico
		 Ataque: 87% Taijutsu"}
	Rasengan
		desc={" Rasengan: Um jutsu avançado
		 Ataque: 100% chakra"}
	Oodama_Rasengan
		desc={" Oodama Rasengan: Um jutsu avançado
		 Ataque: 110% chakra"}
	Chakra_Abundante
		desc={" Chakra Uzumaki: ???
		 Regeneração: 240% em chakra"}
	Golpe
		desc={"Golpe: Um ataque muito básico
		Ataque: 107% Taijutsu"}
	Chute
		desc={"Chute: Um ataque básico
		Ataque: 108% Taijutsu"}
	Juuken_Ryuu
		desc={"Juuken Ryuu: Este ataque ignora 50% da defesa e retira 1.5% do chakra
		Ataque: 107% Taijutsu"}
	Oito_Trigramas_Sessenta_e_Quatro_Palmas
		desc={"Oito trigramas sessenta e quatro palmas: São 4 hits em 1 adversário
		Ataque: 104% Taijutsu"}
	Oito_Trigramas_Palmas_Giratorias_do_Ceu
		desc={"Oito trigramas palmas giratórias do céu:
		Ataque: 101% Taijutsu"}
	Okasho_Punch/desc={"Okasho Punch: "}
	Kuchiyose/desc={"Kuchiyose no jutsu: Sakura invoca Katsuyu"}
	Laminas_s/desc={"Lâminas:"}
	rasen_shuriken/desc={" Rasen Shuriken: Um jutsu poderoso
		 Ataque: 60% Ninjutsu"}
	d_Shunshin/desc={"Shunshin no Jutsu:"}
	Rai_Gyak/desc={"Raiton Gyakuage:"}
	Elevacao_Inversa/desc={"Elevação Inversa:"}

	Shuriken_de_areia
		icon_state="12"
		name="Shuriken de areia"
		Ini_Jutsu()
			if(contents.len==0)
				clone=new/obj/jutsu2/Shuriken_de_areia2
				contents+=clone
			if(clone)
				var/mob/J=loc
				if(J&&J.client)J.client.screen+=clone
	Jutsu_de_Disfarce
		icon_state="A81"
		name="Jutsu de Disfarce"
		Ini_Jutsu()
			if(contents.len==0)
				clone=new/obj/jutsu2/Jutsu_de_DisfarceB
				contents+=clone
			if(clone)
				var/mob/J=loc
				if(J&&J.client)J.client.screen+=clone
	Assassinato_Silencioso
		icon_state="A80"
		name="Assassinato Silencioso"
		Ini_Jutsu()
			if(contents.len==0)
				clone=new/obj/jutsu2/Assassinato_SilenciosoB
				contents+=clone
			if(clone)
				var/mob/J=loc
				if(J&&J.client)J.client.screen+=clone
	Corte_Voador
		icon_state="A80"
		name="Corte Voador"
		Ini_Jutsu()
			if(contents.len==0)
				clone=new/obj/jutsu2/Corte_VoadorB
				contents+=clone
			if(clone)
				var/mob/J=loc
				if(J&&J.client)J.client.screen+=clone
	Grande_Raiz
		icon_state="A80"
		name="Grande Raíz"
		Ini_Jutsu()
			if(contents.len==0)
				clone=new/obj/jutsu2/Grande_RaizB
				contents+=clone
			if(clone)
				var/mob/J=loc
				if(J&&J.client)J.client.screen+=clone
	Grande_Arvore
		icon_state="A79"
		name="Grande Árvore"
		Ini_Jutsu()
			if(contents.len==0)
				clone=new/obj/jutsu2/Grande_ArvoreB
				contents+=clone
			if(clone)
				var/mob/J=loc
				if(J&&J.client)J.client.screen+=clone
	Fuuma_Shuriken
		icon_state="A78"
		name="Fuuma Shuriken"
		Ini_Jutsu()
			if(contents.len==0)
				clone=new/obj/jutsu2/Fuuma_ShurikenB
				contents+=clone
			if(clone)
				var/mob/J=loc
				if(J&&J.client)J.client.screen+=clone
	Elevacao_Inversa
		icon_state="ei"
		name="Elevação Inversa"
		Ini_Jutsu()
			if(contents.len==0)
				clone=new/obj/jutsu2/Elevacao_Inversa
				contents+=clone
			if(clone)
				var/mob/J=loc
				if(J&&J.client)J.client.screen+=clone
	Rai_Gyak
		icon_state="rai_d"
		name="Raiton Gyakuage"
		Ini_Jutsu()
			if(contents.len==0)
				clone=new/obj/jutsu2/Rai_Gyak
				contents+=clone
			if(clone)
				var/mob/J=loc
				if(J&&J.client)J.client.screen+=clone
	d_Shunshin
		icon_state="d_shu"
		name="Shunshin no Jutsu"
		Ini_Jutsu()
			if(contents.len==0)
				clone=new/obj/jutsu2/d_Shunshin
				contents+=clone
			if(clone)
				var/mob/J=loc
				if(J&&J.client)J.client.screen+=clone
	Gaara_no_jutsu
		icon='hotkeys.dmi'
		icon_state="Lâminas"
		name="Gaara no jutsu"
		Ini_Jutsu()
			if(contents.len==0)
				clone=new/obj/jutsu2/Gaara_no_jutsu
				contents+=clone
			if(clone)
				var/mob/J=loc
				if(J&&J.client)J.client.screen+=clone
	Laminas_s
		icon='hotkeys.dmi'
		icon_state="Lâminas"
		name="Lâminas"
		Ini_Jutsu()
			if(contents.len==0)
				clone=new/obj/jutsu2/Laminas_s
				contents+=clone
			if(clone)
				var/mob/J=loc
				if(J&&J.client)J.client.screen+=clone
	Kuchiyose
		icon='hotkeys.dmi'
		icon_state="Kuchiyose"
		name="Kuchiyose no jutsu"
		Ini_Jutsu()
			if(contents.len==0)
				clone=new/obj/jutsu2/Kuchiyose
				contents+=clone
			if(clone)
				var/mob/J=loc
				if(J&&J.client)J.client.screen+=clone
	Okasho_Punch
		icon='hotkeys.dmi'
		icon_state="Okasho Punch"
		name="Okasho Punch"
		Ini_Jutsu()
			if(contents.len==0)
				clone=new/obj/jutsu2/Okasho_Punch
				contents+=clone
			if(clone)
				var/mob/J=loc
				if(J&&J.client)J.client.screen+=clone
	Clo_Nor
		icon='hotkeys.dmi'
		icon_state="Clonagem"
		name="Técnica de Clonagem"
		Ini_Jutsu()
			if(contents.len==0)
				clone=new/obj/jutsu2/Clo_Nor2
				contents+=clone

			if(clone)
				var/mob/J=loc
				if(J&&J.client)J.client.screen+=clone
	Clo_Som
		icon_state="18"
		name="Clones das Sombras"
		Ini_Jutsu()
			if(contents.len==0)
				clone=new/obj/jutsu2/Clo_Som2
				contents+=clone
			if(clone)
				var/mob/J=loc
				if(J&&J.client)J.client.screen+=clone
	Sab_Tai
		icon_state="30"
		name="Sabaku Taisou"
		Ini_Jutsu()
			if(contents.len==0)
				clone=new/obj/jutsu2/Sab_Tai2
				contents+=clone
			if(clone)
				var/mob/J=loc
				if(J&&J.client)J.client.screen+=clone
	Regenerar
		icon_state="Rest"
		name="Regenerar"
		Ini_Jutsu()
			if(contents.len==0)
				clone=new/obj/jutsu2/Regenerar
				contents+=clone
			if(clone)
				var/mob/J=loc
				if(J&&J.client)J.client.screen+=clone
	Byakugan
		icon_state="30"
		name="Byakugan"
		Ini_Jutsu()
			if(contents.len==0)
				clone=new/obj/jutsu2/Byakugan
				contents+=clone
			if(clone)
				var/mob/J=loc
				if(J&&J.client)J.client.screen+=clone
	Bak_Hek
		icon_state="30"
		name="Bakuryu Heki"
		Ini_Jutsu()
			if(contents.len==0)
				clone=new/obj/jutsu2/Bak_Hek2
				contents+=clone
			if(clone)
				var/mob/J=loc
				if(J&&J.client)J.client.screen+=clone
	Hakke_K
		icon_state="hk"
		name="Hakke Kuushou"
		Ini_Jutsu()
			if(contents.len==0)
				clone=new/obj/jutsu2/Hakke_K2
				contents+=clone
			if(clone)
				var/mob/J=loc
				if(J&&J.client)J.client.screen+=clone
	rasen_shuriken
		icon_state="rasen"
		name="Rasen Shuriken"
		Ini_Jutsu()
			if(contents.len==0)
				clone=new/obj/jutsu2/rasen_shuriken
				contents+=clone
			if(clone)
				var/mob/J=loc
				if(J&&J.client)J.client.screen+=clone
	Funeral
		icon_state="A82"
		name="Funeral do Deserto"
		Ini_Jutsu()
			if(contents.len==0)
				clone=new/obj/jutsu2/Funeral
				contents+=clone
			if(clone)
				var/mob/J=loc
				if(J&&J.client)J.client.screen+=clone
	Chi_Kou
		icon_state="29"
		name="Chidori Kouken"
		Ini_Jutsu()
			if(contents.len==0)
				clone=new/obj/jutsu2/Chi_Kou2
				contents+=clone
			if(clone)
				var/mob/J=loc
				if(J&&J.client)J.client.screen+=clone
	Rai_Kir
		icon_state="28"
		name="Raiton Kirin"
		Ini_Jutsu()
			if(contents.len==0)
				clone=new/obj/jutsu2/Rai_Kir2
				contents+=clone

			if(clone)
				var/mob/J=loc
				if(J&&J.client)J.client.screen+=clone
	Chi_Nag
		icon_state="25"
		name="Chidori Nagashi"
		Ini_Jutsu()
			if(contents.len==0)
				clone=new/obj/jutsu2/Chi_Nag2
				contents+=clone
			if(clone)
				var/mob/J=loc
				if(J&&J.client)J.client.screen+=clone
	Chi_Sen
		icon_state="23"
		name="Chidori Senbon"
		Ini_Jutsu()
			if(contents.len==0)
				clone=new/obj/jutsu2/Chi_Sen2
				contents+=clone
			if(clone)
				var/mob/J=loc
				if(J&&J.client)J.client.screen+=clone
	Kat_Gou
		icon_state="22"
		name="Katon Goukakyuu"
		Ini_Jutsu()
			if(contents.len==0)
				clone=new/obj/jutsu2/Kat_Gou2
				contents+=clone
			if(clone)
				var/mob/J=loc
				if(J&&J.client)J.client.screen+=clone
	Kat_Hou
		icon_state="24"
		name="Katon Housenka"
		Ini_Jutsu()
			if(contents.len==0)
				clone=new/obj/jutsu2/Kat_Hou2
				contents+=clone
			if(clone)
				var/mob/J=loc
				if(J&&J.client)J.client.screen+=clone
	Atc_Amb_Lad
		icon_state="17"
		name="Atacando em Ambos os Lados"
		Ini_Jutsu()
			if(contents.len==0)
				clone=new/obj/jutsu2/Atc_Amb_Lad2
				contents+=clone
			if(clone)
				var/mob/J=loc
				if(J&&J.client)J.client.screen+=clone
	Som_Fol_Dan
		icon_state="16"
		name="Sombra da Folha Dançante"
		Ini_Jutsu()
			if(contents.len==0)
				clone=new/obj/jutsu2/Som_Fol_Dan2
				contents+=clone
			if(clone)
				var/mob/J=loc
				if(J&&J.client)J.client.screen+=clone
	Tat_Atq_Sur
		icon_state="15"
		name="Tática de Ataque Surpresa"
		Ini_Jutsu()
			if(contents.len==0)
				clone=new/obj/jutsu2/Tat_Atq_Sur2
				contents+=clone
			if(clone)
				var/mob/J=loc
				if(J&&J.client)J.client.screen+=clone
	Pun_Ada
		icon_state="14"
		name="Punho Adamantino"
		Ini_Jutsu()
			if(contents.len==0)
				clone=new/obj/jutsu2/Pun_Ada2
				contents+=clone
			if(clone)
				var/mob/J=loc
				if(J&&J.client)J.client.screen+=clone
	Ent_Din
		icon_state="13"
		name="Entrada Dinâmica"
		Ini_Jutsu()
			if(contents.len==0)
				clone=new/obj/jutsu2/Ent_Din2
				contents+=clone
			if(clone)
				var/mob/J=loc
				if(J&&J.client)J.client.screen+=clone
	Flux
		icon_state="A86"
		name="Fluxo da Cachoeira de Areia Movediça"
		Ini_Jutsu()
			if(contents.len==0)
				clone=new/obj/jutsu2/Flux2
				contents+=clone
			if(clone)
				var/mob/J=loc
				if(J&&J.client)J.client.screen+=clone
	Lan
		icon_state="A85"
		name="Lança de Areia de Ferro"
		Ini_Jutsu()
			if(contents.len==0)
				clone=new/obj/jutsu2/Lan2
				contents+=clone
			if(clone)
				var/mob/J=loc
				if(J&&J.client)J.client.screen+=clone
	Armadura_de_areia
		icon_state="A84"
		name="Armadura de areia"
		Ini_Jutsu()
			if(contents.len==0)
				clone=new/obj/jutsu2/Armadura_de_areia2
				contents+=clone
			if(clone)
				var/mob/J=loc
				if(J&&J.client)J.client.screen+=clone
	Escudo_de_areia
		icon_state="A83"
		name="Escudo de areia"
		Ini_Jutsu()
			if(contents.len==0)
				clone=new/obj/jutsu2/Escudo_de_areia2
				contents+=clone
			if(clone)
				var/mob/J=loc
				if(J&&J.client)J.client.screen+=clone
	Sennem_Goroshi
		icon_state="7"
		name="Sennem Goroshi"
		Ini_Jutsu()
			if(contents.len==0)
				clone=new/obj/jutsu2/Sennem_Goroshi2
				contents+=clone
			if(clone)
				var/mob/J=loc
				if(J&&J.client)J.client.screen+=clone
	Cabecada
		icon_state="36"
		name="Cabeçada"
		Ini_Jutsu()
			if(contents.len==0)
				clone=new/obj/jutsu2/Cabecada2
				contents+=clone
			if(clone)
				var/mob/J=loc
				if(J&&J.client)J.client.screen+=clone
	Rasengan
		icon_state="4"
		name="Rasengan"
		Ini_Jutsu()
			if(contents.len==0)
				clone=new/obj/jutsu2/Rasengan2
				contents+=clone

			if(clone)
				var/mob/J=loc
				if(J&&J.client)J.client.screen+=clone
	Oodama_Rasengan
		icon_state="19"
		name="Oodama Rasengan"
		Ini_Jutsu()
			if(contents.len==0)
				clone=new/obj/jutsu2/Oodama_Rasengan2
				contents+=clone
			if(clone)
				var/mob/J=loc
				if(J&&J.client)J.client.screen+=clone
	Chakra_Abundante
		icon_state="6"
		name="Chakra Abundante"
		Ini_Jutsu()
			if(contents.len==0)
				clone=new/obj/jutsu2/Chakra_Abundante2
				contents+=clone
			if(clone)
				var/mob/J=loc
				if(J&&J.client)J.client.screen+=clone
	Golpe
		icon='hotkeys.dmi'
		icon_state="20"
		name="Golpe"
		Ini_Jutsu()
			if(contents.len==0)
				clone=new/obj/jutsu2/Golpe2
				contents+=clone
			if(clone)
				var/mob/J=loc
				if(J&&J.client)J.client.screen+=clone
	Chute
		icon_state="21"
		name="Chute"
		Ini_Jutsu()
			if(contents.len==0)
				clone=new/obj/jutsu2/Chute2
				contents+=clone
			if(clone)
				var/mob/J=loc
				if(J&&J.client)J.client.screen+=clone
	Juuken_Ryuu
		icon_state="JR"
		name="Juuken Ryuu"
		Ini_Jutsu()
			if(contents.len==0)
				clone=new/obj/jutsu2/Juuken_Ryuu2
				contents+=clone
			if(clone)
				var/mob/J=loc
				if(J&&J.client)J.client.screen+=clone
	Oito_Trigramas_Sessenta_e_Quatro_Palmas
		icon_state="128"
		name="Oito Trigramas Sessenta e Quatro Palmas"
		Ini_Jutsu()
			if(contents.len==0)
				clone=new/obj/jutsu2/Oito_Trigramas_Sessenta_e_Quatro_Palmas
				contents+=clone
			if(clone)
				var/mob/J=loc
				if(J&&J.client)J.client.screen+=clone
	Oito_Trigramas_Palmas_Giratorias_do_Ceu
		icon_state="kaiten"
		name="Oito Trigramas Palmas Giratórias do Céu"
		Ini_Jutsu()
			if(contents.len==0)
				clone=new/obj/jutsu2/Oito_Trigramas_Palmas_Giratorias_do_Ceu
				contents+=clone
			if(clone)
				var/mob/J=loc
				if(J&&J.client)J.client.screen+=clone
obj/jutsu2
	icon='hotkeys.dmi';guard='hotkeys.dmi'
	layer=40;meucd=4

obj/jutsu2/Jutsu_de_DisfarceB
	icon_state="A81"
	name="Jutsu de Disfarce";meucd=30
	Click()
		if(usr.s_chakra>1)
			usr.s_chakra-=1
			if(usr.CD(meucd,name,src)==1)
				return 1
		return 0
obj/jutsu2/Assassinato_SilenciosoB
	icon_state="Okasho Punch"
	name="Assassinato Silencioso";meucd=30
	Click()
		if(usr.s_chakra>1)
			usr.s_chakra-=1
			if(usr.CD(meucd,name,src)==1)
				return 1
		return 0
obj/jutsu2/Corte_VoadorB
	icon_state="Okasho Punch"
	name="Corte Voador";meucd=30
	Click()
		if(usr.s_chakra>1)
			usr.s_chakra-=1
			if(usr.CD(meucd,name,src)==1)
				return 1
		return 0

obj/jutsu2/Okasho_Punch
	icon_state="Okasho Punch"
	name="Okasho Punch";meucd=30
	Click()
		if(usr.s_chakra>1)
			usr.s_chakra-=1
			if(usr.CD(meucd,name,src)==1)
				return 1
		return 0
obj/jutsu2/Clo_Nor2
	icon='hotkeys.dmi'
	guard='hotkeys.dmi'
	icon_state="Clonagem"
	name="Técnica de Clonagem";meucd=290
	Click()
		if(usr.s_chakra>50)
			usr.s_chakra-=50
			if(usr.CD(meucd,name,src)==1)
				return 1
		return 0
obj/jutsu2/Grande_RaizB
	icon_state="A80"
	name="Grande Raíz";meucd=4
	Click()
		if(usr.s_chakra>63)
			usr.s_chakra-=63
			if(usr.CD(meucd,name,src)==1)
				return 1
		return 0
obj/jutsu2/Grande_ArvoreB
	icon_state="A79"
	name="Grande Árvore";meucd=4
	Click()
		if(usr.s_chakra>33)
			usr.s_chakra-=33
			if(usr.CD(meucd,name,src)==1)
				return 1
		return 0
obj/jutsu2/Fuuma_ShurikenB
	icon_state="A78"
	name="Fuuma Shuriken";meucd=4
	Click()
		if(usr.s_chakra>3)
			usr.s_chakra-=3
			if(usr.CD(meucd,name,src)==1)
				return 1
		return 0
obj/jutsu2/Gaara_no_jutsu
	icon_state="Lâminas"
	name="Gaara no jutsu";meucd=16
	Click()
		if(usr.s_chakra>1)
			usr.s_chakra-=1
			if(usr.CD(meucd,name,src)==1)
				return 1
		return 0
obj/jutsu2/Laminas_s
	icon_state="Lâminas"
	name="Lâminas";meucd=12
	Click()
		if(usr.s_chakra>1)
			usr.s_chakra-=1
			if(usr.CD(meucd,name,src)==1)
				return 1
		return 0
obj/jutsu2/Kuchiyose
	icon_state="Kuchiyose"
	name="Kuchiyose no jutsu";meucd=360
	Click()
		if(usr.s_chakra>1)
			usr.s_chakra-=1
			if(usr.CD(meucd,name,src)==1)
				return 1
		return 0
obj/jutsu2/Regenerar
	icon_state="Rest"
	name="Regenerar";meucd=7
	Click()
		if(usr.s_chakra>0)
			//usr.s_chakra-=1
			if(usr.CD(meucd,name,src)==1)
				return 1
		return 0
obj/jutsu2/Clo_Som2
	icon='hotkeys.dmi'
	icon_state="1"
	name="Clones das Sombras";meucd=290
	Click()
		if(usr.s_chakra>80)
			usr.s_chakra-=80
			if(usr.CD(meucd,name,src)==1)
				return 1
		return 0
obj/jutsu2/Byakugan
	icon_state="34"
	name="Byakugan";meucd=320
	Click()
		if(usr.s_chakra<100)
			return 0
		if(usr.CD(meucd,name,src)==1)
			usr.s_chakra-=100
			return 1
		return 0
obj/jutsu2/d_Shunshin
	icon_state="d_shu"
	name="Shunshin no Jutsu";meucd=6
	Click()
		if(usr.s_chakra<1)return 0
		if(usr.CD(meucd,name,src)==1)
			usr.s_chakra-=1
			return 1
		return 0
obj/jutsu2/Elevacao_Inversa
	icon_state="ei"
	name="Elevação Invensa";meucd=6
	Click()
		if(usr.s_chakra<1)return 0
		if(usr.CD(meucd,name,src)==1)
			usr.s_chakra-=1
			return 1
		return 0
obj/jutsu2/Rai_Gyak
	icon_state="rai_d"
	name="Raiton Gyakuage";meucd=6
	Click()
		if(usr.s_chakra<1)return 0
		if(usr.CD(meucd,name,src)==1)
			usr.s_chakra-=1
			return 1
		return 0
obj/jutsu2/rasen_shuriken
	icon_state="rasen"
	name="Rasen Shuriken";meucd=7
	Click()
		if(usr.s_chakra>120)
			usr.s_chakra-=120
			if(usr.CD(meucd,name,src)==1)
				return 1
		return 0
obj/jutsu2/Funeral
	icon_state="A82"
	name="Funeral do Deserto";meucd=40
	Click()
		if(usr.s_chakra>160)
			usr.s_chakra-=160
			if(usr.CD(meucd,name,src)==1)
				return 1
		return 0
obj/jutsu2/Sab_Tai2
	icon_state="30"
	name="Sabaku Taisou";meucd=6
	Click()
		if(usr.s_chakra<100)
			return 0
		if(usr.CD(meucd,name,src)==1)
			usr.s_chakra-=100
			return 1
		return 0
obj/jutsu2/Chi_Kou2
	icon_state="29"
	name="Chidori Kouken";meucd=6
	Click()
		if(usr.s_chakra<120)
			return 0
		if(usr.CD(meucd,name,src)==1)
			usr.s_chakra-=100
			return 1
		return 0
obj/jutsu2/Chi_Sen2
	icon_state="23"
	name="Chidori Senbon";meucd=25
	Click()
		if(usr.s_chakra>100)
			usr.s_chakra-=100
			if(usr.CD(meucd,name,src)==1)
				return 1
		return 0
obj/jutsu2/Kat_Gou2
	icon_state="22"
	name="Katon Goukakyuu";meucd=18
	Click()
		if(usr.s_chakra>70)
			usr.s_chakra-=70
			if(usr.CD(meucd,name,src)==1)
				return 1
		return 0
obj/jutsu2/Hakke_K2
	icon_state="hk"
	name="Hakke Kuushou";meucd=23
	Click()
		if(usr.s_chakra>40)
			usr.s_chakra-=40
			if(usr.CD(meucd,name,src)==1)
				return 1
		return 0
		..()
obj/jutsu2/Bak_Hek2
	icon_state="30"
	name="Bakuryu Heki";meucd=30
	Click()
		if(usr.s_chakra>105)
			usr.s_chakra-=105
			if(usr.CD(meucd,name,src)==1)
				return 1
		return 0
obj/jutsu2/Kat_Hou2
	icon_state="24"
	name="Katon Housenka";meucd=18
	Click()
		if(usr.s_chakra>70)
			usr.s_chakra-=70
			if(usr.CD(meucd,name,src)==1)
				return 1
		return 0
obj/jutsu2/Rai_Kir2
	icon_state="28"
	name="Raiton Kirin";meucd=35
	Click()
		if(usr.s_chakra>150)
			usr.s_chakra-=150
			if(usr.CD(meucd,name,src)==1)
				return 1
		return 0
obj/jutsu2/Chi_Nag2
	icon_state="25"
	name="Chidori Nagashi";meucd=18
	Click()
		if(usr.s_chakra>150)
			usr.s_chakra-=150
			if(usr.CD(meucd,name,src)==1)
				return 1
		return 0

obj/jutsu2/Atc_Amb_Lad2
	icon_state="17"
	name="Atacando em Ambos os Lados";meucd=15
	Click()
		if(usr.s_chakra>1)
			usr.s_chakra-=1
			if(usr.CD(meucd,name,src)==1)
				return 1
		return 0

obj/jutsu2/Som_Fol_Dan2
	icon_state="16"
	name="Sombra da Folha Dançante";meucd=15
	Click()
		if(usr.s_chakra>1)
			usr.s_chakra-=1
			if(usr.CD(meucd,name,src)==1)
				return 1
		return 0

obj/jutsu2/Tat_Atq_Sur2
	icon_state="15"
	name="Tática de Ataque Surpresa";meucd=15
	Click()
		if(usr.s_chakra>1)
			usr.s_chakra-=1
			if(usr.CD(meucd,name,src)==1)
				return 1
		return 0

obj/jutsu2/Pun_Ada2
	icon_state="14"
	name="Punho Adamantino";meucd=25
	Click()
		if(usr.s_chakra>1)
			usr.s_chakra-=1
			if(usr.CD(meucd,name,src)==1)
				return 1
		return 0

obj/jutsu2/Ent_Din2
	icon_state="13"
	name="Entrada Dinâmica";meucd=25
	Click()
		if(usr.s_chakra>1)
			usr.s_chakra-=1
			if(usr.CD(meucd,name,src)==1)
				return 1
		return 0

obj/jutsu2/Sennem_Goroshi2
	icon_state="7"
	name="Sennem Goroshi";meucd=460
	Click()
		if(usr.s_chakra>1)
			usr.s_chakra-=1
			if(usr.CD(meucd,name,src)==1)
				return 1
		return 0

obj/jutsu2/Rasengan2
	icon_state="4"
	name="Rasengan";meucd=110
	Click()
		if(usr.RasenganD>0)return 0
		if(usr.s_chakra>1)
			if(usr.CD(meucd,name,src)==1)
				return 1
		return 0

obj/jutsu2/Armadura_de_areia2
	icon_state="A84"
	name="Armadura de areia";meucd=500
	Click()
		if(usr.s_chakra>100)
			usr.s_chakra-=100
			if(usr.CD(meucd,name,src)==1)
				return 1
		return 0

obj/jutsu2/Escudo_de_areia2
	icon_state="A83"
	name="Escudo de areia";meucd=500
	Click()
		if(usr.s_chakra>100)
			usr.s_chakra-=100
			if(usr.CD(meucd,name,src)==1)
				return 1
		return 0

obj/jutsu2/Oodama_Rasengan2
	icon_state="19"
	name="Oodama Rasengan";meucd=110
	Click()
		if(usr.RasenganD>0)return 0
		if(usr.s_chakra>1)
			if(usr.CD(meucd,name,src)==1)
				return 1
		return 0

obj/jutsu2/Juuken_Ryuu2
	icon_state="JR"
	name="Juuken Ryuu";meucd=38
	Click()
		if(usr.s_chakra>25)
			usr.s_chakra-=25
			if(usr.CD(meucd,name,src)==1)
				return 1
		return 0

obj/jutsu2/Flux2
	icon_state="A86"
	name="Fluxo da Cachoeira de Areia Movediça";meucd=4
	Click()
		if(usr.s_chakra>75)
			usr.s_chakra-=75
			if(usr.CD(meucd,name,src)==1)
				return 1
		return 0

obj/jutsu2/Lan2
	icon_state="A85"
	name="Lança de Areia de Ferro";meucd=4
	Click()
		if(usr.s_chakra>60)
			usr.s_chakra-=60
			if(usr.CD(meucd,name,src)==1)
				return 1
		return 0

obj/jutsu2/Oito_Trigramas_Sessenta_e_Quatro_Palmas
	icon_state="128"
	name="Oito Trigramas Sessenta e Quatro Palmas";meucd=36
	Click()
		if(usr.s_chakra>40)
			usr.s_chakra-=40
			if(usr.CD(meucd,name,src)==1)
				return 1
		return 0

obj/jutsu2/Oito_Trigramas_Palmas_Giratorias_do_Ceu
	icon_state="kaiten"
	name="Oito Trigramas Palmas Giratórias do Céu";meucd=380
	Click()
		if(usr.s_chakra>40)
			usr.s_chakra-=40
			if(usr.CD(meucd,name,src)==1)
				return 1
		return 0

obj/jutsu2/Chakra_Abundante2
	icon_state="6"
	name="Chakra Abundante";meucd=460
	Click()
		if(usr.s_chakra>0)
			//usr.s_chakra-=1
			if(usr.CD(meucd,name,src)==1)
				return 1
		return 0

obj/jutsu2/Cabecada2
	icon_state="36"
	name="Cabeçada";meucd=4
	Click()
		if(usr.s_chakra>3)
			usr.s_chakra-=3
			if(usr.CD(meucd,name,src)==1)
				return 1
		return 0

obj/jutsu2/Golpe2
	icon_state="20";name="Golpe";meucd=4
	Click()
		if(usr.s_chakra>3)
			usr.s_chakra-=3
			if(usr.CD(meucd,name,src)==1)
				return 1
		return 0

obj/jutsu2/Chute2
	icon_state="21";name="Chute";meucd=4
	Click()
		if(usr.s_chakra>3)
			usr.s_chakra-=3
			if(usr.CD(meucd,name,src)==1)
				return 1
		return 0

obj/Inner
	icon='inner punch.dmi'
	layer=700
	pixel_x=-48
	New()
		spawn(6)del(src)
		..()
obj/Punch
	icon='punch.dmi'
	layer=700
	pixel_x=-87
	New()
		spawn(7)del(src)
		..()
obj/Tentativa
	icon='tentativa.dmi'
	layer=700
	pixel_x=-28

obj/eleva
	icon='Elevacaoi.dmi'
	New()
		spawn
			flick("s",src)
			sleep(5.5)
			flick("s",src)
			sleep(5.5)
			del(src)
		..()
mob/verb/eleva()
	set name="Elevação Inversa"
	var/o=get_step(src,dir)
	var/o2=get_step(o,dir)
	var/o3=get_step(o2,dir)
	var/o4=get_step(o3,dir)
	var/o5=get_step(o4,dir)
	var/list/tds=new
	tds.Add(o,o2,o3,o4,o5)
	for(var/b=1 to 8)
		if(b!=1)sleep(0.5)
		spawn()
			for(var/a=1 to 5)
				new/obj/eleva/(tds[a])
				for(var/mob/A in tds[a])
					var/nerf=0
					if(s_ele1=="Katon")nerf=A.n_katon
					if(s_ele1=="Suiton")nerf=A.n_suiton
					if(s_ele1=="Raiton")nerf=A.n_raiton
					if(s_ele1=="Doton")nerf=A.n_doton
					if(s_ele1=="Fuuton")nerf=A.n_fuuton
					var/boost=0
					if(A.s_ele1=="Katon")boost=n2_katon
					if(A.s_ele1=="Suiton")boost=n2_suiton
					if(A.s_ele1=="Raiton")boost=n2_raiton
					if(A.s_ele1=="Doton")boost=n2_doton
					if(A.s_ele1=="Fuuton")boost=n2_fuuton
					nerf=rr(nerf-=boost)
					var/pow=0
					var/style="<style>body {-dm-text-outline: 2 #ff0000;}</style>"
					var/miss=0
					if(prob(s_acerto/A.s_esquiva*100))pow=(((s_nin*1.08)-(A.s_defesa)))*(1+boost-nerf)
					else miss=1
					if(prob(rr((s_critico/1000)*100)))
						miss=0
						pow=((s_nin)*1.08)*(1+boost-nerf)
						style="<style>body {-dm-text-outline: 2 #ffff00;}</style>"
					if(pow<0)pow=0
					pow=rr(pow)
					if(A.partyy==usr.partyy&&A.partyy!=null)pow=0
					var/obj/dmg/D=new(A.loc)
					D.maptext= style + "<center>[pow]"
					if(miss)D.maptext= style + "<center>Miss"
					D.sshow()
					A.s_vida-=pow
					if(A.s_vida<1)
						A.s_vida=0
						Morte(src,A)
			sleep(0.5)
obj/proj/rai_d
	icon='Raiton Gyakuage.dmi'
	pixel_x=-16
	New()
		spawn
			flick("s",src)
			sleep(10)
			del(src)
		..()
mob/verb/rai_d()
	set name="Raiton Gyakuage"
	var/o=get_step(src,dir)
	var/o2=get_step(o,dir)
	var/o3=get_step(o2,dir)
	var/o4=get_step(o3,dir)
	var/o5=get_step(o4,dir)
	var/obj/proj/rai_d/r=new(o)
	for(var/mob/A in view(1,r))
		var/nerf=0
		if(s_ele1=="Katon")nerf=A.n_katon
		if(s_ele1=="Suiton")nerf=A.n_suiton
		if(s_ele1=="Raiton")nerf=A.n_raiton
		if(s_ele1=="Doton")nerf=A.n_doton
		if(s_ele1=="Fuuton")nerf=A.n_fuuton
		var/boost=0
		if(A.s_ele1=="Katon")boost=n2_katon
		if(A.s_ele1=="Suiton")boost=n2_suiton
		if(A.s_ele1=="Raiton")boost=n2_raiton
		if(A.s_ele1=="Doton")boost=n2_doton
		if(A.s_ele1=="Fuuton")boost=n2_fuuton
		nerf=rr(nerf-=boost)
		var/pow=0
		var/style="<style>body {-dm-text-outline: 2 #ff0000;}</style>"
		var/miss=0
		if(prob(s_acerto/A.s_esquiva*100))pow=(((s_nin*1.08)-(A.s_defesa)))*(1+boost-nerf)
		else miss=1
		if(prob(rr((s_critico/1000)*100)))
			miss=0
			pow=((s_nin)*1.08)*(1+boost-nerf)
			style="<style>body {-dm-text-outline: 2 #ffff00;}</style>"
		if(pow<0)pow=0
		pow=rr(pow)
		if(A.partyy==usr.partyy&&A.partyy!=null)pow=0
		var/obj/dmg/D=new(A.loc)
		D.maptext= style + "<center>[pow]"
		if(miss)D.maptext= style + "<center>Miss"
		D.sshow()
		A.s_vida-=pow
		if(A.s_vida<1)
			A.s_vida=0
			Morte(src,A)
	sleep(2)
	var/obj/proj/rai_d/r2=new(o2)
	for(var/mob/A in view(1,r2))
		if(A==src)continue
		var/pow=0
		var/style="<style>body {-dm-text-outline: 2 #ff0000;}</style>"
		var/miss=0
		if(prob(s_acerto/A.s_esquiva*100))pow=((s_nin)*1.08)-(A.s_defesa)
		else miss=1
		if(prob(rr((s_critico/1000)*100)))
			miss=0
			pow=(s_nin)*1.08
			style="<style>body {-dm-text-outline: 2 #ffff00;}</style>"
		if(pow<0)pow=0
		pow=rr(pow)
		if(A.partyy==usr.partyy&&A.partyy!=null)pow=0
		var/obj/dmg/D=new(A.loc)
		D.maptext= style + "<center>[pow]"
		if(miss)D.maptext= style + "<center>Miss"
		D.sshow()
		A.s_vida-=pow
		if(A.s_vida<1)
			A.s_vida=0
			Morte(src,A)
	sleep(2)
	var/obj/proj/rai_d/r3=new(o3)
	for(var/mob/A in view(1,r3))
		if(A==src)continue
		var/pow=0
		var/style="<style>body {-dm-text-outline: 2 #ff0000;}</style>"
		var/miss=0
		if(prob(s_acerto/A.s_esquiva*100))pow=((s_nin)*1.08)-(A.s_defesa)
		else miss=1
		if(prob(rr((s_critico/1000)*100)))
			miss=0
			pow=(s_nin)*1.08
			style="<style>body {-dm-text-outline: 2 #ffff00;}</style>"
		if(pow<0)pow=0
		pow=rr(pow)
		if(A.partyy==usr.partyy&&A.partyy!=null)pow=0
		var/obj/dmg/D=new(A.loc)
		D.maptext= style + "<center>[pow]"
		if(miss)D.maptext= style + "<center>Miss"
		D.sshow()
		A.s_vida-=pow
		if(A.s_vida<1)
			A.s_vida=0
			Morte(src,A)
	sleep(2)
	var/obj/proj/rai_d/r4=new(o4)
	for(var/mob/A in view(1,r4))
		if(A==src)continue
		var/pow=0
		var/style="<style>body {-dm-text-outline: 2 #ff0000;}</style>"
		var/miss=0
		if(prob(s_acerto/A.s_esquiva*100))pow=((s_nin)*1.08)-(A.s_defesa)
		else miss=1
		if(prob(rr((s_critico/1000)*100)))
			miss=0
			pow=(s_nin)*1.08
			style="<style>body {-dm-text-outline: 2 #ffff00;}</style>"
		if(pow<0)pow=0
		pow=rr(pow)
		if(A.partyy==usr.partyy&&A.partyy!=null)pow=0
		var/obj/dmg/D=new(A.loc)
		D.maptext= style + "<center>[pow]"
		if(miss)D.maptext= style + "<center>Miss"
		D.sshow()
		A.s_vida-=pow
		if(A.s_vida<1)
			A.s_vida=0
			Morte(src,A)
	sleep(2)
	var/obj/proj/rai_d/r5=new(o5)
	for(var/mob/A in view(1,r5))
		if(A==src)continue
		var/pow=0
		var/style="<style>body {-dm-text-outline: 2 #ff0000;}</style>"
		var/miss=0
		if(prob(s_acerto/A.s_esquiva*100))pow=((s_nin)*1.08)-(A.s_defesa)
		else miss=1
		if(prob(rr((s_critico/1000)*100)))
			miss=0
			pow=(s_nin)*1.08
			style="<style>body {-dm-text-outline: 2 #ffff00;}</style>"
		if(pow<0)pow=0
		pow=rr(pow)
		if(A.partyy==usr.partyy&&A.partyy!=null)pow=0
		var/obj/dmg/D=new(A.loc)
		D.maptext= style + "<center>[pow]"
		if(miss)D.maptext= style + "<center>Miss"
		D.sshow()
		A.s_vida-=pow
		if(A.s_vida<1)
			A.s_vida=0
			Morte(src,A)

mob/verb/Okasho_Punch()
	set name="Okasho Punch"
	var/obj/Inner/U=new(loc);U.dir=dir
	flick("inner",U)
	var/obj/Punch/I=new(loc);I.dir=dir
	flick("punch",I)
	flick("punch",usr)
	for(var/count in 1 to 6)
		for(var/mob/A in view(4,U))
			if(A==usr)continue
			var/pow=0
			var/style="<style>body {-dm-text-outline: 2 #ff0000;}</style>"
			var/miss=0
			if(prob(s_acerto/A.s_esquiva*100))pow=(s_dano)-(A.s_defesa)
			else miss=1
			var/cr=rand(1,8000)
			if(cr<s_critico)
				miss=0
				pow=(s_dano)
				style="<style>body {-dm-text-outline: 2 #ffff00;}</style>"
			if(pow<0)pow=0
			pow=rr(pow)
			if(A.partyy==usr.partyy&&A.partyy!=null)pow=0
			var/obj/dmg/D=new(A.loc)
			D.maptext= style + "<center>[pow]"
			if(miss)D.maptext= style + "<center>Miss"
			D.sshow()
			A.s_vida-=pow
			if(A.s_vida<1)
				A.s_vida=0
				Morte(src,A)
		sleep(1)
	del(U)
	var/obj/body/b=new(usr);b.icon='Tentativa.dmi';b.name="Tentativa";b.layer=80
	b.pixel_x=-29;b.pixel_y=29;usr.vis_contents.Add(b)
	flick("tentativa",b)
	sleep(7)
	for(var/obj/o in usr.vis_contents)
		if(o.name=="Tentativa")usr.vis_contents.Remove(o)

mob/var/tmp/Chakra_Abundante_On=0
mob/verb/Chakra_Abundante()
	Chakra_Abundante_On=1
	sleep(459.6)
	Chakra_Abundante_On=0

mob/verb/Kuchiyose()
	for(var/count in 1 to 12)
		new/obj/boom(loc)
		sleep(1.4)
	var/mob/Clones/Katsuyu/K=new(M=usr)
	K.loc=loc
	K.owner=src
	sleep(1)

obj/Taisou
	icon='Taisou.dmi'
	pixel_x=-192
	pixel_y=-192
	New()
		spawn(20.2)del(src)
		..()

mob/var/tmp/taisou_stop=0
mob/verb/Sab_Tai()
	set name="Sabaku Taisou"
	var/obj/Taisou/U=new()
	U.loc=loc
	usr.taisou_stop=1
	for(var/count in 1 to 16)
		for(var/mob/A in view(4,usr))
			if(A==usr)continue
			var/pow=0
			var/style="<style>body {-dm-text-outline: 2 #ff0000;}</style>"
			var/miss=0
			if(prob(s_acerto/A.s_esquiva*100))pow=(s_dano)-(A.s_defesa)
			else miss=1
			var/cr=rand(1,8000)
			if(cr<s_critico)
				miss=0
				pow=(s_dano)
				style="<style>body {-dm-text-outline: 2 #ffff00;}</style>"
			if(pow<0)pow=0
			pow=rr(pow)
			if(A.partyy==usr.partyy&&A.partyy!=null)pow=0
			var/obj/dmg/D=new(A.loc)
			D.maptext= style + "<center>[pow]"
			if(miss)D.maptext= style + "<center>Miss"
			D.sshow()
			A.s_vida-=pow
			if(A.s_vida<1)
				A.s_vida=0
				Morte(src,A)
		sleep(1)
	usr.taisou_stop=0
	del(U)

obj/boom
	icon='Boom.dmi'
	New()
		spawn()flick("s",src)
		spawn(8)del(src)
		..()

mob/verb/Clo_Som()
	var/list/L=list(NORTH,WEST,SOUTH,EAST,NORTH,WEST,SOUTH,EAST,NORTH,WEST,SOUTH,EAST,NORTH,WEST,SOUTH,EAST)
	for(var/count in 1 to 12)
		new/obj/boom(get_step(src,L[count]))
		sleep(0.8)
	for(var/count in 1 to 8)
		var/mob/Clones/Sombras/K=new()
		K.loc=loc
		K.icon=icon
		K.overlays=overlays
		K.vis_contents=vis_contents
		K.overlays-='KT.dmi'
		K.owner=src
		sleep(1)

mob/verb/Clo_Nor()
	var/list/L=list(NORTH,WEST,SOUTH,EAST,NORTH,WEST,SOUTH,EAST,NORTH,WEST,SOUTH,EAST,NORTH,WEST,SOUTH,EAST)
	for(var/count in 1 to 12)
		new/obj/boom(get_step(src,L[count]))
		sleep(0.8)
	for(var/count in 1 to 3)
		var/mob/Clones/Normais/K=new()
		K.loc=loc
		K.icon=icon
		K.overlays=overlays
		K.vis_contents=vis_contents
		K.overlays-='KT.dmi'
		K.owner=src
		sleep(0.6)

obj/Lamin_owner
	density=0
	objdmg=3
	Hakke_apaga=1
	pixel_x=-16
	layer=58
	icon='Katsuyu2.dmi'
	New()
		spawn(80)del(src)
		..()
obj/Lamin
	density=1
	objdmg=3
	Hakke_apaga=1
	icon='Lamin.dmi'
	New()
		spawn(80)del(src)
		..()

	Bump(mob/A)
		if(!owner)del(src)
		if(isobj(A))del(src)
		if(ismob(A))
			var/pow=0
			var/style="<style>body {-dm-text-outline: 2 #0000ff;}</style>"
			var/miss=0
			if(prob(owner.s_acerto/A.s_esquiva*100))pow=((owner.s_tai+owner.talento)*1.09)-(A.s_defesa)
			else miss=1
			var/kkkk=rand(1,1000)
			if(kkkk<owner.s_critico)
				miss=0
				pow=(owner.s_tai+owner.talento)*1.09
				style="<style>body {-dm-text-outline: 2 #ff0000;}</style>"
			if(pow<0)pow=0
			pow=rr(pow)
			if(A.partyy==usr.partyy&&A.partyy!=null)pow=0
			var/obj/dmg/D=new(A.loc)
			D.maptext= style + "<center>[pow]"
			if(miss)D.maptext= style + "<center>Miss"
			D.sshow()
			A.s_vida-=pow
			if(A.s_vida<1)
				A.s_vida=0
				Morte(owner,A)
		del(src)
obj/proj/gaara_espinho
	icon='espinhos areia.dmi'
	New()
		spawn(50.20)del(src)
		..()
obj/proj/gaara_chuva
	icon='chuva de areia.dmi'
	pixel_x=-203
	New(mob/M)
		M.vis_contents.Add(src)
		spawn(50.20)
			M.vis_contents.Remove(src)
			del(src)
		..()
mob/verb/Gaara_no_jutsu()
	var/obj/proj/gaara_chuva/g=new(M=usr)
	spawn()
		for(var/c=1 to 200)
			for(var/turf/t in view(2,usr))
				if(!locate(/obj/proj/gaara_espinho/) in t)
					var/obj/proj/gaara_espinho/r=new()
					r.loc=t
			sleep(0.20)
	for(var/a=1 to 50)
		for(var/mob/A in view(2,src))
			if(A==usr)continue
			var/pow=0
			var/style="<style>body {-dm-text-outline: 2 #ff0000;}</style>"
			var/miss=0
			if(prob(s_acerto/A.s_esquiva*100))pow=(s_dano)-(A.s_defesa)
			else miss=1
			if(prob(rr((s_critico/1000)*100)))
				miss=0
				pow=(s_dano)
				style="<style>body {-dm-text-outline: 2 #ffff00;}</style>"
			if(pow<0)pow=0
			pow=rr(pow)
			if(A.partyy==usr.partyy&&A.partyy!=null)pow=0
			var/obj/dmg/D=new(A.loc)
			D.maptext= style + "<center>[pow]"
			if(miss)D.maptext= style + "<center>Miss"
			D.sshow()
			A.s_vida-=pow
			if(A.s_vida<1)
				A.s_vida=0
				Morte(src,A)
		sleep(1)
	vis_contents.Remove(g)

mob/verb/Laminas_s()
	var/obj/Lamin_owner/K=new(loc)
	var/obj/Lamin/L=new(get_step(K,dir))
	L.owner=src
	L.objdmg=(s_tai)*0.92
	walk(L,dir)
	usr.buff014=usr.s_defesamax*2
	usr.s_defesa+=usr.buff014
	sleep(4)
	usr.s_defesa-=usr.buff014
	usr.buff014=0
	del(K)

obj/rasen_shuriken_obj
	pixel_x=-32
	pixel_y=-32
	objdmg=3
	Hakke_apaga=0
	icon='rasen shuriken.dmi'
	New()
		spawn(80)del(src)
		spawn
			while(1)
				for(var/mob/A in view(1,src))
					if(A==owner)continue
					var/pow=0
					var/style="<style>body {-dm-text-outline: 2 #0000ff;}</style>"
					var/miss=0
					if(prob(owner.s_acerto/A.s_esquiva*100))pow=((owner.s_nin+owner.talento)*0.6)-(A.s_defesa)
					else miss=1
					var/kkkk=rand(1,1000)
					if(kkkk<owner.s_critico)
						miss=0
						pow=(owner.s_nin+owner.talento)*0.6
						style="<style>body {-dm-text-outline: 2 #ff0000;}</style>"
					if(pow<0)pow=0
					pow=rr(pow)
					if(A.partyy==usr.partyy&&A.partyy!=null)pow=0
					var/obj/dmg/D=new(A.loc)
					D.maptext= style + "<center>[pow]"
					if(miss)D.maptext= style + "<center>Miss"
					D.sshow()
					A.s_vida-=pow
					if(A.s_vida<1)
						A.s_vida=0
						Morte(owner,A)
					if(prob(5))del(src)
				sleep(0.6)
		..()
mob/verb/rasen_shuriken()
	var/obj/rasen_shuriken_obj/F1=new
	F1.loc=get_step(src,dir)
	F1.objdmg=s_nin
	F1.owner=src
	walk(F1,dir)

obj/d_Shunshin
	icon='d_Shunshin.dmi'
	New()
		spawn
			flick("s",src)
			sleep(3)
			del(src)
		..()
mob/var/tmp/d_Shunshin=0
mob/verb/d_Shunshin()
	d_Shunshin=1
	for(var/g=1 to 5)
		step(src,dir)
		new/obj/d_Shunshin/(loc)
	d_Shunshin=0

obj/proj/firehou
	density=1
	objdmg=3
	Hakke_apaga=1
	icon='katon.dmi'
	icon_state="10"
	New()
		spawn(80)del(src)
		..()

	Bump(mob/A)
		if(!owner)del(src)
		if(isobj(A))del(src)
		if(ismob(A))
			var/pow=0
			var/style="<style>body {-dm-text-outline: 2 #ff0000;}</style>"
			var/miss=0
			if(prob(owner.s_acerto/A.s_esquiva*100))pow=objdmg-(A.s_defesa)
			else miss=1
			if(prob(rr((owner.s_critico/8000)*100)))
				miss=0
				pow=objdmg
				style="<style>body {-dm-text-outline: 2 #ffff00;}</style>"
			if(A.s_expmax==1)pow=0
			if(pow<0)pow=0
			pow=rr(pow)
			if(A.partyy==owner.partyy&&A.partyy!=null)pow=0
			var/obj/dmg/D=new(A.loc)
			D.maptext= style + "<center>[pow]"
			if(miss)D.maptext= style + "<center>Miss"
			D.sshow()
			A.s_vida-=pow
			if(A.s_vida<1)
				A.s_vida=0
				Morte(owner,A)
		del(src)

mob/verb/Kat_Hou()
	for(var/count in 1 to 4)
		var/obj/proj/firehou/F1=new
		var/obj/proj/firehou/F2=new
		var/obj/proj/firehou/F3=new
		F1.loc=get_step(src,dir)
		switch(dir)
			if(NORTH,SOUTH)
				F2.loc=get_step(src,EAST)
				F3.loc=get_step(src,WEST)
			else
				F2.loc=get_step(src,NORTH)
				F3.loc=get_step(src,SOUTH)
		F1.dir=dir;F2.dir=dir;F3.dir=dir
		var/h=(s_dano+s_nin+s_kat)*0.95
		F1.objdmg=h;F2.objdmg=h;F3.objdmg=h
		F1.owner=src;F2.owner=src;F3.owner=src
		walk(F1,dir);walk(F2,dir);walk(F3,dir)
		sleep(1.4)

obj/proj/objBakHek
	density=1
	objdmg=3
	icon='Bakuryu Heki.dmi'
	New()
		spawn(80)del(src)
		..()

	Bump(mob/A)
		if(!owner)del(src)
		if(isobj(A))del(src)
		if(ismob(A))
			var/pow=0
			var/style="<style>body {-dm-text-outline: 2 #ff0000;}</style>"
			var/miss=0
			if(prob(owner.s_acerto/A.s_esquiva*100))pow=objdmg-(A.s_defesa)
			else miss=1
			if(prob(rr((owner.s_critico/8000)*100)))
				miss=0
				pow=objdmg
				style="<style>body {-dm-text-outline: 2 #ffff00;}</style>"
			if(A.s_expmax==1)pow=0
			if(pow<0)pow=0
			pow=rr(pow)
			if(A.partyy==owner.partyy&&A.partyy!=null)pow=0
			var/obj/dmg/D=new(A.loc)
			D.maptext= style + "<center>[pow]"
			if(miss)D.maptext= style + "<center>Miss"
			D.sshow()
			A.s_vida-=pow
			if(A.s_vida<1)
				A.s_vida=0
				Morte(owner,A)
		del(src)

mob/verb/Bak_Hek()
	set name="Bakuryu Heki"
	for(var/count in 1 to 2)
		var/obj/proj/objBakHek/F1=new
		var/obj/proj/objBakHek/F2=new
		var/obj/proj/objBakHek/F3=new
		F1.loc=get_step(src,dir)
		switch(dir)
			if(NORTH,SOUTH)
				F2.loc=get_step(src,EAST)
				F3.loc=get_step(src,WEST)
			else
				F2.loc=get_step(src,NORTH)
				F3.loc=get_step(src,SOUTH)
		F2.loc=get_step(F2,dir)
		F3.loc=get_step(F3,dir)
		F1.dir=dir;F2.dir=dir;F3.dir=dir
		var/h=(s_dano)*1.25
		F1.objdmg=h;F2.objdmg=h;F3.objdmg=h
		F1.owner=src;F2.owner=src;F3.owner=src
		walk(F1,dir);walk(F2,dir);walk(F3,dir)
		sleep(1.6)

mob/verb/Atc_Amb_Lad()
	for(var/count in 1 to 3)
		for(var/mob/A in get_step(src,dir))
			var/pow=0
			var/style="<style>body {-dm-text-outline: 2 #ff0000;}</style>"
			var/miss=0
			if(prob(s_acerto/A.s_esquiva*100))pow=(s_dano)*2-(A.s_defesa)
			else miss=1
			if(prob(rr((s_critico/1000)*100)))
				miss=0
				pow=(s_dano)*2
				style="<style>body {-dm-text-outline: 2 #ffff00;}</style>"
			if(pow<0)pow=0
			pow=rr(pow)
			if(A.partyy==usr.partyy&&A.partyy!=null)pow=0
			var/obj/dmg/D=new(A.loc)
			D.maptext= style + "<center>[pow]"
			if(miss)D.maptext= style + "<center>Miss"
			D.sshow()
			A.s_vida-=pow
			if(A.s_vida<1)
				A.s_vida=0
				Morte(src,A)
		sleep(0.8)

mob/verb/Som_Fol_Dan()
	for(var/mob/A in get_step(src,dir))
		var/pow=0
		var/style="<style>body {-dm-text-outline: 2 #ff0000;}</style>"
		var/miss=0
		if(prob(s_acerto/A.s_esquiva*100))pow=rr((s_dano*1.3)-(A.s_defesa))
		else miss=1
		if(prob(rr((s_critico/1000)*100)))
			miss=0
			pow=rr((s_dano*1.3))
			style="<style>body {-dm-text-outline: 2 #ffff00;}</style>"
		if(pow<0)pow=0
		pow=rr(pow)
		if(A.partyy==usr.partyy&&A.partyy!=null)pow=0
		var/obj/dmg/D=new(A.loc)
		D.maptext= style + "<center>[pow]"
		if(miss)D.maptext= style + "<center>Miss"
		D.sshow()
		A.s_vida-=pow
		if(A.s_vida<1)
			A.s_vida=0
			Morte(src,A)

mob/var/tmp/Regenerar=0
mob/verb/Regenerar()
	Regenerar=1
	for(var/count in 1 to 20)
		if(s_chakra==s_chakramax&&s_vida==s_vidamax)break
		usr.s_chakra+=usr.s_chakramax2*0.05
		if(usr.s_chakra>usr.s_chakramax)
			usr.s_chakra=usr.s_chakramax
		usr.s_vida+=usr.s_vidamax2*0.05
		if(usr.s_vida>usr.s_vidamax)
			usr.s_vida=usr.s_vidamax
		sleep(5)
	Regenerar=0

mob/verb/Tat_Atq_Sur()
	for(var/mob/A in get_step(src,dir))
		var/pow=0
		var/style="<style>body {-dm-text-outline: 2 #ff0000;}</style>"
		var/miss=0
		if(prob(s_acerto/A.s_esquiva*100))pow=rr(((s_dano)/2)-(A.s_defesa))
		else miss=1
		if(prob(rr((s_critico/1000)*100)))
			miss=0
			pow=rr((s_dano)/2)
			style="<style>body {-dm-text-outline: 2 #ffff00;}</style>"
		if(pow<0)pow=0
		pow=rr(pow)
		if(A.partyy==usr.partyy&&A.partyy!=null)pow=0
		var/obj/dmg/D=new(A.loc)
		D.maptext= style + "<center>[pow]"
		if(miss)D.maptext= style + "<center>Miss"
		D.sshow()
		A.s_vida-=pow
		if(A.s_vida<1)
			A.s_vida=0
			Morte(src,A)

mob/verb/Pun_Ada()
	for(var/mob/A in get_step(src,dir))
		var/pow=0
		var/style="<style>body {-dm-text-outline: 2 #ff0000;}</style>"
		var/miss=0
		if(prob(s_acerto/A.s_esquiva*100))pow=rr(((s_dano+s_chakramax)/2)-(A.s_defesa))
		else miss=1
		if(prob(rr((s_critico/1000)*100)))
			miss=0
			pow=rr((s_dano+s_chakramax)/2)
			style="<style>body {-dm-text-outline: 2 #ffff00;}</style>"
		if(pow<0)pow=0
		pow=rr(pow)
		if(A.partyy==usr.partyy&&A.partyy!=null)pow=0
		var/obj/dmg/D=new(A.loc)
		D.maptext= style + "<center>[pow]"
		if(miss)D.maptext= style + "<center>Miss"
		D.sshow()
		A.s_vida-=pow
		if(A.s_vida<1)
			A.s_vida=0
			Morte(src,A)

mob/verb/Ent_Din()
	for(var/count in 1 to 3)
		for(var/mob/A in get_step(src,dir))
			var/pow=0
			var/style="<style>body {-dm-text-outline: 2 #ff0000;}</style>"
			var/miss=0
			if(prob(s_acerto/A.s_esquiva*100))pow=rr((s_dano*2)-(A.s_defesa))
			else miss=1
			if(prob(rr((s_critico/1000)*100)))
				miss=0
				pow=rr((s_dano*2))
				style="<style>body {-dm-text-outline: 2 #ffff00;}</style>"
			if(pow<0)pow=0
			pow=rr(pow)
			if(A.partyy==usr.partyy&&A.partyy!=null)pow=0
			var/obj/dmg/D=new(A.loc)
			D.maptext= style + "<center>[pow]"
			if(miss)D.maptext= style + "<center>Miss"
			D.sshow()
			A.s_vida-=pow
			if(A.s_vida<1)
				A.s_vida=0
				Morte(src,A)
		sleep(0.8)

mob/verb/Juuken_Ryuu()
	for(var/mob/A in get_step(src,dir))
		var/pow=0
		var/style="<style>body {-dm-text-outline: 2 #0000ff;}</style>"
		var/miss=0
		if(prob(s_acerto/A.s_esquiva*100))pow=((s_tai+talento)*1.07)-(A.s_defesa*0.5)
		else miss=1
		var/kkkk=rand(1,1000)
		if(kkkk<s_critico)
			miss=0
			pow=(s_tai+talento)*1.07
			style="<style>body {-dm-text-outline: 2 #ff0000;}</style>"
		if(pow<0)pow=0
		pow=rr(pow)
		if(A.partyy==usr.partyy&&A.partyy!=null)pow=0
		var/obj/dmg/D=new(A.loc)
		D.maptext= style + "<center>[pow]"
		if(miss)D.maptext= style + "<center>Miss"
		D.sshow()
		A.s_vida-=pow
		A.s_chakra-=rr(A.s_chakramax*0.015)
		if(A.s_chakra<0)A.s_chakra=0
		if(A.s_vida<1)
			A.s_vida=0
			Morte(src,A)

mob/var/tmp/Palmas_stop=0
mob/var/tmp/Palmas_stop_boss=0
obj/Circulo
	icon='Circulo.dmi'
	pixel_x=-197
	pixel_y=-193
	layer=TURF_LAYER+1
	New(){spawn(24)del(src);..()}

mob/verb/Oito_Trigramas_Sessenta_e_Quatro_Palmas()
	var/list/lista=list()
	for(var/mob/C in oview(3,src))lista+=C
	if(lista.len>0)
		var/mob/A=pick(lista)
		var/obj/Circulo/F=new()
		F.loc=A.loc;F.name=A.key

		for(var/count in 1 to 4)
			if(!A)goto e
			if(get_dist(A,src)>3)goto e
			var/pow=0
			var/style="<style>body {-dm-text-outline: 2 #0000ff;}</style>"
			var/miss=0
			if(prob(s_acerto/A.s_esquiva*100))pow=((s_tai+talento)*1.04)-(A.s_defesa)
			else miss=1
			var/kkkk=rand(1,1000)
			if(kkkk<s_critico)
				miss=0
				pow=(s_tai+talento)*1.04
				style="<style>body {-dm-text-outline: 2 #ff0000;}</style>"
			if(pow<0)pow=0
			pow=rr(pow)
			var/obj/dmg/D=new(A.loc)
			D.maptext= style + "<center>[pow]"
			if(miss)D.maptext= style + "<center>Miss"
			D.sshow()
			A.s_vida-=pow
			if(A.s_vida<1)
				A.s_vida=0
				Morte(src,A)
			sleep(2.4)
		e
		del(F)

mob/verb/Armadura_de_areia()
	usr.buff002=usr.s_defesamax*7
	usr.s_defesa+=usr.buff002
	sleep(500)
	usr.s_defesa-=usr.buff002
	usr.buff002=0

mob/var/buff003=0
mob/verb/Escudo_de_areia()
	for(var/count=1 in 1 to 50)
		usr.buff003=usr.s_defesamax*2
		usr.s_defesa+=usr.buff003
		sleep(5)
		usr.s_defesa-=usr.buff003
		usr.buff003=0
		sleep(5)

mob/var/buff004=0
mob/var/buff005=0
mob/var/buff006=0
mob/var/buff007=0
mob/var/buff008=0
mob/var/buff009=0
mob/var/buff010=0
mob/var/buff011=0
mob/var/buff012=0
mob/var/buff013=0
mob/verb/Byakugan()
	var/obj/o=new();o.layer=70;o.name="Byakugan";o.icon='byakugan.dmi'
	flick("s",o);usr.vis_contents.Add(o);o.pixel_x=-44
	spawn(10)vis_contents.Remove(o)
	usr.buff004=usr.s_vidamax2*0.2
	usr.s_vidamax+=usr.buff004
	usr.buff005=usr.s_chakramax2*0.2
	usr.s_chakramax+=usr.buff005
	usr.buff007=usr.s_dano*0.2
	usr.s_dano+=usr.buff007
	usr.buff008=usr.s_defesa*0.2
	usr.s_defesa+=usr.buff008
	usr.buff009=usr.s_esquiva*0.2
	usr.s_esquiva+=usr.buff009
	usr.buff010=usr.s_acerto*0.2
	usr.s_acerto+=usr.buff010
	usr.buff011=usr.s_regenerar*0.2
	usr.s_regenerar+=usr.buff011
	usr.buff012=usr.s_critico*0.2
	usr.s_critico+=usr.buff011
	sleep(300)
	usr.s_vidamax-=usr.buff004
	usr.s_chakramax-=usr.buff005
	usr.s_dano-=usr.buff007
	usr.s_defesa-=usr.buff008
	usr.s_esquiva-=usr.buff009
	usr.s_acerto-=usr.buff010
	usr.s_regenerar-=usr.buff011
	usr.s_critico-=usr.buff012
	usr.buff004=0
	usr.buff005=0
	usr.buff006=0
	usr.buff007=0
	usr.buff008=0
	usr.buff009=0
	usr.buff010=0
	usr.buff011=0
	usr.buff012=0
	if(s_vida>s_vidamax)s_vida=s_vidamax
	if(s_chakra>s_chakramax)s_chakra=s_chakramax

mob/var/tmp/kaiten_stop=0
obj/Kaiten
	icon='kaiten.dmi'
	pixel_x=-24
	pixel_y=-4
	layer=60
mob/verb/Oito_Trigramas_Palmas_Giratorias_do_Ceu()
	var/obj/Kaiten/o=new()
	spawn while(o)
		flick("s",o)
		sleep(6)
	spawn
	for(var/a=1 to 20)
		for(var/mob/A in oview(1,src))
			if(A.z==2)continue
			var/pow=0
			var/style="<style>body {-dm-text-outline: 2 #0000ff;}</style>"
			var/miss=0
			if(prob(s_acerto/A.s_esquiva*100))pow=((s_tai+talento)*1.01)-(A.s_defesa)
			else miss=1
			var/kkkk=rand(1,1000)
			if(kkkk<s_critico)
				miss=0
				pow=(s_tai+talento)*1.01
				style="<style>body {-dm-text-outline: 2 #ff0000;}</style>"
			if(pow<0)pow=0
			pow=rr(pow)
			if(A.partyy==usr.partyy&&A.partyy!=null)pow=0
			var/obj/dmg/D=new(A.loc)
			D.maptext= style + "<center>[pow]"
			if(miss)D.maptext= style + "<center>Miss"
			D.sshow()
			A.s_vida-=pow
			if(A.s_vida<1)
				A.s_vida=0
				Morte(src,A)
		sleep(2.2)
	usr.vis_contents.Add(o)
	usr.buff001=usr.s_defesamax*7
	usr.s_defesa+=usr.buff001
	usr.kaiten_stop=1
	sleep(44)
	usr.kaiten_stop=0
	usr.s_defesa-=usr.buff001
	usr.buff001=0
	vis_contents.Remove(o)
	char_display.vis_contents.Remove(o)

obj/proj/obj_chi_sen
	density=1
	objdmg=3
	icon='Chidori Senbon.dmi'
	New(){spawn(80)del(src);..()}

	Bump(M)
		if(!owner)del(src)
		if(isobj(M))return
		if(ismob(M))
			hits_chi_sen(objdmg,owner,M)
		del(src)

proc/hits_chi_sen(var/objdmg,var/mob/owner,var/mob/A)
	spawn()
	for(var/count in 1 to 6)
		if(owner&&A)
			var/pow=0
			var/style="<style>body {-dm-text-outline: 2 #ff0000;}</style>"
			var/miss=0
			if(prob(owner.s_acerto/A.s_esquiva*100))pow=objdmg-(A.s_defesa)
			else miss=1
			if(prob(rr((owner.s_critico/8000)*100)))
				miss=0
				pow=objdmg
				style="<style>body {-dm-text-outline: 2 #ffff00;}</style>"
			if(A.s_expmax==1)pow=0
			if(pow<0)pow=0
			pow=rr(pow)
			if(A.partyy==owner.partyy&&A.partyy!=null)pow=0
			var/obj/dmg/D=new(A.loc)
			D.maptext= style + "<center>[pow]"
			if(miss)D.maptext= style + "<center>Miss"
			D.sshow()
			A.s_vida-=pow
			if(A.s_vida<1)
				A.s_vida=0
				Morte(owner,A)
		sleep(1.4)

mob/verb/Chi_Sen()
	set name="Chidori Senbon"
	var/obj/proj/obj_chi_sen/s=new(loc)
	s.objdmg=s_dano+s_kat+s_nin*1.15
	s.owner=src
	walk(s,dir)

obj/proj/fire
	icon='katon.dmi'
	icon_state="10"
	New()
		spawn(9.8)del(src)
		..()

mob/verb/Kat_Gou()
	var/list/tur=new/list
	var/turf/t=get_step(usr,dir)
	tur+=t
	var/obj/proj/fire/g=new(t);g.dir=dir
	t=get_step(t,dir)
	t=get_step(t,dir)
	for(var/turf/k in view(1,t))
		tur+=k
		var/obj/proj/fire/fr=new(k)
		fr.icon_state="5"
		if(fr.x==t.x+1&&fr.y==t.y+1)fr.icon_state="7"
		if(fr.x==t.x&&fr.y==t.y+1)fr.icon_state="4"
		if(fr.x==t.x-1&&fr.y==t.y+1)fr.icon_state="1"
		if(fr.x==t.x-1&&fr.y==t.y-1)fr.icon_state="3"
		if(fr.x==t.x&&fr.y==t.y-1)fr.icon_state="6"
		if(fr.x==t.x+1&&fr.y==t.y-1)fr.icon_state="9"
		if(fr.x==t.x+1&&fr.y==t.y)fr.icon_state="8"
		if(fr.x==t.x+1&&fr.y==t.y)fr.icon_state="2"
	if(stop<9.8)stop=9.8
	cd=1;spawn(9.8)cd=0

	for(var/count in 1 to 100)
		if(!g)return
		for(var/turf/T in tur)
			for(var/mob/A in T)
				var/pow=0
				var/style="<style>body {-dm-text-outline: 2 #ff0000;}</style>"
				var/miss=0
				if(prob(s_acerto/A.s_esquiva*100))pow=(s_dano+s_nin+s_kat)*0.81-(A.s_defesa)
				else miss=1
				if(prob(rr((s_critico/1000)*100)))
					miss=0
					pow=(s_dano+s_nin+s_kat)*0.81
					style="<style>body {-dm-text-outline: 2 #ffff00;}</style>"
				if(pow<0)pow=0
				pow=rr(pow)
				if(A.partyy==usr.partyy&&A.partyy!=null)pow=0
				var/obj/dmg/D=new(A.loc)
				D.maptext= style + "<center>[pow]"
				if(miss)D.maptext= style + "<center>Miss"
				D.sshow()
				A.s_vida-=pow
				if(A.s_vida<1)
					A.s_vida=0
					Morte(src,A)
		sleep(1.2)

obj/proj/obj_rai_kir
	icon='Kirin 3.dmi'
	pixel_x=-84
	pixel_y=-30
	New()
		spawn()flick("b",src)
		spawn(8)
			kirin2(loc)
			del(src)
		..()

proc/kirin2(var/turf/T)
	spawn()
		var/obj/o=new
		o.icon='Kirin 2.dmi'
		o.pixel_x=-45
		o.pixel_y=-47
		o.layer=TURF_LAYER
		T.vis_contents.Add(o)
		spawn(40)
		T.vis_contents.Remove(o)

mob/verb/Rai_Kir()
	var/t=get_step(usr,dir)
	t=get_step(t,dir)
	t=get_step(t,dir)
	t=get_step(t,dir)
	new/obj/proj/obj_rai_kir(t)
	sleep(5.6)
	for(var/turf/T in oview(3,t))
		spawn()for(var/count in 1 to 3)
			for(var/mob/A in T)
				if(A==usr)continue
				var/pow=0
				var/style="<style>body {-dm-text-outline: 2 #ff0000;}</style>"
				var/miss=0
				if(prob(s_acerto/A.s_esquiva*100))pow=(s_dano+s_nin+s_rai)*2-(A.s_defesa)
				else miss=1
				if(prob(rr((s_critico/1000)*100)))
					miss=0
					pow=(s_dano+s_nin+s_rai)*2
					style="<style>body {-dm-text-outline: 2 #ffff00;}</style>"
				if(pow<0)pow=0
				pow=rr(pow)
				if(A.partyy==usr.partyy&&A.partyy!=null)pow=0
				var/obj/dmg/D=new(A.loc)
				D.maptext= style + "<center>[pow]"
				if(miss)D.maptext= style + "<center>Miss"
				D.sshow()
				A.s_vida-=pow
				if(A.s_vida<1)
					A.s_vida=0
					Morte(src,A)
			sleep(1.8)

obj/proj/obj_chi_nag
	icon='Chidori Nagashi.dmi'
	pixel_x=-64
	pixel_y=-64
	New()
		spawn(8.4)del(src)
		..()

mob/verb/Chi_Nag()
	new/obj/proj/obj_chi_nag(usr.loc)
	for(var/turf/T in oview(2,usr))
		spawn()for(var/count in 1 to 7)
			for(var/mob/A in T)
				if(A==usr)continue
				var/pow=0
				var/style="<style>body {-dm-text-outline: 2 #ff0000;}</style>"
				var/miss=0
				if(prob(s_acerto/A.s_esquiva*100))pow=s_dano-A.s_defesa
				else miss=1
				if(prob(rr((s_critico/1000)*100)))
					miss=0
					pow=(s_dano)
					style="<style>body {-dm-text-outline: 2 #ffff00;}</style>"
				if(pow<0)pow=0
				pow=rr(pow)
				if(A.partyy==usr.partyy&&A.partyy!=null)pow=0
				var/obj/dmg/D=new(A.loc)
				D.maptext= style + "<center>[pow]"
				if(miss)D.maptext= style + "<center>Miss"
				D.sshow()
				A.s_vida-=pow
				if(A.s_vida<1)
					A.s_vida=0
					Morte(src,A)
			sleep(1.2)

obj/var/Hakke_apaga=0
obj/Hakke_K
	walkw=0
	Bump(atom/movable/M)
		if(ismob(M))
			loc=M.loc
		if(isobj(M))
			if(Hakke_apaga==1)del(M)
		..()
	New()
		spawn(28)del(src)
		..()

mob/verb/Hakke_K()
	set name="Hakke Kuushou"
	var/obj/Hakke_K/T=new(loc)
	var/obj/Hakke_K/J=new(get_step(usr,dir))
	var/list/Ms=list()
	T.density=1
	J.icon='hakke k.dmi'
	J.dir=usr.dir
	spawn()
		flick("s",J)
		sleep(7)
		del(J)
	for(var/a in 1 to 6)
		step(T,dir)
		for(var/mob/M in T.loc)Ms+=M
	for(var/mob/A in Ms)
		A.loc=T.loc
		var/pow=0
		var/style="<style>body {-dm-text-outline: 2 #0000ff;}</style>"
		var/miss=0
		if(prob(s_acerto/A.s_esquiva*100))pow=((s_tai+talento)*1.08)-(A.s_defesa)
		else miss=1
		var/kkkk=rand(1,1000)
		if(kkkk<s_critico)
			miss=0
			pow=(s_tai+talento)*1.08
			style="<style>body {-dm-text-outline: 2 #ff0000;}</style>"
		if(pow<0)pow=0
		pow=rr(pow)
		if(A.partyy==usr.partyy&&A.partyy!=null)pow=0
		var/obj/dmg/D=new(A.loc)
		D.maptext= style + "<center>[pow]"
		if(miss)D.maptext= style + "<center>Miss"
		D.sshow()
		A.s_vida-=pow
		if(A.s_vida<1)
			A.s_vida=0
			Morte(src,A)
	del(T)

mob/verb/Jutsu_de_DisfarceC()
	JutsudeDisfarceOn=1
	while(JutsudeDisfarceVar>40)
		JutsudeDisfarceVar-=40
		s_esquiva+=1;s_esquivamax+=1
		JutsudeDisfarceTot+=1

obj/proj/RaizC
	density=1
	objdmg=3
	icon='Hashi Ataque.dmi'
	New()
		spawn()
			flick("[rand(1,2)]",src)
			sleep(28)
			del(src)
		..()

mob/verb/Grande_RaizC()
	new/obj/proj/RaizC/(get_step(src,dir))
	for(var/count in 1 to 2)
		for(var/mob/A in get_step(src,dir))
			var/pow=0
			var/style="<style>body {-dm-text-outline: 2 #0000ff;}</style>"
			var/miss=0
			if(prob(s_acerto/A.s_esquiva*100))pow=((s_nin+talento)*0.53)-(A.s_defesa)
			else miss=1
			var/kkkk=rand(1,1000)
			if(kkkk<s_critico)
				miss=0
				pow=(s_nin+talento)*0.53
				style="<style>body {-dm-text-outline: 2 #ff0000;}</style>"
			if(pow<0)pow=0
			pow=rr(pow)
			if(A.partyy==usr.partyy&&A.partyy!=null)pow=0
			var/obj/dmg/D=new(A.loc)
			D.maptext= style + "<center>[pow]"
			if(miss)D.maptext= style + "<center>Miss"
			D.sshow()
			A.s_vida-=pow
			if(A.s_vida<1)
				A.s_vida=0
				Morte(src,A)
		sleep(1.8)

mob/verb/Grande_ArvoreC()
	var/turf/TPos=get_step(get_step(src,dir),dir)
	var/list/P=new()
	for(var/mob/A in get_step(src,dir))P+=A
	for(var/mob/A in TPos)P+=A
	for(var/mob/A in P)
		var/pow=0
		var/style="<style>body {-dm-text-outline: 2 #0000ff;}</style>"
		var/miss=0
		if(prob(s_acerto/A.s_esquiva*100))pow=((s_tai+talento)*0.5)-(A.s_defesa)
		else miss=1
		var/kkkk=rand(1,1000)
		if(kkkk<s_critico)
			miss=0
			pow=(s_tai+talento)*0.5
			style="<style>body {-dm-text-outline: 2 #ff0000;}</style>"
		if(pow<0)pow=0
		pow=rr(pow)
		if(A.partyy==usr.partyy&&A.partyy!=null)pow=0
		var/obj/dmg/D=new(A.loc)
		D.maptext= style + "<center>[pow]"
		if(miss)D.maptext= style + "<center>Miss"
		D.sshow()
		A.s_vida-=pow
		if(A.s_vida<1)
			A.s_vida=0
			Morte(src,A)
	sleep(12)
	if(prob(34))
		new/mob/monstros/Arvore/(TPos)

obj/kunaiFS
	density=1
	objdmg=3
	icon='fshuriken.dmi'
	New()
		spawn(80)del(src)
		..()
	Bump(M)
		if(!owner)del(src)
		if(isobj(M))return
		if(ismob(M))
			var/mob/A=M
			var/pow=0
			var/style="<style>body {-dm-text-outline: 2 #0000ff;}</style>"
			var/miss=0
			if(prob(owner.s_acerto/A.s_esquiva*100))pow=objdmg-(A.s_defesa)
			else miss=1
			if(prob(rr((owner.s_critico/8000)*100)))
				miss=0
				pow=objdmg
				style="<style>body {-dm-text-outline: 2 #ff0000;}</style>"
			if(A.s_expmax==1)pow=0
			if(pow<0)pow=0
			pow=rr(pow)
			var/obj/dmg/D=new(A.loc)
			D.maptext= style + "<center>[pow]"
			if(miss)D.maptext= style + "<center>Miss"
			D.sshow()
			A.s_vida-=pow
			if(A.s_vida<1)
				A.s_vida=0
				Morte(owner,A)
		del(src)

mob/verb/Fuuma_ShurikenC()
	var/turf/OL=loc
	var/OD=dir
	spawn()
		for(var/count in 1 to 4)
			new/obj/boom(OL)
			sleep(1.2)
	sleep(8)
	var/mob/Clones/Normais/K=new()
	K.s_vida=2
	K.dir=OD
	K.loc=OL
	K.icon=icon
	K.overlays=overlays
	K.vis_contents=vis_contents
	K.overlays-='KT.dmi'
	K.owner=src
	sleep(1)
	if(K)
		var/obj/kunaiFS/s=new(K.loc)
		s.objdmg=(s_nin+talento)*1.05
		s.owner=src
		walk(s,K.dir)

mob/proc/RasenganBoom()
	var/obj/C=new();C.name="RasenganBoom";C.icon='rasengan.dmi';C.layer=45
	vis_contents.Add(C)
	flick("hit",C)
	sleep(11)
	for(var/obj/T in vis_contents)
		if(T.name=="RasenganBoom")vis_contents.Remove(T)

mob/Bump(var/K)
	if(ismob(K))
		var/mob/L=K
		if(RasenganD>0)
			var/pow=0
			var/style="<style>body {-dm-text-outline: 2 #0000ff;}</style>"
			var/miss=0
			if(prob(s_acerto/L.s_esquiva*100))pow=RasenganD+talento-(L.s_defesa)
			else miss=1
			if(prob(rr((s_critico/1000)*100)))
				miss=0
				pow=RasenganD
				style="<style>body {-dm-text-outline: 2 #ff0000;}</style>"
			if(pow<0)pow=0
			pow=rr(pow)
			if(L.partyy==usr.partyy&&L.partyy!=null)pow=0
			var/obj/dmg/D=new(L.loc)
			D.maptext= style + "<center>[pow]"
			if(miss)D.maptext= style + "<center>Miss"
			D.sshow()
			L.s_vida-=pow
			RasenganD=0
			spawn L.RasenganBoom()
			for(var/obj/T in vis_contents)if(T.name=="RasenganO")vis_contents.Remove(T)
			if(L.s_vida<1)
				L.s_vida=0
				Morte(src,L)
		if(ORasenganD>0)
			var/pow=0
			var/style="<style>body {-dm-text-outline: 2 #0000ff;}</style>"
			var/miss=0
			if(prob(s_acerto/L.s_esquiva*100))pow=(ORasenganD+talento)*1.1-(L.s_defesa)
			else miss=1
			if(prob(rr((s_critico/1000)*100)))
				miss=0
				pow=ORasenganD
				style="<style>body {-dm-text-outline: 2 #ff0000;}</style>"
			if(pow<0)pow=0
			pow=rr(pow)
			if(L.partyy==usr.partyy&&L.partyy!=null)pow=0
			var/obj/dmg/D=new(L.loc)
			D.maptext= style + "<center>[pow]"
			if(miss)D.maptext= style + "<center>Miss"
			D.sshow()
			L.s_vida-=pow
			ORasenganD=0
			spawn L.RasenganBoom()
			overlays-='RasenganP.dmi'
			overlays-='RasenganP.dmi'
			if(L.s_vida<1)
				L.s_vida=0
				Morte(src,L)

obj/RasenganO
	vis_flags=VIS_INHERIT_DIR
	icon='rasengan.dmi'
mob/var/tmp/RasenganD=0
mob/verb/Rasengan()
	var/obj/RasenganO/W=new()
	W.name="RasenganO";W.layer=44
	vis_contents.Add(W)
	flick("create",W)
	RasenganD=rr(s_chakra)
	s_chakra=0
	sleep(100)
	RasenganD=0
	for(var/obj/T in vis_contents)
		if(T.name=="RasenganO")vis_contents.Remove(W)

mob/var/tmp/ORasenganD=0
mob/verb/Oodama_Rasengan()
	overlays+='RasenganP.dmi'
	ORasenganD=rr(s_chakra*1.1,1)
	s_chakra=0
	sleep(100)
	ORasenganD=0
	overlays-='RasenganP.dmi'

mob/verb/carne()
	usr.s_vida+=rr(usr.s_vidamax*0.1,1)
	if(usr.s_vida>usr.s_vidamax)
		usr.s_vida=usr.s_vidamax

mob/verb/Embriao()
	var/mob/M=new(null)
	while(M.s_level!=s_level)
		M.s_exp=M.s_expmax
		M.Up()
	s_expmax=M.s_expmax
	s_exp=2
	s_vidamax2=400
	s_vidamax=400
	s_vida=2
	s_chakramax=300
	s_chakra=3

/*	j_Vida=1
	j_Chakra=1
	j_Ataque=1
	j_Agilidade=1
	j_Vitalidade=1
	j_Talento=1
	j_Sorte=1
	j_Pontos=M.j_Pontos*/

	s_dano=100

	s_defesamax=100
	s_defesa=100

	s_esquivamax=M.s_esquivamax
	s_esquiva=M.s_esquiva

	s_acertomax=M.s_acertomax
	s_acerto=M.s_acerto

	s_regenerarmax=7
	s_regenerar=7

	s_criticomax=1
	s_critico=1

var/contagem=500
obj/dmg
	layer=500
	proc/sshow()
		spawn()
			layer=contagem++
			if(contagem>590)contagem=500
			spawn(6)del(src)
			while(1)
				maptext_y++
				sleep(0.2)

obj/shuriken
	density=1
	objdmg=3
	icon='thshuriken.dmi'
	New()
		spawn(80)del(src)
		..()

	Bump(M)
		if(!owner)del(src)
		if(isobj(M))return
		if(ismob(M))
			var/mob/A=M
			var/pow=0
			var/style="<style>body {-dm-text-outline: 2 #ff0000;}</style>"
			var/miss=0
			if(prob(owner.s_acerto/A.s_esquiva*100))pow=objdmg-(A.s_defesa)
			else miss=1
			if(prob(rr((owner.s_critico/8000)*100)))
				miss=0
				pow=objdmg
				style="<style>body {-dm-text-outline: 2 #ffff00;}</style>"
			if(A.s_expmax==1)pow=0
			if(pow<0)pow=0
			pow=rr(pow)
			var/obj/dmg/D=new(A.loc)
			D.maptext= style + "<center>[pow]"
			if(miss)D.maptext= style + "<center>Miss"
			D.sshow()
			A.s_vida-=pow
			if(A.s_vida<1)
				A.s_vida=0
				Morte(owner,A)
		del(src)

mob/verb/shuriken()
	set name="shuriken"
	var/obj/shuriken/s=new(loc)
	s.objdmg=(s_tai)*1.15
	s.owner=src
	walk(s,dir)

obj/proj/lan
	density=1
	objdmg=3
	icon='lan.dmi'
	New()
		spawn(80)del(src)
		..()

	Bump(M)
		if(!owner)del(src)
		if(isobj(M))return
		if(ismob(M))
			var/mob/A=M
			var/pow=0
			var/style="<style>body {-dm-text-outline: 2 #0000ff;}</style>"
			var/miss=0
			if(prob(owner.s_acerto/A.s_esquiva*100))pow=objdmg-(A.s_defesa)
			else miss=1
			var/kkkk=rand(1,1000)
			if(kkkk<owner.s_critico)
				miss=0
				pow=objdmg
				style="<style>body {-dm-text-outline: 2 #ff0000;}</style>"
			if(A.s_expmax==1)pow=0
			if(pow<0)pow=0
			pow=rr(pow)
			var/obj/dmg/D=new(A.loc)
			D.maptext= style + "<center>[pow]"
			if(miss)D.maptext= style + "<center>Miss"
			D.sshow()
			A.s_vida-=pow
			if(A.s_vida<1)
				A.s_vida=0
				Morte(owner,A)
		del(src)

mob/verb/Lan()
	var/obj/proj/lan/s=new(loc)
	s.objdmg=(s_nin)*0.95
	s.owner=src
	walk(s,dir)

obj/jutsu2/Shuriken_de_areia2
	icon_state="12"
	name="Shuriken de areia"
	meucd=8
	Click()usr.CD(meucd,name,src)

obj/Shu_d_a
	density=1
	objdmg=3
	icon='thkunai.dmi'
	New()
		spawn(80)del(src)
		..()

	Bump(M)
		if(!owner)del(src)
		if(isobj(M))return
		if(ismob(M))
			var/mob/A=M
			var/pow=0
			var/style="<style>body {-dm-text-outline: 2 #ff0000;}</style>"
			var/miss=0
			if(prob(owner.s_acerto/A.s_esquiva*100))pow=objdmg-(A.s_defesa)
			else miss=1
			if(prob(rr((owner.s_critico/8000)*100)))
				miss=0
				pow=objdmg
				style="<style>body {-dm-text-outline: 2 #ffff00;}</style>"
			if(A.s_expmax==1)pow=0
			if(pow<0)pow=0
			pow=rr(pow)
			var/obj/dmg/D=new(A.loc)
			D.maptext= style + "<center>[pow]"
			if(miss)D.maptext= style + "<center>Miss"
			D.sshow()
			A.s_vida-=pow
			if(A.s_vida<1)
				A.s_vida=0
				Morte(owner,A)
		del(src)

mob/verb/Shu_d_a()
	var/obj/proj/lan/s=new(loc)
	s.objdmg=(s_dano)*1.1
	s.owner=src
	walk(s,dir)

obj/proj/Flux
	Hakke_apaga=1
	density=1
	objdmg=3
	icon='lan.dmi'
	New()
		spawn(80)del(src)
		..()

	Bump(M)
		if(!owner)del(src)
		if(isobj(M))return
		if(ismob(M))
			var/mob/A=M
			var/pow=0
			var/style="<style>body {-dm-text-outline: 2 #0000ff;}</style>"
			var/miss=0
			if(prob(owner.s_acerto/A.s_esquiva*100))pow=objdmg-(A.s_defesa)
			else miss=1
			var/kkkk=rand(1,1000)
			if(kkkk<owner.s_critico)
				miss=0
				pow=objdmg
				style="<style>body {-dm-text-outline: 2 #ff0000;}</style>"
			if(A.s_expmax==1)pow=0
			if(pow<0)pow=0
			pow=rr(pow)
			var/obj/dmg/D=new(A.loc)
			D.maptext= style + "<center>[pow]"
			if(miss)D.maptext= style + "<center>Miss"
			D.sshow()
			A.s_vida-=pow
			if(A.s_vida<1)
				A.s_vida=0
				Morte(owner,A)
		del(src)

mob/verb/Flux()
	var/list/nor=new/list
	switch(usr.dir)
		if(NORTH)nor=list(locate(usr.x+1,usr.y+1,usr.z),locate(usr.x,usr.y+1,usr.z),locate(usr.x-1,usr.y+1,usr.z))
		if(SOUTH)nor=list(locate(usr.x-1,usr.y-1,usr.z),locate(usr.x,usr.y-1,usr.z),locate(usr.x+1,usr.y-1,usr.z))
		if(WEST)nor=list(locate(usr.x-1,usr.y-1,usr.z),locate(usr.x-1,usr.y,usr.z),locate(usr.x-1,usr.y+1,usr.z))
		if(EAST)nor=list(locate(usr.x+1,usr.y-1,usr.z),locate(usr.x+1,usr.y,usr.z),locate(usr.+1,usr.y+1,usr.z))
	if(nor.len==0)return
	for(var/turf/T in nor)
		var/obj/proj/lan/FL=new(T)
		FL.objdmg=s_nin*0.92
		FL.owner=usr
		walk(FL,dir)

obj/proj/kyuu_d
	icon='kyuu.dmi'
	layer=5
	New()
		spawn(20.2)del(src)
		..()

mob/proc/Funer()
	Funeral_Stop+=1
	sleep(20)
	Funeral_Stop-=1

mob/var/tmp/Funeral_Stop=0
mob/verb/Funeral()
	var/list/a=list()
	for(var/mob/M in oview(5,src))
		if(M==src)continue
		a+=M
	if(a.len>0)
		for(var/count in 1 to 3)
			spawn()
				var/mob/A=pick(a)
				a-=A
				if(A)
					spawn()A.Funer()
					var/obj/proj/kyuu_d/r=new(A.loc)
					flick("k",r)
					sleep(10)
					flick("s",r)
					sleep(10)
					del(r)
					var/pow=0
					var/style="<style>body {-dm-text-outline: 2 #0000ff;}</style>"
					var/miss=0
					if(prob(s_acerto/A.s_esquiva*100))pow=((s_nin+talento)*1.2)-(A.s_defesa)
					else miss=1
					var/kkkk=rand(1,1000)
					if(kkkk<s_critico)
						miss=0
						pow=(s_tai+talento)*1.2
						style="<style>body {-dm-text-outline: 2 #ff0000;}</style>"
					if(pow<0)pow=0
					pow=rr(pow)
					var/obj/dmg/D=new(A.loc)
					D.maptext= style + "<center>[pow]"
					if(miss)D.maptext= style + "<center>Miss"
					D.sshow()
					A.s_vida-=pow
					if(A.s_vida<1)
						A.s_vida=0
						Morte(src,A)

obj/proj/obj_chi_kou
	density=1
	objdmg=3
	pixel_x=-16
	icon='Chidori Kouken.dmi'
	New()
		spawn(80)del(src)
		..()

	Bump(M)
		if(!owner)del(src)
		if(isobj(M))return
		if(ismob(M))
			var/mob/A=M
			var/pow=0
			var/style="<style>body {-dm-text-outline: 2 #ff0000;}</style>"
			var/miss=0
			if(prob(owner.s_acerto/A.s_esquiva*100))pow=objdmg-(A.s_defesa)
			else miss=1
			if(prob(rr((owner.s_critico/8000)*100)))
				miss=0
				pow=objdmg
				style="<style>body {-dm-text-outline: 2 #ffff00;}</style>"
			if(A.s_expmax==1)pow=0
			if(pow<0)pow=0
			pow=rr(pow)
			var/obj/dmg/D=new(A.loc)
			D.maptext= style + "<center>[pow]"
			if(miss)D.maptext= style + "<center>Miss"
			D.sshow()
			A.s_vida-=pow
			if(A.s_vida<1)
				A.s_vida=0
				Morte(owner,A)
		del(src)

mob/verb/Chi_Kou()
	var/list/a=list()
	for(var/mob/M in oview(6,src))
		if(M==src)continue
		a+=M
	var/mob/M=pick(a)
	if(M)
		var/obj/proj/obj_chi_kou/s=new(loc)
		s.objdmg=s_dano+s_kat+s_nin
		s.owner=src
		walk(s,dir)
		sleep(1.2)
		if(M)walk_towards(s,M)

obj/kunai
	density=1
	objdmg=3
	icon='thkunai.dmi'
	New()
		spawn(80)del(src)
		..()

	Bump(M)
		if(!owner)del(src)
		if(isobj(M))return
		if(ismob(M))
			var/mob/A=M
			var/pow=0
			var/style="<style>body {-dm-text-outline: 2 #ff0000;}</style>"
			var/miss=0
			if(prob(owner.s_acerto/A.s_esquiva*100))pow=objdmg-(A.s_defesa)
			else miss=1
			if(prob(rr((owner.s_critico/8000)*100)))
				miss=0
				pow=objdmg
				style="<style>body {-dm-text-outline: 2 #ffff00;}</style>"
			if(A.s_expmax==1)pow=0
			if(pow<0)pow=0
			pow=rr(pow)
			var/obj/dmg/D=new(A.loc)
			D.maptext= style + "<center>[pow]"
			if(miss)D.maptext= style + "<center>Miss"
			D.sshow()
			A.s_vida-=pow
			if(A.s_vida<1)
				A.s_vida=0
				Morte(owner,A)
		del(src)

mob/verb/kunai()
	var/obj/kunai/s=new(loc)
	s.objdmg=(s_dano)*1.15
	s.owner=src
	walk(s,dir)

mob/var/tmp/list/cds=new/list
mob/proc/CD(tempo=20,jut="Nenhum",var/obj/o)
	if("[jut]" in cds)return 0
	cds+="[jut]"
	spawn(tempo)cds-="[jut]"
	spawn()switch(jut)
		if("Golpe")usr.Golpe()
		if("Chute")usr.Chute()
		if("Shuriken")usr.shuriken()
		if("Kunai")usr.kunai()
		if("Carne")usr.carne()
		if("Juuken Ryuu")Juuken_Ryuu()
		if("Oito Trigramas Sessenta e Quatro Palmas")Oito_Trigramas_Sessenta_e_Quatro_Palmas()
		if("Oito Trigramas Palmas Giratórias do Céu")Oito_Trigramas_Palmas_Giratorias_do_Ceu()
		if("Rasengan")Rasengan()
		if("Chakra Abundante")Chakra_Abundante()
		if("Cabeçada")Cabecada()
		if("Oodama Rasengan")Oodama_Rasengan()
		if("Armadura de areia")Armadura_de_areia()
		if("Escudo de areia")Escudo_de_areia()
		if("Lança de Areia de Ferro")Lan()
		if("Fluxo da Cachoeira de Areia Movediça")Flux()
		if("Shuriken de areia")Shu_d_a()
		if("Embrião")Embriao()
		if("Entrada Dinâmica")Ent_Din()
		if("Punho Adamantino")Pun_Ada()
		if("Tática de Ataque Surpresa")Tat_Atq_Sur()
		if("Sombra da Folha Dançante")Som_Fol_Dan()
		if("Atacando em Ambos os Lados")Atc_Amb_Lad()
		if("Clones das Sombras")Clo_Som()
		if("Katon Goukakyuu")Kat_Gou()
		if("Katon Housenka")Kat_Hou()
		if("Chidori Senbon")Chi_Sen()
		if("Chidori Nagashi")Chi_Nag()
		if("Raiton Kirin")Rai_Kir()
		if("Chidori Kouken")Chi_Kou()
		if("Bakuryu Heki")Bak_Hek()
		if("Técnica de Clonagem")Clo_Nor()
		if("Hakke Kuushou")Hakke_K()
		if("Sabaku Taisou")Sab_Tai()
		if("Funeral do Deserto")Funeral()
		if("Byakugan")Byakugan()
		if("Regenerar")Regenerar()
		if("Sennem Goroshi")Sennem_Goroshi()
		if("Okasho Punch")Okasho_Punch()
		if("Kuchiyose no jutsu")Kuchiyose()
		if("Lâminas")Laminas_s()
		if("Gaara no jutsu")Gaara_no_jutsu()
		if("Rasen Shuriken")rasen_shuriken()
		if("Shunshin no Jutsu")d_Shunshin()
		if("Raiton Gyakuage")rai_d()
		if("Elevação Inversa")eleva()
		if("Fuuma Shuriken")Fuuma_ShurikenC()
		if("Grande Árvore")Grande_ArvoreC()
		if("Grande Raíz")Grande_RaizC()

	return 1

atom/mouse_drag_pointer='Pointer.dmi'

obj/New()
	spawn(1)
		if(istype(src,/obj/stu/stuff11/)||istype(src,/obj/stu/stuff22/)||istype(src,/obj/stu/stuff33/)||istype(src,/obj/jutsu2/)||istype(src,/obj/stu/stuff1/)||istype(src,/obj/stu/stuff2/)||istype(src,/obj/stu/stuff3/)||istype(src,/obj/stu/stuff4/)||istype(src,/obj/jutsu/))
			var/icon/I=new(icon,icon_state)
			mouse_drag_pointer=I
	..()

client.MouseDrop(src_object,over_object,src_location,over_location,src_control,over_control,params)
	..()
	var/b=0
	if(istype(over_object,/obj/hud/skills/))
		if(istype(src_object,/obj/stu/stuff1/)||istype(src_object,/obj/stu/stuff2/)||istype(src_object,/obj/stu/stuff3/)||istype(src_object,/obj/jutsu/))b=1
		if(b)
			var/obj/A=src_object
			var/obj/B=over_object
			var/obj/C=A.clone
			if(A.estado=="NoBanco")return
			screen-=C;screen+=C
			for(var/obj/h in mob.contents)
				if(istype(h,/obj/hud/))continue
				if(h.screen_loc==B.screen_loc)h.screen_loc=""
			C.screen_loc=B.screen_loc
			B.maptext=""
		return

	if(istype(over_object,/obj/hud/Slots/))
		if(istype(src_object,/obj/stu/stuff1/)||istype(src_object,/obj/stu/stuff2/)||istype(src_object,/obj/stu/stuff3/)||istype(src_object,/obj/stu/stuff4/))b=1
		if(b)
			var/obj/hud/Slots/SSA=over_object
			var/obj/hud/Slots/SSB=src_object
			if(SSA.name=="slotE")return
			if(SSB.estado=="Equipado")return
			if(SSA.Slot>1000)
				if(SSB.estado=="ComChar")
					SSB.estado="NoBanco"
					var/obj/SSBo=SSB.clone
					if(SSBo)SSBo.screen_loc=""
					mob.char_display.vis_contents-=SSB
					mob.Armazem_Main.vis_contents+=SSB
			else if(SSB.estado=="NoBanco")
				SSB.estado="ComChar"
				mob.Armazem_Main.vis_contents-=SSB
				mob.char_display.vis_contents+=SSB
		return

	if(istype(src_object,/obj/stu/stuff11/)||istype(src_object,/obj/stu/stuff22/)||istype(src_object,/obj/stu/stuff33/)||istype(src_object,/obj/jutsu2/))b=1
	if(b)
		var/obj/L=src_object
		for(var/obj/cd/r in screen)if(r.screen_loc==L.screen_loc)del(r)
		L.screen_loc=""
		screen-=src_object

obj/mais_range
obj/cd
	maptext_x=0
	maptext_y=-43
	maptext_width=62
	proc/dell()
		sleep(1900)
		del(src)
mob/var/tmp/cd=0
mob/var/tmp/cd2=0

mob/verb/go(var/valor as text)
	for(var/obj/hud/skills/B in client.screen)if(B.maptext=="Q")return

	if(kaiten_stop==1||Regenerar==1||Palmas_stop_boss==1||Palmas_stop>=1)return
	if(taisou_stop==1)return
	for(var/mob/npcs7/N7 in get_step(usr,usr.dir))
		switch(valor)
			if("1")
				pres1=1
				pres2=0
		N7.Click()
		return
	for(var/obj/mais_range/mr in get_step(usr,usr.dir))
		for(var/mob/npcs7/N8 in get_step(mr,usr.dir))
			N8.Click()
			return
	if(z==11)
		usr.XAT.maptext+="NO PK ZONE\n"
		return

	if(cd2==1)return
	if(cd>0)return
	cd2=1;spawn(0.4)cd2=0
	switch(valor)
		if("1")valor="CENTER:-201,TOP"
		if("2")valor="CENTER:-139,TOP"
		if("3")valor="CENTER:-77,TOP"
		if("4")valor="CENTER:-15,TOP"
		if("5")valor="CENTER:47,TOP"
		if("6")valor="CENTER:109,TOP"
		if("7")valor="CENTER:171,TOP"

	var/list/lista=new/list
	var/list/nocd=list("Pá")
	for(var/obj/jutsu2/K in client.screen)lista.Add(K)
	for(var/obj/stu/stuff11/K in client.screen)lista.Add(K)
	for(var/obj/stu/stuff22/K in client.screen)lista.Add(K)
	for(var/obj/stu/stuff33/K in client.screen)lista.Add(K)
	for(var/obj/K in lista)
		if(K.screen_loc=="[valor]")
			if("[K.name]" in cds)return
			if(K.Click()==0)return

			var/obj/cd/L=new()
			spawn()L.dell()
			L.screen_loc=K.screen_loc
			L.layer=K.layer+1
			client.screen+=L
			var/tempo=K.meucd
			K.icon+=rgb(255,0,0)
			for(var/count in 1 to tempo)
				if(K)
					if(count+3==tempo)
						spawn()
							for(var/count2 in 1 to 15)
								K.icon=K.guard
								K.icon+=rgb(125-5*count2,0,0)
								sleep(0.2)
					L.maptext="<center>[K.meucd-count]"
					if(K.name in nocd)L.maptext=""
					sleep(1)
				else break
			K.icon=K.guard
			client.screen-=L
			del(L)

mob/verb/go2(var/valor as text)
	for(var/obj/hud/skills/B in client.screen)if(B.maptext=="1")return

	if(kaiten_stop==1||Regenerar==1||Palmas_stop_boss==1||Palmas_stop>=1)return
	if(taisou_stop==1)return
	for(var/mob/npcs7/N7 in get_step(usr,usr.dir))
		N7.Click()
		return
	for(var/obj/mais_range/mr in get_step(usr,usr.dir))
		for(var/mob/npcs7/N8 in get_step(mr,usr.dir))
			N8.Click()
			return
	if(z==11)
		usr.XAT.maptext+="NO PK ZONE\n"
		return

	if(cd2==1)return
	if(cd>0)return
	cd2=1;spawn(0.4)cd2=0
	switch(valor)
		if("1")valor="CENTER:-201,TOP"
		if("2")valor="CENTER:-139,TOP"
		if("3")valor="CENTER:-77,TOP"
		if("4")valor="CENTER:-15,TOP"
		if("5")valor="CENTER:47,TOP"
		if("6")valor="CENTER:109,TOP"
		if("7")valor="CENTER:171,TOP"

	var/list/lista=new/list
	var/list/nocd=list("Pá")
	for(var/obj/jutsu2/K in client.screen)lista.Add(K)
	for(var/obj/stu/stuff11/K in client.screen)lista.Add(K)
	for(var/obj/stu/stuff22/K in client.screen)lista.Add(K)
	for(var/obj/stu/stuff33/K in client.screen)lista.Add(K)
	for(var/obj/K in lista)
		if(K.screen_loc=="[valor]")
			if("[K.name]" in cds)return
			if(K.Click()==0)return

			var/obj/cd/L=new()
			spawn()L.dell()
			L.screen_loc=K.screen_loc
			L.layer=K.layer+1
			client.screen+=L
			var/tempo=K.meucd
			K.icon+=rgb(255,0,0)
			for(var/count in 1 to tempo)
				if(K)
					if(count+3==tempo)
						spawn()
							for(var/count2 in 1 to 15)
								K.icon=K.guard
								K.icon+=rgb(125-5*count2,0,0)
								sleep(0.2)
					L.maptext="<center>[K.meucd-count]"
					if(K.name in nocd)L.maptext=""
					sleep(1)
				else break
			K.icon=K.guard
			client.screen-=L
			del(L)