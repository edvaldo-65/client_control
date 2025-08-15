import 'package:client_control/models/client_type.dart';
import 'package:flutter/material.dart';



class Types with ChangeNotifier {
  final List<ClientType> types;

  Types({required this.types});

  void addType(ClientType type) {
    types.add(type);
    notifyListeners();
  }

  void removeType(ClientType type) {
    types.remove(type);
    notifyListeners();
  }
}
