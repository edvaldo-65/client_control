// import 'package:flutter/material.dart';
// import 'client.dart';
//
// class Clients extends ChangeNotifier {
//   // Tornar a lista interna privada para encapsulamento
//   final List<Client>? _clients;
//
//   // Construtor: permite inicializar com uma lista opcional
//   Clients({List<Client>? initialClients}) : _clients = initialClients ?? [];
//
//   // Getter público para acessar a lista
//   // de forma segura (não modificável diretamente de fora)
//   List<Client> get clients => List.unmodifiable(_clients ?? []);
//
//   void addClient(Client client) {
//     _clients?.add(client);
//     notifyListeners(); // ESSENCIAL: Notifica os ouvintes sobre a mudança
//   }
//
//   void removeClient(Client client) {
//     _clients?.remove(client);
//     notifyListeners();
//   }
//
//   void removeClientAt(int index) {
//     if (_clients != null && index >= 0 && index < _clients.length) {
//       _clients?.removeAt(index);
//       notifyListeners(); // ESSENCIAL
//     }
//   }
//
//   void updateClient(Client client) {
//     final index = _clients?.indexOf(client);
//     if (index != null && index >= 0) {
//       _clients?[index] = client;
//       notifyListeners();
//     }
//   }
//
//   void clearClients() {
//     _clients?.clear();
//     notifyListeners();
//   }
//
// // Outra forma de atualizar, se você tiver o ID e o Client tiver um ID único
// // void updateClientById(String id, Client updatedClientData) {
// //   final int index = _clients.indexWhere((client) => client.id == id); // Supondo que Client tem um 'id'
// //   if (index != -1) {
// //     _clients[index] = updatedClientData; // Ou mesclar dados se necessário
// //     notifyListeners();
// //   }
// // }
//
//
// }
import 'package:flutter/material.dart';

import 'client.dart';

class Clients with ChangeNotifier {
  final List<Client> _clients;

  Clients({required List<Client> clients}) : _clients = clients;

  List<Client> get clients => _clients;

  void addClient(Client client) {
    _clients.add(client);
    notifyListeners();
  }

  void removeClientAt(int index) {
    _clients.removeAt(index);
    notifyListeners();
  }
}

// class Clients extends ChangeNotifier {
// //   final List<Client> clients;
// //
// //   Clients({
// //     required this.clients,
// // });
  // List<Client> get clients => List.unmodifiable(_clients);
  // void add(Client client) {
  //   _clients.add(client);
  //   notifyListeners();
  // }
  // void removeClient(Client client) {
  //   _clients.remove(client);
  //   notifyListeners();
  // }
// }

