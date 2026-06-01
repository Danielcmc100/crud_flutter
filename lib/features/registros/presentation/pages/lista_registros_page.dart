import 'package:crud_flutter/core/utils/date_formatters.dart';
import 'package:crud_flutter/features/registros/model/registro_avaliacao.dart';
import 'package:crud_flutter/features/registros/presentation/pages/form_registro_page.dart';
import 'package:crud_flutter/features/registros/presentation/widgets/registro_tile.dart';
import 'package:flutter/material.dart';

class ListaRegistrosPage extends StatefulWidget {
  const ListaRegistrosPage({super.key});

  @override
  State<ListaRegistrosPage> createState() => _ListaRegistrosPageState();
}

class _ListaRegistrosPageState extends State<ListaRegistrosPage> {
  final List<RegistroAvaliacao> _registros = [];

  Future<void> _incluirRegistro() async {
    final novoRegistro = await Navigator.of(context).push<RegistroAvaliacao>(
      MaterialPageRoute(builder: (_) => const FormRegistroPage()),
    );

    if (novoRegistro == null) {
      return;
    }

    setState(() {
      _registros.add(novoRegistro);
    });
  }

  Future<void> _editarRegistro(int index) async {
    final registroEditado = await Navigator.of(context).push<RegistroAvaliacao>(
      MaterialPageRoute(
        builder: (_) => FormRegistroPage(registroInicial: _registros[index]),
      ),
    );

    if (registroEditado == null) {
      return;
    }

    setState(() {
      _registros[index] = registroEditado;
    });
  }

  void _excluirRegistro(int index) {
    final registro = _registros[index];

    setState(() {
      _registros.removeAt(index);
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Registro de ${formatarData(registro.dataRegistro)} excluido.',
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Registros de Avaliação')),
      body: _registros.isEmpty
          ? const Center(child: Text('Nenhum registro cadastrado.'))
          : ListView.builder(
              itemCount: _registros.length,
              itemBuilder: (context, index) {
                final registro = _registros[index];
                return RegistroTile(
                  registro: registro,
                  onEditar: () => _editarRegistro(index),
                  onExcluir: () => _excluirRegistro(index),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: _incluirRegistro,
        tooltip: 'Adicionar',
        child: const Icon(Icons.add),
      ),
    );
  }
}
