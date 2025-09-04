part of 'movimentacao.dart';

class MovimentacaoAdapter extends TypeAdapter<Movimentacao> {
  @override
  final int typeId = 0;

  @override
  Movimentacao read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return Movimentacao(
      descricao: fields[0] as String,
      valor: fields[1] as double,
      entrada: fields[2] as bool,
      data: fields[3] as DateTime,
    );
  }

  @override
  void write(BinaryWriter writer, Movimentacao obj) {
    writer
      ..writeByte(4)
      ..writeByte(0)
      ..write(obj.descricao)
      ..writeByte(1)
      ..write(obj.valor)
      ..writeByte(2)
      ..write(obj.entrada)
      ..writeByte(3)
      ..write(obj.data);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is MovimentacaoAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
