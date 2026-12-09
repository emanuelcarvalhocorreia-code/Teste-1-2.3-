programa 
{ 
	inteiro totalDeProdutos = 0 
	cadeia nomesDosProdutos[50] 
	real precosDosProdutos[50] 
	inteiro quantidadesEmEstoque[50] 
	inteiro estoquesMinimos[50] 

	funcao inicio() 
	{ 
		inteiro opcaoEscolhida 
		logico executando = verdadeiro

		enquanto (executando) 
		{ 
			escreva("\n🏪 ===== ESTOQUE DO MERCADO ===== 🏪\n") 
			escreva("1️⃣  - 📦 Cadastrar produto\n") 
			escreva("2️⃣  - 📥 Registrar entrada\n") 
			escreva("3️⃣  - 📤 Registrar saída\n") 
			escreva("4️⃣  - 📋 Mostrar estoque atual\n") 
			escreva("5️⃣  - ⚠️  Mostrar produtos com estoque baixo\n") 
			escreva("0️⃣  - 🚪 Sair\n") 
			escreva("\n👉 Escolha uma opção: ") 
			leia(opcaoEscolhida) 

			escolha (opcaoEscolhida) 
			{ 
				caso 1: cadastrarProduto() pare 
				caso 2: registrarEntrada() pare 
				caso 3: registrarSaida()   pare 
				caso 4: mostrarEstoque()   pare 
				caso 5: mostrarBaixos()    pare 
				caso 0: 
					escreva("\n👋 Sistema encerrado. Até logo!\n") 
					executando = falso 
					pare 
				caso contrario: 
					escreva("\n❌ Opção inválida! Tente novamente.\n") 
			} 
		} 
	} 

	funcao cadastrarProduto() 
	{ 
		se (totalDeProdutos == 50) 
		{ 
			escreva("\n🚫 Sem espaço para novos produtos!\n") 
			retorne 
		} 

		escreva("\n📝 Nome do produto: ") 
		leia(nomesDosProdutos[totalDeProdutos]) 
		
		escreva("💰 Preço: R$ ") 
		leia(precosDosProdutos[totalDeProdutos]) 
		
		escreva("📦 Quantidade inicial: ") 
		leia(quantidadesEmEstoque[totalDeProdutos]) 
		
		escreva("⚠️  Estoque mínimo: ") 
		leia(estoquesMinimos[totalDeProdutos]) 

		totalDeProdutos = totalDeProdutos + 1 
		escreva("\n✅ Produto cadastrado com sucesso!\n") 
		
		avisarSeEstoqueBaixo(totalDeProdutos - 1) 
	} 

	funcao registrarEntrada() 
	{ 
		inteiro numeroDoProduto
		inteiro quantidadeRecebida

		mostrarEstoque() 
		se (totalDeProdutos == 0) 
		{ 
			retorne 
		} 

		escreva("\n🔢 Número do produto: ") 
		leia(numeroDoProduto) 
		se (numeroDoProduto < 1 ou numeroDoProduto > totalDeProdutos) 
		{ 
			escreva("\n❌ Produto não encontrado!\n") 
			retorne 
		} 

		escreva("📥 Quantidade recebida: ") 
		leia(quantidadeRecebida) 
		
		se (quantidadeRecebida <= 0)
		{
			escreva("\n❌ A quantidade deve ser maior que zero!\n")
			retorne
		}

		quantidadesEmEstoque[numeroDoProduto - 1] = quantidadesEmEstoque[numeroDoProduto - 1] + quantidadeRecebida 
		escreva("\n✅ Entrada registrada com sucesso!\n") 
	} 

	funcao registrarSaida() 
	{ 
		inteiro numeroDoProduto
		inteiro quantidadeVendida

		mostrarEstoque() 
		se (totalDeProdutos == 0) 
		{ 
			retorne 
		} 

		escreva("\n🔢 Número do produto: ") 
		leia(numeroDoProduto) 
		se (numeroDoProduto < 1 ou numeroDoProduto > totalDeProdutos) 
		{ 
			escreva("\n❌ Produto não encontrado!\n") 
			retorne 
		} 

		escreva("📤 Quantidade vendida: ") 
		leia(quantidadeVendida) 
		se (quantidadeVendida <= 0 ou quantidadeVendida > quantidadesEmEstoque[numeroDoProduto - 1]) 
		{ 
			escreva("\n⚠️  Quantidade inválida ou estoque insuficiente!\n") 
			retorne 
		} 

		quantidadesEmEstoque[numeroDoProduto - 1] = quantidadesEmEstoque[numeroDoProduto - 1] - quantidadeVendida 
		escreva("\n✅ Saída registrada com sucesso!\n") 
		
		avisarSeEstoqueBaixo(numeroDoProduto - 1) 
	} 

	funcao avisarSeEstoqueBaixo(inteiro posicao) 
	{ 
		se (quantidadesEmEstoque[posicao] < estoquesMinimos[posicao]) 
		{ 
			escreva("\n🚨 ATENÇÃO: ", nomesDosProdutos[posicao], " está abaixo do mínimo! 🚨\n") 
		} 
	} 

	funcao mostrarEstoque() 
	{ 
		escreva("\n📋 --- Estoque atual --- 📋\n") 
		se (totalDeProdutos == 0) 
		{ 
			escreva("📭 Nenhum produto cadastrado.\n") 
			retorne 
		} 

		para (inteiro posicao = 0; posicao < totalDeProdutos; posicao++) 
		{ 
			escreva("🔹 P", posicao + 1, ": ", nomesDosProdutos[posicao], " | 💰 R$", precosDosProdutos[posicao], " | 📦 ", quantidadesEmEstoque[posicao], "\n") 
		} 
	} 

	funcao mostrarBaixos() 
	{ 
		escreva("\n⚠️  --- Produtos com estoque baixo --- ⚠️\n") 
		inteiro encontrados = 0 

		para (inteiro posicao = 0; posicao < totalDeProdutos; posicao++) 
		{ 
			se (quantidadesEmEstoque[posicao] < estoquesMinimos[posicao]) 
			{ 
				escreva("🚨 P", posicao + 1, ": ", nomesDosProdutos[posicao], " | Estoque: ", quantidadesEmEstoque[posicao], " (mínimo: ", estoquesMinimos[posicao], ")\n") 
				encontrados = encontrados + 1 
			} 
		} 

		se (encontrados == 0) 
		{ 
			escreva("✅ Todos os produtos estão com estoque saudável!\n") 
		} 
	} 
}
