import 'package:flutter/material.dart';

class Home extends StatefulWidget{
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
} // Fecha Home

  class _HomeState extends State<Home> {

    // Adicionar TextEditControllers
    final TextEditingController _controllerAlcool = TextEditingController();
    final TextEditingController _controllerGasolina = TextEditingController();

    // Adicionar a variável de resultado
    String _textoResultado = '';

    @override
    void dispose() {
      _controllerAlcool.dispose();
      _controllerGasolina.dispose();

      super.dispose();
    } // dispose()

    // Metodo Calcular
    void _calcular() {
      double? precoAlcool = double.tryParse(_controllerAlcool.text.replaceAll(',', '.'));
      double? precoGasolina = double.tryParse(_controllerGasolina.text.replaceAll(',', '.'));

      // Verificando se tem valores nulos

      if (precoAlcool == null || precoGasolina == null || precoAlcool <= 0 || precoGasolina <=0 ){
        setState(() {
          _textoResultado = "Número inválido. Digite valores maiores que 0 (use vírgula)";
        });
        return;
      }
      // Fazer a validação

      if ((precoAlcool / precoGasolina) >= 0.7) {
        setState(() {
          _textoResultado = "Melhor abastecer com Gasolina";
        });
      } else {
        setState(() {
          _textoResultado = "Melhor abastecer com álcool";
        });
      }
    } // Fecha o metodo calcular

      // Limpando os campos
    void _limparCampos(){
      // .clear() é o metodo correto e otimizado para esvaziar campos
      _controllerGasolina.clear();
      _controllerAlcool.clear();

    } // fecha _limparCampos

    @override
    Widget build(BuildContext context) {
        return Scaffold(
        appBar: AppBar(
          title: const Text('Álcool ou Gasolina'),
          backgroundColor: Color(0xFF1d3599),
          foregroundColor: Colors.white,
        ),

        body: SingleChildScrollView(
          padding: const EdgeInsets.all(32),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              Padding(
                  padding: EdgeInsets.only(bottom: 32),
                  child: Center(
                    child: Image.asset("assets/images/logo.png"),
                    // child: Icon(Icons.local_gas_station, size: 70, color: Colors.blue)

                  )
              ),
              // Texto explicativo para o usuário
              const Padding(
                  padding: EdgeInsets.only(bottom: 20),
              child: Text(
                "Saiba qual a  melhor opção para abaster o seu veículo",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 25,
                  fontWeight: FontWeight.bold,
                ),
              ),
              ),
              // Campo de entrada - Preço do Álcool
              TextField(
                keyboardType: const TextInputType.numberWithOptions(decimal: true),
                decoration: const InputDecoration(
                  labelText: "Preço Álcool, ex:  4,06",
                  border: OutlineInputBorder(),
                  prefixText: "R\$ ",
                ),
                style: const TextStyle(fontSize: 22),
                controller: _controllerAlcool,
              ),

              const SizedBox(height: 16),

              // Campo de entrada - Preço da Gasolina
              TextField(
                keyboardType: const TextInputType.numberWithOptions(decimal: true),
                decoration: const InputDecoration(
                  labelText: "Preço Gasolina, ex:  6,10",
                  border: OutlineInputBorder(),
                  prefixText: "R\$ ",
                ),
                style: const TextStyle(fontSize: 22),
                controller: _controllerGasolina,
              ),

              const SizedBox(height: 24),

              // Botão Calcular
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Color(0xFF1d3599),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.all(16),
                  textStyle: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                  ),
                ),

                onPressed: _calcular,
                child: const Text("Calcular"),
              ),
              const SizedBox(height: 12),

              // Botão limpar dados

              OutlinedButton(
                style: OutlinedButton.styleFrom(
                  padding: const EdgeInsets.all(16),
                  textStyle: const TextStyle(fontSize: 18),
                ),
                onPressed: _limparCampos,
                child: const Text("Limpar campos"),

              ),

              const SizedBox(height: 24),

              // Texto que exibe o restulado
              Text(
                _textoResultado,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF1d3599)

                ),
              ),


            ],

          ),
        ),
      );

    } // fecha a build

  } // Fecha a _HomeState

