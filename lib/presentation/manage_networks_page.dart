import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ManageNetworksPage extends StatefulWidget {
  @override
  _ManageNetworksPageState createState() => _ManageNetworksPageState();
}

class _ManageNetworksPageState extends State<ManageNetworksPage> {
  final _nameController = TextEditingController();
  final _rpcController = TextEditingController();
  final _chainIdController = TextEditingController();
  final _symbolController = TextEditingController();

  List<Map<String, String>> _networks = [];

  @override
  void initState() {
    super.initState();
    _loadNetworks();
  }

  _loadNetworks() async {
    final prefs = await SharedPreferences.getInstance();
    final data = prefs.getStringList("custom_networks") ?? [];
    setState(() {
      _networks = data.map((e) => Map<String, String>.from(Uri.splitQueryString(Uri.parse(e).query))).toList();
    });
  }

  _saveNetwork() async {
    if (_nameController.text.isEmpty || _rpcController.text.isEmpty) return;
    final prefs = await SharedPreferences.getInstance();
    _networks.add({
      "name": _nameController.text,
      "rpc": _rpcController.text,
      "chainId": _chainIdController.text,
      "symbol": _symbolController.text,
    });
    final encoded = _networks.map((e) => Uri(queryParameters: e).toString()).toList();
    await prefs.setStringList("custom_networks", encoded);
    _loadNetworks();
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF1A1B2F),
      appBar: AppBar(title: Text("Manage Networks"), backgroundColor: Color(0xFF6E4B9E)),
      body: ListView(
        children: [
          ..._networks.map((net) => ListTile(
            title: Text(net["name"] ?? "", style: TextStyle(color: Colors.white)),
            subtitle: Text(net["rpc"] ?? "", style: TextStyle(color: Colors.grey)),
          )),
          ListTile(
            leading: Icon(Icons.add, color: Colors.amber),
            title: Text("Add Custom RPC", style: TextStyle(color: Colors.amber)),
            onTap: _showAddDialog,
          )
        ],
      ),
    );
  }

  _showAddDialog() {
    showDialog(context: context, builder: (_) => AlertDialog(
      title: Text("Add Custom RPC"),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(controller: _nameController, decoration: InputDecoration(labelText: "Network Name")),
            TextField(controller: _rpcController, decoration: InputDecoration(labelText: "RPC URL")),
            TextField(controller: _chainIdController, decoration: InputDecoration(labelText: "Chain ID")),
            TextField(controller: _symbolController, decoration: InputDecoration(labelText: "Symbol")),
          ],
        ),
      ),
      actions: [
        TextButton(onPressed: _saveNetwork, child: Text("Save"))
      ],
    ));
  }
}
