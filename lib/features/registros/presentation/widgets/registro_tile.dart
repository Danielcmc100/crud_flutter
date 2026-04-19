import 'package:crud_flutter/core/utils/date_formatters.dart';
import 'package:crud_flutter/features/registros/model/registro_avaliacao.dart';
import 'package:flutter/material.dart';

class RegistroTile extends StatelessWidget {
  const RegistroTile({
    required this.registro,
    required this.onEditar,
    required this.onExcluir,
    super.key,
  });

  final RegistroAvaliacao registro;
  final VoidCallback onEditar;
  final VoidCallback onExcluir;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text(
        '${formatarData(registro.dataRegistro)} - ${registro.peso} kg',
      ),
      subtitle: Text(
        'Gordura: ${registro.percentualGordura}% | Agua: ${registro.aguaConsumida}L',
      ),
      onTap: onEditar,
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          IconButton(
            tooltip: 'Editar',
            icon: const Icon(Icons.edit),
            onPressed: onEditar,
          ),
          IconButton(
            tooltip: 'Excluir',
            icon: const Icon(Icons.delete),
            onPressed: onExcluir,
          ),
        ],
      ),
    );
  }
}
