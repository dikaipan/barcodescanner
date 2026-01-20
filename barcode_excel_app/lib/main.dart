import 'dart:io';
import 'package:flutter/material.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:csv/csv.dart';
import 'package:path_provider/path_provider.dart';
import 'package:intl/intl.dart';
import 'package:share_plus/share_plus.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Barcode to Excel',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  String? _selectedFile;
  List<String> _files = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadFiles();
  }

  Future<void> _loadFiles() async {
    setState(() => _isLoading = true);
    try {
      final directory = await getApplicationDocumentsDirectory();
      final List<FileSystemEntity> entities = directory.listSync();
      final List<String> csvFiles = entities
          .where((e) => e.path.endsWith('.csv'))
          .map((e) => e.path.split('/').last)
          .toList();

      setState(() {
        _files = csvFiles;
        if (_selectedFile == null && _files.isNotEmpty) {
          _selectedFile = _files.first;
        }
        _isLoading = false;
      });
    } catch (e) {
      debugPrint('Error loading files: $e');
      setState(() => _isLoading = false);
    }
  }

  Future<void> _createNewFile(String filename) async {
    if (!filename.endsWith('.csv')) {
      filename += '.csv';
    }

    try {
      final directory = await getApplicationDocumentsDirectory();
      final file = File('${directory.path}/$filename');

      // Initialize with headers
      List<List<dynamic>> headers = [
        ['Timestamp', 'Barcode', 'Quantity', 'Notes']
      ];
      String csvData = const ListToCsvConverter().convert(headers);
      await file.writeAsString(csvData);

      await _loadFiles();
      setState(() {
        _selectedFile = filename;
      });

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Created $filename')),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error creating file: $e')),
        );
      }
    }
  }

  Future<void> _showCreateFileDialog() async {
    final TextEditingController controller = TextEditingController();
    return showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('New Excel/CSV File'),
        content: TextField(
          controller: controller,
          decoration: const InputDecoration(
            labelText: 'Filename',
            hintText: 'e.g., Inventory_Oct',
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () {
              if (controller.text.isNotEmpty) {
                _createNewFile(controller.text);
                Navigator.pop(context);
              }
            },
            child: const Text('Create'),
          ),
        ],
      ),
    );
  }

  Future<void> _shareFile() async {
    if (_selectedFile == null) return;

    try {
      final directory = await getApplicationDocumentsDirectory();
      final path = '${directory.path}/$_selectedFile';
      await Share.shareXFiles([XFile(path)], text: 'Here is the scanned data.');
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error sharing file: $e')),
        );
      }
    }
  }

  Future<void> _deleteFile(String filename) async {
      try {
        final directory = await getApplicationDocumentsDirectory();
        final file = File('${directory.path}/$filename');
        if (await file.exists()) {
          await file.delete();
          await _loadFiles();
           if (_selectedFile == filename) {
             setState(() {
               _selectedFile = _files.isNotEmpty ? _files.first : null;
             });
           }
        }
      } catch (e) {
        // Handle error
      }
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Barcode Scanner'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Column(
                        children: [
                          const Text(
                            'Active File',
                            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                          ),
                          const SizedBox(height: 8),
                          DropdownButton<String>(
                            value: _selectedFile,
                            hint: const Text('Select a file'),
                            isExpanded: true,
                            items: _files.map((String file) {
                              return DropdownMenuItem<String>(
                                value: file,
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(file),
                                  ],
                                ),
                              );
                            }).toList(),
                            onChanged: (String? newValue) {
                              setState(() {
                                _selectedFile = newValue;
                              });
                            },
                          ),
                          const SizedBox(height: 8),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              ElevatedButton.icon(
                                onPressed: _showCreateFileDialog,
                                icon: const Icon(Icons.add),
                                label: const Text('New File'),
                              ),
                              ElevatedButton.icon(
                                onPressed: _selectedFile != null ? _shareFile : null,
                                icon: const Icon(Icons.share),
                                label: const Text('Export'),
                              ),
                            ],
                          ),
                           if (_selectedFile != null)
                              TextButton.icon(
                                onPressed: () {
                                   showDialog(context: context, builder: (ctx) => AlertDialog(
                                     title: const Text("Confirm Delete"),
                                     content: Text("Delete $_selectedFile?"),
                                     actions: [
                                       TextButton(onPressed: () => Navigator.pop(ctx), child: const Text("Cancel")),
                                       TextButton(onPressed: () {
                                         _deleteFile(_selectedFile!);
                                         Navigator.pop(ctx);
                                       }, child: Text("Delete", style: TextStyle(color: Theme.of(context).colorScheme.error)))
                                     ],
                                   ));
                                },
                                icon: Icon(Icons.delete, size: 20, color: Theme.of(context).colorScheme.error),
                                label: Text("Delete File", style: TextStyle(color: Theme.of(context).colorScheme.error)),
                              )
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                  if (_selectedFile == null)
                    const Expanded(
                      child: Center(
                        child: Text(
                          'Please create or select a file to start scanning.',
                          style: TextStyle(color: Colors.grey),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    )
                  else ...[
                    Expanded(
                      child: Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Icon(Icons.qr_code_scanner, size: 100, color: Colors.blue),
                            const SizedBox(height: 24),
                            FilledButton.icon(
                              onPressed: () async {
                                final result = await Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => const ScannerScreen(),
                                  ),
                                );

                                if (result != null && result is String) {
                                  if (context.mounted) {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) => EntryFormScreen(
                                          barcode: result,
                                          filename: _selectedFile!,
                                        ),
                                      ),
                                    );
                                  }
                                }
                              },
                              icon: const Icon(Icons.camera_alt),
                              label: const Text('START SCAN', style: TextStyle(fontSize: 20)),
                              style: FilledButton.styleFrom(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 48,
                                  vertical: 24,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ),
    );
  }
}

class ScannerScreen extends StatefulWidget {
  const ScannerScreen({super.key});

  @override
  State<ScannerScreen> createState() => _ScannerScreenState();
}

class _ScannerScreenState extends State<ScannerScreen> {
  bool _isScanned = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Scan Code')),
      body: MobileScanner(
        onDetect: (capture) {
          if (_isScanned) return;

          final List<Barcode> barcodes = capture.barcodes;
          if (barcodes.isNotEmpty) {
             final code = barcodes.first.rawValue;
             if (code != null) {
               setState(() => _isScanned = true);
               Navigator.pop(context, code);
             }
          }
        },
      ),
    );
  }
}

class EntryFormScreen extends StatefulWidget {
  final String barcode;
  final String filename;

  const EntryFormScreen({
    super.key,
    required this.barcode,
    required this.filename,
  });

  @override
  State<EntryFormScreen> createState() => _EntryFormScreenState();
}

class _EntryFormScreenState extends State<EntryFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final _qtyController = TextEditingController(text: '1');
  final _notesController = TextEditingController();
  bool _isSaving = false;

  Future<void> _saveData() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isSaving = true);

    try {
      final directory = await getApplicationDocumentsDirectory();
      final file = File('${directory.path}/${widget.filename}');

      final timestamp = DateFormat('yyyy-MM-dd HH:mm:ss').format(DateTime.now());

      List<List<dynamic>> row = [
        [timestamp, widget.barcode, _qtyController.text, _notesController.text]
      ];

      String csvRow = const ListToCsvConverter().convert(row);
      // Append requires reading manually or using mode append if platform supports,
      // but writeAsString with mode: FileMode.append is standard in Dart
      await file.writeAsString('$csvRow\r\n', mode: FileMode.append);

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Saved successfully!')),
        );
        // Pop back to home to scan again
        Navigator.pop(context);
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error saving: $e')),
        );
      }
    } finally {
      if (mounted) {
        setState(() => _isSaving = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Entry Details')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Barcode', style: TextStyle(color: Colors.grey)),
              Text(
                widget.barcode,
                style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 24),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start, // Align top in case of error text
                children: [
                  IconButton.filledTonal(
                    onPressed: () {
                      int current = int.tryParse(_qtyController.text) ?? 0;
                      if (current > 1) {
                        _qtyController.text = (current - 1).toString();
                      }
                    },
                    icon: const Icon(Icons.remove),
                    tooltip: 'Decrease quantity',
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: TextFormField(
                      controller: _qtyController,
                      decoration: const InputDecoration(
                        labelText: 'Quantity',
                        border: OutlineInputBorder(),
                        prefixIcon: Icon(Icons.numbers),
                      ),
                      keyboardType: TextInputType.number,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter quantity';
                        }
                        return null;
                      },
                    ),
                  ),
                  const SizedBox(width: 8),
                  IconButton.filledTonal(
                    onPressed: () {
                      int current = int.tryParse(_qtyController.text) ?? 0;
                      _qtyController.text = (current + 1).toString();
                    },
                    icon: const Icon(Icons.add),
                    tooltip: 'Increase quantity',
                  ),
                ],
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _notesController,
                decoration: const InputDecoration(
                  labelText: 'Notes',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.note),
                ),
                maxLines: 3,
              ),
              const SizedBox(height: 32),
              SizedBox(
                width: double.infinity,
                height: 50,
                child: FilledButton(
                  onPressed: _isSaving ? null : _saveData,
                  child: _isSaving
                      ? const CircularProgressIndicator(color: Colors.white)
                      : const Text('SAVE TO EXCEL', style: TextStyle(fontSize: 16)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
