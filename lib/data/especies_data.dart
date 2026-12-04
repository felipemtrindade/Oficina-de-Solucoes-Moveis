import 'package:cerradovivo/models/especie.dart';

const List<Especie> especiesCerrado = [
  Especie(
    nome: 'Lobo-guará',
    nomeCientifico: 'Chrysocyon brachyurus',
    tipo: TipoEspecie.fauna,
    status: 'VU',
    descricao:
        'O lobo-guará é o maior canídeo da América do Sul e é conhecido por suas pernas longas e pelagem avermelhada. Ele desempenha um papel importante na dispersão de sementes e no equilíbrio ecológico do Cerrado.',
  ),
  Especie(
    nome: 'Arara-azul',
    nomeCientifico: 'Anodorhynchus hyacinthinus',
    tipo: TipoEspecie.fauna,
    status: 'EN',
    descricao:
        'A arara-azul é uma das maiores espécies de araras e é conhecida por sua plumagem azul vibrante. Ela é encontrada em áreas de cerrado e florestas tropicais, e sua população está ameaçada devido à perda de habitat e ao tráfico de animais.',
  ),
  Especie(
    nome: 'Pequi',
    nomeCientifico: 'Caryocar brasiliense',
    tipo: TipoEspecie.flora,
    status: 'LC',
    descricao:
        'O pequi é uma árvore nativa do Cerrado, conhecida por seus frutos ricos em óleo e sabor característico. Ele desempenha um papel importante na alimentação de diversas espécies de animais e é amplamente utilizado na culinária regional.',
  )
];