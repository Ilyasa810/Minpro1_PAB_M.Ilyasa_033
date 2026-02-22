import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:uuid/uuid.dart';
import '../../models/team.dart';
import '../../providers/team_provider.dart';

class TeamFormPage extends StatefulWidget {
  final Team? team;

  const TeamFormPage({super.key, this.team});

  @override
  State<TeamFormPage> createState() => _TeamFormPageState();
}

class _TeamFormPageState extends State<TeamFormPage> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _nameController;
  late TextEditingController _stadiumController;
  late TextEditingController _favoritePlayerController;

  bool get isEditing => widget.team != null;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.team?.name ?? '');
    _stadiumController = TextEditingController(text: widget.team?.stadium ?? '');
    _favoritePlayerController = TextEditingController(text: widget.team?.favoritePlayer ?? '');
  }

  @override
  void dispose() {
    _nameController.dispose();
    _stadiumController.dispose();
    _favoritePlayerController.dispose();
    super.dispose();
  }

  void _saveTeam() {
    if (_formKey.currentState!.validate()) {
      final provider = context.read<TeamProvider>();

      if (isEditing) {
        final updatedTeam = widget.team!.copyWith(
          name: _nameController.text,
          stadium: _stadiumController.text,
          favoritePlayer: _favoritePlayerController.text,
        );
        provider.updateTeam(updatedTeam);
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Tim berhasil diperbarui')),
        );
      } else {
        final newTeam = Team(
          id: const Uuid().v4(),
          name: _nameController.text,
          stadium: _stadiumController.text,
          favoritePlayer: _favoritePlayerController.text,
        );
        provider.addTeam(newTeam);
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Tim berhasil ditambahkan')),
        );
      }

      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(isEditing ? 'Edit Tim' : 'Tambah Tim'),
        backgroundColor: const Color.fromARGB(255, 0, 0, 0),
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              TextFormField(
                controller: _nameController,
                decoration: const InputDecoration(
                  labelText: 'Nama Tim',
                  hintText: 'Masukkan nama tim',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.sports_soccer),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Nama tim tidak boleh kosong';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _stadiumController,
                decoration: const InputDecoration(
                  labelText: 'Stadion',
                  hintText: 'Masukkan nama stadion',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.stadium),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Stadion tidak boleh kosong';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _favoritePlayerController,
                decoration: const InputDecoration(
                  labelText: 'Pemain Favorit',
                  hintText: 'Masukkan nama pemain favorit',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.person),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Pemain favorit tidak boleh kosong';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: _saveTeam,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color.fromARGB(255, 0, 0, 0),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
                child: Text(
                  isEditing ? 'Simpan Perubahan' : 'Tambah Tim',
                  style: const TextStyle(fontSize: 16),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
