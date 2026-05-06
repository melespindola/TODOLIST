import 'package:flutter/material.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'To Do MinimaList',
      //identidade visual
      theme: ThemeData(
        useMaterial3: true,

        //esquema de cores
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color.fromARGB(255, 226, 153, 186),
          brightness: Brightness.light,
          ),

          appBarTheme: const AppBarTheme(
            centerTitle: false,
            elevation: 0,
            backgroundColor: Color.fromARGB(255, 218, 149, 196),
            foregroundColor: Colors.white,
            titleTextStyle: TextStyle(
              fontFamily: 'Helvetica',
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          cardTheme: CardThemeData(
            elevation: 2,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
          ),
          margin: const EdgeInsets.symmetric(
            horizontal: 16, 
            vertical: 6,
            ),
            ),
      ),

      
      home: TarefaScreen(),
        );
  }
}

//poo
class Tarefa{
  final String id;
  String titulo;
  bool concluida;

  Tarefa({
    required this.id, 
    required this.titulo,
    this.concluida = false,
    });
} //TAREFA

class TarefaScreen extends StatefulWidget{
  const TarefaScreen({super.key});
  @override 
  State<TarefaScreen> createState() => _TarefaScreen();
}

class _TarefaScreen extends State<TarefaScreen> {
  
final List<Tarefa> _tarefa = [
  Tarefa(id: '1', titulo: 'Comprar pão, leite e ovo'),
  Tarefa(id: '2', titulo: 'Responder e-mails do trabalho', concluida:true),
  Tarefa(id: '3', titulo: 'Academia às 18h'),  
];

final TextEditingController _controller = TextEditingController();

//um painel que aparece em cima da tela principal
void _abrirBottomSheet(){
  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
    ),
    builder: (context) {
      return Padding(
        padding: EdgeInsets.only(
          left: 24,
          right: 24,
          top: 24,
          bottom: MediaQuery.of(context).viewInsets.bottom + 24,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Center(
              child: Container(
                width: 40,
                height: 4,
                margin: EdgeInsets.only(bottom: 20),
                decoration: BoxDecoration(
                  color: Colors.grey,
                  borderRadius: BorderRadius.circular(2)
                ),
              ),
            ),
            Text(
              'Nova tarefa',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Color.fromARGB(255, 195, 154, 173),
              ),
            ),
            SizedBox(height: 16,),
            TextField(
              controller: _controller,
              autofocus: true,
              textCapitalization: TextCapitalization.sentences,
              decoration: InputDecoration(
                  hintText: 'O que precisa ser feito?',
                  filled: true,
                  fillColor: Color.fromARGB(255, 222, 178, 178),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide.none,
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide(
                      color: Color.fromARGB(255, 243, 166, 224),
                      width: 2,
                      ),
                  ),
              ),
              onSubmitted: (_) => _adicionarTarefa(),
            ),
            SizedBox(height: 16,),
            ElevatedButton(
              onPressed: _adicionarTarefa,
              style: ElevatedButton.styleFrom(
                backgroundColor: Color.fromARGB(255, 215, 153, 198),
                foregroundColor: Colors.white,
                padding: EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: const Text(
                'Adicionar',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
            ),
          ]

        ),
      );
    }
    );
}//metodo que adiciona tarefa
void _adicionarTarefa(){
  final texto = _controller.text.trim();
  if(texto.isEmpty) return;

  setState(() {
    //.add metodo de lista para adicionar elementos
    _tarefa.add(Tarefa(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      titulo: texto
      
       ));
  });
  _controller.clear();
  Navigator.pop(context);
}

void _alternarStatus(String id){
  setState(() {
    final tarefa = _tarefa.firstWhere((t) => t.id == id);
    tarefa.concluida = !tarefa.concluida;
  });
}

void _deletarTarefa(String id) {
  final index = _tarefa.indexWhere((t) => t.id == id);
  final tarefaRemovida = _tarefa[index];

  setState(() => _tarefa.removeAt(index));

}

//TODA CLASSE QUE TENHA UM STATELESS OU STATEFUL WIDGET PRECISA TER UM WIDGET BUILD(BUILDCONTEXT CONTEXT)
//A ESTRUTURA VISIVEL DA NOSSA PAGINA
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      //POR AQUI PODEMOS DEFINIR ALGUMA CARACTERISTICAS, COMO: COR DO FUNDO DO APP, TAMANHO DA FONTE
      backgroundColor: const Color(0xFFF5F5F5),

      //QUASE TODOS OS ELEMENTOS
      //APPBAR - FUNCIONA COMO UM HEADER
      appBar: AppBar(
        title: Text('2Do MinimaList'),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: Center(
              child: Text(
                '${_tarefa.where((t)=> !t.concluida).length} pendentes',
                style: const TextStyle(
                  color: Colors.white70,
                  fontSize: 13,
                   ),
                ),
                ),
                ),
        ],
      ),
      body: ListView.builder(
        //atributos
        padding: const EdgeInsets.only(top: 12, bottom: 80),
        itemCount: _tarefa.length,
        itemBuilder: (context, index) {
          final tarefa = _tarefa[index];
          //AQUI SE ENCONTRA O METODO PARA GESTICULAR E O CELULAR ENTENDER AS COISAS
          return Dismissible(
            key: UniqueKey(),
            direction: DismissDirection.endToStart,
            
            onDismissed: (_) => _deletarTarefa(tarefa.id),
            child: Card(
              child: GestureDetector(
            child: ListTile(
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 16, vertical: 8,
              ),
              leading: Checkbox(
                value: tarefa.concluida,
                activeColor: const Color.fromARGB(255, 228, 170, 216),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(4),
                ),
                onChanged: (_) => _alternarStatus(tarefa.id),
              ),
              title: Text(
                tarefa.titulo,
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w500,
                  decoration: tarefa.concluida ? TextDecoration.lineThrough : TextDecoration.none,
                  color: tarefa.concluida ? Colors.grey : const Color (0xFF2D2D2D),

                ),
              ),
              subtitle: Text(
                tarefa.concluida ? 'Concluida' : 'Pendente',
                style: TextStyle(
                  fontSize: 12,
                  color: tarefa.concluida ? const Color.fromARGB(255, 184, 132, 167) : Colors.grey,
                ),

              ),
            ),
              ),
          ),  
          );
          
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _abrirBottomSheet,
        backgroundColor: const Color.fromARGB(255, 205, 141, 178),
        foregroundColor: Colors.white,
        icon: const Icon(Icons.add),
        label: const Text('Nova tarefa'),
      ),
    );


  } 

}


