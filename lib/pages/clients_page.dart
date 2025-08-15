
import 'package:client_control/models/client_type.dart';
import 'package:client_control/models/client.dart';
import 'package:client_control/models/clients.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../components/hamburger_menu.dart';
import '../models/types.dart';

class ClientsPage extends StatefulWidget {
  const ClientsPage({super.key, required this.title});
  final String title;

  @override
  State<ClientsPage> createState() => _ClientsPageState();
}

class _ClientsPageState extends State<ClientsPage> {
  // A lista de 'types' pode permanecer aqui se for específica desta página
  // ou ser movida para um local mais global se usada em outros lugares.
  // List<ClientType> types = [
  //   ClientType(name: 'Platinum', icon: Icons.credit_card),
  //   ClientType(name: 'Golden', icon: Icons.card_membership),
  //   ClientType(name: 'Titanium', icon: Icons.credit_score),
  //   ClientType(name: 'Diamond', icon: Icons.diamond),
  // ];

  @override
  Widget build(BuildContext context) {
    // Não é mais necessário um Consumer envolvendo o Scaffold inteiro se ele não mudar.
    // Vamos usar context.watch ou Provider.of onde os dados são realmente necessários
    // ou Consumer apenas em volta da ListView.
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title),
      ),
      drawer: const HamburgerMenu(),
      body:Consumer<Clients>(// Consumer é ótimo para reconstruir apenas
        // a parte da UI que depende dos dados
          builder: (BuildContext context, Clients list, Widget? child) {
            if (list.clients.isEmpty) {
              return const Center(
                child: Text('"Nenhum cliente cadastrado.'
                    '\nClique no botão abaixo para \n'
                    'adicionar um novo  cliente."',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 16,
                    color: Colors.indigo,
                fontWeight: FontWeight.w500),
                ),
              );
            }
            return ListView.builder(
              itemCount: list.clients.length,
              itemBuilder: (context, index) {
                return Dismissible(
                  key: UniqueKey(),
                  background: Container(color: Colors.red),
                  child: ListTile(
                    leading: Icon(list.clients[index].type.icon),
                    title: Text('${list.clients[index].name} (${list.clients[index].type.name})'),
                    iconColor: Colors.indigo,
                  ),
                  onDismissed: (direction) {
                    // setState(() {});
                      list.removeClientAt(index);
                  },
                );
              },
            );
          }
      ),

      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.indigo,
        onPressed: (){createType(context);},
        tooltip: 'Add Tipo',
        child: const Icon(Icons.add,
          color: Colors.white,
          size: 35,
          semanticLabel: 'Adicionar cliente',
        ),
      ),
    );
  }

  void createType(context) {
    TextEditingController nomeInput = TextEditingController();
    TextEditingController emailInput = TextEditingController();
    Types listTypes = Provider.of<Types>(context, listen: false);
    ClientType dropdownValue = listTypes.types[0];

    showDialog(
        context: context,
        builder: (BuildContext context) {
          return AlertDialog(
            scrollable: true,
            title: const Text('Cadastrar cliente'),
            content: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Form(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    TextFormField(
                      controller: nomeInput,
                      decoration: const InputDecoration(
                        labelText: 'Nome',
                        icon: Icon(Icons.account_box),
                      ),
                    ),
                    const Padding(padding: EdgeInsets.all(5)),
                    TextFormField(
                      controller: emailInput,
                      decoration: const InputDecoration(
                        labelText: 'Email',
                        icon: Icon(Icons.email),
                      ),
                    ),
                    const Padding(padding: EdgeInsets.all(5)),
                    StatefulBuilder(builder: (BuildContext context, StateSetter setState) {
                      return DropdownButton(
                        isExpanded: true,
                        value: dropdownValue,
                        icon: const Icon(Icons.arrow_downward),
                        style: const TextStyle(color: Colors.deepPurple),
                        underline: Container(
                          height: 2,
                          color: Colors.indigo,
                        ),
                        onChanged: (newValue) {
                          setState(() {
                            dropdownValue = newValue as ClientType;
                          });
                        },
                        items: listTypes.types.map((ClientType type) {
                          return DropdownMenuItem<ClientType>(
                            value: type,
                            child: Text(type.name),
                          );
                        }).toList(),
                      );
                    }),
                  ],
                ),
              ),
            ),
            actions: [
              Consumer <Clients>(
                builder: (BuildContext context, Clients list, Widget? child){
                  return TextButton(
                      child: const Text("Salvar"),
                      onPressed: () async {
                        // setState(() {
                        // list.clients.add(Client(name: nomeInput.text, email: emailInput.text, type: dropdownValue));
                        list.addClient(Client(name: nomeInput.text, email: emailInput.text, type: dropdownValue));

                        Navigator.pop(context);
                        // });
                      }
                  );
                },
              ),

              TextButton(
                  child: const Text("Cancelar"),
                  onPressed: () {
                    Navigator.pop(context);
                  }
              ),
            ],
          );
        }
    );
  }
}

// // Em: pages/clients_page.dart
// import 'package:client_control/models/client_type.dart';
// import 'package:client_control/models/client.dart';
// import 'package:client_control/models/clients.dart';
// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
//
// import '../components/hamburger_menu.dart'; // Mantenha este import correto
//
// class ClientsPage extends StatefulWidget { // Pode ser um StatelessWidget se não houver mais estado local aqui
//   const ClientsPage({Key? key, required this.title}) : super(key: key);
//   final String title;
//
//   @override
//   State<ClientsPage> createState() => _ClientsPageState();
// }
//
// class _ClientsPageState extends State<ClientsPage> {
//   // A lista de 'types' pode permanecer aqui se for específica desta página
//   // ou ser movida para um local mais global se usada em outros lugares.
//   final List<ClientType> types = [
//     ClientType(name: 'Platinum', icon: Icons.credit_card),
//     ClientType(name: 'Golden', icon: Icons.card_membership),
//     ClientType(name: 'Titanium', icon: Icons.credit_score),
//     ClientType(name: 'Diamond', icon: Icons.diamond),
//   ];
//
//   @override
//   Widget build(BuildContext context) {
//     // Não é mais necessário um Consumer envolvendo o Scaffold inteiro se ele não mudar.
//     // Vamos usar context.watch ou Provider.of onde os dados são realmente necessários
//     // ou Consumer apenas em volta da ListView.
//
//     return Scaffold(
//       appBar: AppBar(
//         title: Text(widget.title),
//       ),
//       drawer: const HamburgerMenu(),
//       body: Consumer<Clients>( // Consumer é ótimo para reconstruir apenas a parte da UI que depende dos dados
//         builder: (BuildContext context, Clients clientsProvider, Widget? child) {
//           if (clientsProvider.clients.isEmpty) {
//             return const Center(
//               child: Text(
//                 'Nenhum cliente cadastrado.\nToque em "+" para adicionar.',
//                 textAlign: TextAlign.center,
//                 style: TextStyle(fontSize: 16),
//               ),
//             );
//           }
//           return ListView.builder(
//             itemCount: clientsProvider.clients.length,
//             itemBuilder: (context, index) {
//               final client = clientsProvider.clients[index]; // Pega o cliente uma vez
//               return Dismissible(
//                 key: ValueKey(client.name + client.email), // Use uma chave mais estável, ex: client.id se tiver
//                 background: Container(
//                   color: Colors.red,
//                   alignment: Alignment.centerRight,
//                   padding: const EdgeInsets.symmetric(horizontal: 20.0),
//                   child: const Icon(Icons.delete_forever, color: Colors.white),
//                 ),
//                 direction: DismissDirection.endToStart, // Só permite deslizar da direita para a esquerda
//                 confirmDismiss: (direction) async { // Opcional: Adicionar diálogo de confirmação
//                   return await showDialog<bool>(
//                     context: context,
//                     builder: (BuildContext dialogContext) {
//                       return AlertDialog(
//                         title: const Text('Confirmar Exclusão'),
//                         content: Text('Tem certeza que deseja excluir "${client.name}"?'),
//                         actions: <Widget>[
//                           TextButton(
//                             onPressed: () => Navigator.of(dialogContext).pop(false), // Não exclui
//                             child: const Text('Cancelar'),
//                           ),
//                           TextButton(
//                             onPressed: () => Navigator.of(dialogContext).pop(true), // Exclui
//                             child: const Text('Excluir', style: TextStyle(color: Colors.red)),
//                           ),
//                         ],
//                       );
//                     },
//                   ) ?? false; // Retorna false se o diálogo for dispensado sem uma escolha
//                 },
//                 onDismissed: (direction) {
//                   // CHAMA O MÉTODO DO PROVIDER PARA REMOVER E NOTIFICAR
//                   clientsProvider.removeClientAt(index); // ou clientsProvider.removeClient(client);
//                   ScaffoldMessenger.of(context).showSnackBar(
//                     SnackBar(content: Text('${client.name} removido(a).')),
//                   );
//                 },
//                 child: ListTile(
//                   leading: Icon(client.type.icon),
//                   title: Text('${client.name} (${client.type.name})'),
//                   subtitle: Text(client.email), // Adicionando o email de volta se desejar
//                   iconColor: Colors.indigo,
//                   // onTap: () { /* Lógica para editar cliente, se houver */ },
//                 ),
//               );
//             },
//           );
//         },
//       ),
//       floatingActionButton: FloatingActionButton(
//         backgroundColor: Colors.indigo,
//         onPressed: () {
//           _mostrarDialogoCadastroCliente(context); // Chamada para o método do diálogo
//         },
//         tooltip: 'Adicionar Cliente',
//         child: const Icon(Icons.add),
//       ),
//     );
//   }
//
//   // Método para mostrar o diálogo de cadastro
//   void _mostrarDialogoCadastroCliente(BuildContext pageContext) { // pageContext para clareza
//     TextEditingController nomeInput = TextEditingController();
//     TextEditingController emailInput = TextEditingController();
//     ClientType? dropdownValue = types.isNotEmpty ? types[0] : null; // Lida com lista de types vazia
//
//     showDialog(
//       context: pageContext, // Usa o contexto da página
//       builder: (BuildContext dialogContext) { // Contexto específico do diálogo
//         return AlertDialog(
//           scrollable: true,
//           title: const Text('Cadastrar Cliente'),
//           content: Padding(
//             padding: const EdgeInsets.all(8.0),
//             child: Form(
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 mainAxisSize: MainAxisSize.min, // Para o AlertDialog não ocupar altura desnecessária
//                 children: <Widget>[
//                   TextFormField(
//                     controller: nomeInput,
//                     decoration: const InputDecoration(
//                       labelText: 'Nome',
//                       icon: Icon(Icons.account_box),
//                     ),
//                     validator: (value) => (value == null || value.isEmpty) ? 'Campo obrigatório' : null,
//                   ),
//                   const Padding(padding: EdgeInsets.all(5)),
//                   TextFormField(
//                     controller: emailInput,
//                     decoration: const InputDecoration(
//                       labelText: 'Email',
//                       icon: Icon(Icons.email),
//                     ),
//                     keyboardType: TextInputType.emailAddress,
//                     validator: (value) {
//                       if (value == null || value.isEmpty) return 'Campo obrigatório';
//                       if (!value.contains('@')) return 'Email inválido';
//                       return null;
//                     },
//                   ),
//                   const Padding(padding: EdgeInsets.all(5)),
//                   if (types.isNotEmpty) // Só mostra o Dropdown se houver tipos
//                     StatefulBuilder( // Necessário para atualizar o estado interno do Dropdown no AlertDialog
//                       builder: (BuildContext context, StateSetter setStateDialog) {
//                         return DropdownButtonFormField<ClientType>(
//                           decoration: const InputDecoration(
//                             labelText: 'Tipo de Cliente',
//                             icon: Icon(Icons.category),
//                           ),
//                           value: dropdownValue,
//                           icon: const Icon(Icons.arrow_downward),
//                           style: TextStyle(color: Theme.of(context).colorScheme.onSurface), // Usar cores do tema
//                           isExpanded: true,
//                           onChanged: (ClientType? newValue) {
//                             setStateDialog(() {
//                               dropdownValue = newValue;
//                             });
//                           },
//                           items: types.map<DropdownMenuItem<ClientType>>((ClientType type) {
//                             return DropdownMenuItem<ClientType>(
//                               value: type,
//                               child: Row(
//                                 children: [
//                                   Icon(type.icon, color: Colors.grey[700]), // Ícone no item do dropdown
//                                   const SizedBox(width: 8),
//                                   Text(type.name),
//                                 ],
//                               ),
//                             );
//                           }).toList(),
//                           validator: (value) => value == null ? 'Selecione um tipo' : null,
//                         );
//                       },
//                     )
//                   else
//                     const Text("Nenhum tipo de cliente configurado."),
//                 ],
//               ),
//             ),
//           ),
//           actions: [
//             TextButton(
//               child: const Text("Cancelar"),
//               onPressed: () {
//                 Navigator.of(dialogContext).pop();
//               },
//             ),
//             TextButton(
//               child: const Text("Salvar"),
//               onPressed: () {
//                 // Validação do formulário aqui se você adicionar um GlobalKey<FormState> ao Form
//                 if (nomeInput.text.isNotEmpty && emailInput.text.isNotEmpty && dropdownValue != null) {
//                   final novoCliente = Client(
//                     name: nomeInput.text,
//                     email: emailInput.text,
//                     type: dropdownValue!, // dropdownValue não será nulo aqui devido à condição
//                   );
//                   // USA Provider.of com listen:false OU context.read para chamar o método
//                   // Não precisamos reconstruir o diálogo, apenas o ClientsPage quando o provider notificar
//                   Provider.of<Clients>(pageContext, listen: false).addClient(novoCliente);
//                   Navigator.of(dialogContext).pop(); // Fecha o diálogo
//                 } else {
//                   // Opcional: Mostrar uma mensagem de erro se os campos não estiverem preenchidos
//                   ScaffoldMessenger.of(pageContext).showSnackBar(
//                     const SnackBar(content: Text('Por favor, preencha todos os campos obrigatórios.')),
//                   );
//                 }
//               },
//             ),
//           ],
//         );
//       },
//     );
//   }
// }

