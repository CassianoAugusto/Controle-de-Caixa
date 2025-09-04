import 'package:hive/hive.dart';
part 'movimentacao.g.dart';

@HiveType(typeId: 0)
class Movimentacao extends HiveObject {
  @HiveField(0)
  String descricao;

  @HiveField(1)
  double valor;

  @HiveField(2)
  bool entrada;

  @HiveField(3)
  DateTime data;

  Movimentacao({
    required this.descricao,
    required this.valor,
    required this.entrada,
    required this.data,
  });
}
