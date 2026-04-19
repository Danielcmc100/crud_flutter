import 'package:crud_flutter/core/utils/date_formatters.dart';
import 'package:crud_flutter/features/registros/model/registro_avaliacao.dart';
import 'package:flutter/material.dart';

class FormRegistroPage extends StatefulWidget {
  const FormRegistroPage({super.key, this.registroInicial});

  final RegistroAvaliacao? registroInicial;

  @override
  State<FormRegistroPage> createState() => _FormRegistroPageState();
}

class _FormRegistroPageState extends State<FormRegistroPage> {
  final _formKey = GlobalKey<FormState>();

  late final TextEditingController _dataController;
  late final TextEditingController _pesoController;
  late final TextEditingController _gorduraController;
  late final TextEditingController _aguaController;
  late final TextEditingController _observacaoController;
  DateTime? _dataSelecionada;

  bool get _isEdicao => widget.registroInicial != null;

  @override
  void initState() {
    super.initState();
    final inicial = widget.registroInicial;
    _dataSelecionada = inicial?.dataRegistro;

    _dataController = TextEditingController(
      text: inicial != null ? formatarData(inicial.dataRegistro) : '',
    );
    _pesoController = TextEditingController(
      text: inicial?.peso.toString() ?? '',
    );
    _gorduraController = TextEditingController(
      text: inicial?.percentualGordura.toString() ?? '',
    );
    _aguaController = TextEditingController(
      text: inicial?.aguaConsumida.toString() ?? '',
    );
    _observacaoController = TextEditingController(
      text: inicial?.observacao ?? '',
    );
  }

  @override
  void dispose() {
    _dataController.dispose();
    _pesoController.dispose();
    _gorduraController.dispose();
    _aguaController.dispose();
    _observacaoController.dispose();
    super.dispose();
  }

  void _salvar() {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    final registro = RegistroAvaliacao(
      dataRegistro: _dataSelecionada!,
      peso: double.parse(_pesoController.text.replaceAll(',', '.')),
      percentualGordura: double.parse(
        _gorduraController.text.replaceAll(',', '.'),
      ),
      aguaConsumida: double.parse(_aguaController.text.replaceAll(',', '.')),
      observacao: _observacaoController.text.trim(),
    );

    Navigator.of(context).pop(registro);
  }

  String? _validarTextoObrigatorio(String? valor) {
    if (valor == null || valor.trim().isEmpty) {
      return 'Campo obrigatorio';
    }
    return null;
  }

  String? _validarData(String? valor) {
    if (_dataSelecionada == null) {
      return 'Campo obrigatorio';
    }

    return null;
  }

  Future<void> _selecionarData() async {
    final agora = DateTime.now();
    final dataBase = _dataSelecionada ?? agora;

    final data = await showDatePicker(
      context: context,
      initialDate: dataBase,
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );

    if (data == null) {
      return;
    }

    setState(() {
      _dataSelecionada = data;
      _dataController.text = formatarData(data);
    });
  }

  String? _validarNumero(String? valor) {
    if (valor == null || valor.trim().isEmpty) {
      return 'Campo obrigatorio';
    }

    final numero = double.tryParse(valor.replaceAll(',', '.'));
    if (numero == null) {
      return 'Informe um numero valido';
    }

    return null;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_isEdicao ? 'Editar Registro' : 'Novo Registro'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: _dataController,
                readOnly: true,
                onTap: _selecionarData,
                decoration: const InputDecoration(
                  labelText: 'Data do registro',
                  hintText: 'Toque para selecionar',
                  suffixIcon: Icon(Icons.calendar_today),
                ),
                validator: _validarData,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _pesoController,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                decoration: const InputDecoration(labelText: 'Peso (kg)'),
                validator: _validarNumero,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _gorduraController,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                decoration: const InputDecoration(
                  labelText: 'Percentual de gordura (%)',
                ),
                validator: _validarNumero,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _aguaController,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                decoration: const InputDecoration(
                  labelText: 'Agua consumida (L)',
                ),
                validator: _validarNumero,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _observacaoController,
                maxLines: 3,
                decoration: const InputDecoration(labelText: 'Observacao'),
                validator: _validarTextoObrigatorio,
              ),
              const SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _salvar,
                  child: Text(_isEdicao ? 'Salvar alteracoes' : 'Salvar'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
