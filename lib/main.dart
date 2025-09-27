import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:myapp/theme.dart';
import 'package:myapp/rundown.dart';
import 'package:myapp/template.dart'; // Import the new template file
import 'package:myapp/rundown_item.dart'; // Import the new rundown_item file

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => ThemeProvider()),
        ChangeNotifierProvider(create: (context) => ProjectProvider()),
        ChangeNotifierProvider(create: (context) => RundownProvider()),
        ChangeNotifierProvider(create: (context) => TemplateProvider()), // Add TemplateProvider
        ChangeNotifierProvider(create: (context) => RundownItemProvider()), // Add RundownItemProvider
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<ThemeProvider>(
      builder: (context, themeProvider, child) {
        return MaterialApp(
          title: 'Flutter SPX-GC Clone',
          theme: AppThemes.lightTheme,
          darkTheme: AppThemes.darkTheme,
          themeMode: themeProvider.themeMode,
          home: const MyHomePage(),
        );
      },
    );
  }
}

class Project {
  final String id;
  String name;

  Project({required this.id, required this.name});
}

class ProjectProvider with ChangeNotifier {
  final List<Project> _projects = [];

  List<Project> get projects => _projects;

  void addProject(Project project) {
    _projects.add(project);
    notifyListeners();
  }
}

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('SPX-GC Clone'),
        actions: [
          IconButton(
            icon: Icon(themeProvider.themeMode == ThemeMode.dark ? Icons.light_mode : Icons.dark_mode),
            onPressed: () => themeProvider.toggleTheme(),
            tooltip: 'Toggle Theme',
          ),
          IconButton(
            icon: const Icon(Icons.auto_mode),
            onPressed: () => themeProvider.setSystemTheme(),
            tooltip: 'Set System Theme',
          ),
        ],
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Text('Welcome to SPX-GC Clone!', style: Theme.of(context).textTheme.displayLarge),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                Navigator.push(context, MaterialPageRoute(builder: (context) => const ProjectScreen()));
              },
              child: const Text('Go to Projects'),
            ),
          ],
        ),
      ),
    );
  }
}

class ProjectScreen extends StatelessWidget {
  const ProjectScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Projects'),
      ),
      body: Consumer<ProjectProvider>(
        builder: (context, projectProvider, child) {
          return ListView.builder(
            itemCount: projectProvider.projects.length,
            itemBuilder: (context, index) {
              final project = projectProvider.projects[index];
              return ListTile(
                title: Text(project.name),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => RundownListScreen(project: project),
                    ),
                  );
                },
              );
            },
          );
        },\n      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          showDialog(
            context: context,
            builder: (context) => AddProjectDialog(),
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}

class AddProjectDialog extends StatefulWidget {
  const AddProjectDialog({super.key});

  @override
  State<AddProjectDialog> createState() => _AddProjectDialogState();
}

class _AddProjectDialogState extends State<AddProjectDialog> {
  final TextEditingController _projectNameController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Add New Project'),
      content: TextField(
        controller: _projectNameController,
        decoration: const InputDecoration(hintText: 'Project Name'),
      ),
      actions: [
        TextButton(
          onPressed: () {
            Navigator.pop(context);
          },
          child: const Text('Cancel'),
        ),
        ElevatedButton(
          onPressed: () {
            if (_projectNameController.text.isNotEmpty) {
              final newProject = Project(
                id: DateTime.now().millisecondsSinceEpoch.toString(),
                name: _projectNameController.text,
              );
              Provider.of<ProjectProvider>(context, listen: false).addProject(newProject);
              Navigator.pop(context);
            }
          },
          child: const Text('Add'),
        ),
      ],
    );
  }

  @override
  void dispose() {
    _projectNameController.dispose();
    super.dispose();
  }
}

class RundownListScreen extends StatelessWidget {
  final Project project;
  const RundownListScreen({super.key, required this.project});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Rundowns for ${project.name}'),
      ),
      body: Consumer<RundownProvider>(
        builder: (context, rundownProvider, child) {
          final projectRundowns = rundownProvider.getRundownsForProject(project.id);
          return ListView.builder(
            itemCount: projectRundowns.length,
            itemBuilder: (context, index) {
              final rundown = projectRundowns[index];
              return ListTile(
                title: Text(rundown.name),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => RundownItemScreen(rundown: rundown),
                    ),
                  );
                },
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          showDialog(
            context: context,
            builder: (context) => AddRundownDialog(projectId: project.id),
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}

class AddRundownDialog extends StatefulWidget {
  final String projectId;
  const AddRundownDialog({super.key, required this.projectId});

  @override
  State<AddRundownDialog> createState() => _AddRundownDialogState();
}

class _AddRundownDialogState extends State<AddRundownDialog> {
  final TextEditingController _rundownNameController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Add New Rundown'),
      content: TextField(
        controller: _rundownNameController,
        decoration: const InputDecoration(hintText: 'Rundown Name'),
      ),
      actions: [
        TextButton(
          onPressed: () {
            Navigator.pop(context);
          },
          child: const Text('Cancel'),
        ),
        ElevatedButton(
          onPressed: () {
            if (_rundownNameController.text.isNotEmpty) {
              final newRundown = Rundown(
                id: DateTime.now().millisecondsSinceEpoch.toString(),
                projectId: widget.projectId,
                name: _rundownNameController.text,
              );
              Provider.of<RundownProvider>(context, listen: false).addRundown(newRundown);
              Navigator.pop(context);
            }
          },
          child: const Text('Add'),
        ),
      ],
    );
  }

  @override
  void dispose() {
    _rundownNameController.dispose();
    super.dispose();
  }
}

// Placeholder for RundownItemScreen and related widgets - will be moved to separate files later
class RundownItemScreen extends StatelessWidget {
  final Rundown rundown;
  const RundownItemScreen({super.key, required this.rundown});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Items for ${rundown.name}'),
      ),
      body: Consumer<RundownItemProvider>(
        builder: (context, rundownItemProvider, child) {
          final rundownItems = rundownItemProvider.getRundownItemsForRundown(rundown.id);
          return ListView.builder(
            itemCount: rundownItems.length,
            itemBuilder: (context, index) {
              final item = rundownItems[index];
              final template = Provider.of<TemplateProvider>(context, listen: false).getTemplateById(item.templateDefinitionId);
              return ListTile(
                title: Text(template?.name ?? 'Unknown Template'),
                subtitle: Text(item.data.toString()), // Display raw data for now
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          showDialog(
            context: context,
            builder: (context) => AddRundownItemDialog(rundownId: rundown.id),
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}

class AddRundownItemDialog extends StatefulWidget {
  final String rundownId;
  const AddRundownItemDialog({super.key, required this.rundownId});

  @override
  State<AddRundownItemDialog> createState() => _AddRundownItemDialogState();
}

class _AddRundownItemDialogState extends State<AddRundownItemDialog> {
  String? _selectedTemplateId;
  Map<String, dynamic> _formData = {};

  @override
  Widget build(BuildContext context) {
    final templateProvider = Provider.of<TemplateProvider>(context);

    return AlertDialog(
      title: const Text('Add New Rundown Item'),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            DropdownButtonFormField<String>(
              initialValue: _selectedTemplateId,
              hint: const Text('Select a Template'),
              items: templateProvider.templates.map((template) {
                return DropdownMenuItem(
                  value: template.id,
                  child: Text(template.name),
                );
              }).toList(),
              onChanged: (value) {
                setState(() {
                  _selectedTemplateId = value;
                  _formData = {}; // Clear form data when template changes
                });
              },
            ),
            if (_selectedTemplateId != null) ...[
              const SizedBox(height: 20),
              TemplateEditor(
                templateDefinition: templateProvider.getTemplateById(_selectedTemplateId!)!,
                onDataChanged: (data) {
                  _formData = data;
                },
              ),
            ],
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () {
            Navigator.pop(context);
          },
          child: const Text('Cancel'),
        ),
        ElevatedButton(
          onPressed: () {
            if (_selectedTemplateId != null) {
              final newRundownItem = RundownItem(
                id: DateTime.now().millisecondsSinceEpoch.toString(),
                rundownId: widget.rundownId,
                templateDefinitionId: _selectedTemplateId!,
                data: _formData,
              );
              Provider.of<RundownItemProvider>(context, listen: false).addRundownItem(newRundownItem);
              Navigator.pop(context);
            }
          },
          child: const Text('Add'),
        ),
      ],
    );
  }
}

class TemplateEditor extends StatefulWidget {
  final TemplateDefinition templateDefinition;
  final ValueChanged<Map<String, dynamic>> onDataChanged;

  const TemplateEditor({
    super.key,
    required this.templateDefinition,
    required this.onDataChanged,
  });

  @override
  State<TemplateEditor> createState() => _TemplateEditorState();
}

class _TemplateEditorState extends State<TemplateEditor> {
  Map<String, TextEditingController> _controllers = {};
  Map<String, dynamic> _currentData = {};

  @override
  void initState() {
    super.initState();
    _initializeControllers();
    _notifyDataChange();
  }

  @override
  void didUpdateWidget(covariant TemplateEditor oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.templateDefinition.id != widget.templateDefinition.id) {
      _disposeControllers();
      _initializeControllers();
      _notifyDataChange();
    }
  }

  void _initializeControllers() {
    _controllers = {};
    _currentData = {};
    for (var field in widget.templateDefinition.fields) {
      _currentData[field.id] = field.defaultValue ?? '';
      _controllers[field.id] = TextEditingController(text: field.defaultValue);
      _controllers[field.id]?.addListener(() {
        _currentData[field.id] = _controllers[field.id]?.text;
        _notifyDataChange();
      });
    }
  }

  void _notifyDataChange() {
    widget.onDataChanged(_currentData);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: widget.templateDefinition.fields.map((field) {
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 8.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [Text(field.label, style: const TextStyle(fontWeight: FontWeight.bold)), const SizedBox(height: 4)],
          ), // This is where the error occurs
        );
      }).toList(),
    );
  }

  Widget _buildFieldWidget(TemplateField field) {
    switch (field.type) {
      case TemplateFieldType.textfield:
        return TextField(
          controller: _controllers[field.id],
          decoration: InputDecoration(hintText: field.label),
        );
      case TemplateFieldType.textarea:
        return TextField(
          controller: _controllers[field.id],
          maxLines: 3,
          decoration: InputDecoration(hintText: field.label),
        );
      case TemplateFieldType.dropdown:
        return DropdownButtonFormField<String>(
          initialValue: _currentData[field.id] == '' ? null : _currentData[field.id],
          hint: Text(field.label),
          items: field.options?.map((option) {
            return DropdownMenuItem(
              value: option,
              child: Text(option),
            );
          }).toList(),
          onChanged: (value) {
            setState(() {
              _currentData[field.id] = value ?? '';
              _notifyDataChange();
            });
          },
        );
      case TemplateFieldType.imagePicker:
        return ElevatedButton(
          onPressed: () {
            // TODO: Implement image picking functionality
            print('Image picker for ${field.label}');
          },
          child: Text('Select ${field.label}'),
        );
      case TemplateFieldType.colorPicker:
        return ElevatedButton(
          onPressed: () {
            // TODO: Implement color picking functionality
            print('Color picker for ${field.label}');
          },
          child: Text('Select ${field.label}'),
        );
      case TemplateFieldType.number:
        return TextField(
          controller: _controllers[field.id],
          keyboardType: TextInputType.number,
          decoration: InputDecoration(hintText: field.label),
        );
      default:
        return Text('Unsupported field type: ${field.type}');
    }
  }

  @override
  void dispose() {
    _disposeControllers();
    super.dispose();
  }

  void _disposeControllers() {
    _controllers.forEach((key, controller) => controller.dispose());
  }
}