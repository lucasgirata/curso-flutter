import 'package:material_ui/material_ui.dart';
import 'package:meals/components/main_drawer.dart';
import 'package:meals/models/settings.dart';


class SettingsScreen extends StatefulWidget {

  final Function(Settings) onSettingsChanged;
  final Settings settings;

  const SettingsScreen(this.onSettingsChanged, this.settings);

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {

  late Settings settings;

  @override
  void initState() {
    super.initState();
    settings = widget.settings;
  }

  Widget _createSwitch(
    String title, 
    String subtitle, 
    bool value, 
    Function(bool) onChanged,
  ) {
    return SwitchListTile.adaptive(
      title: Text(title),
      subtitle: Text(subtitle),
      value: value, 
      onChanged: (value) {
        onChanged(value);
        widget.onSettingsChanged(settings);
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Configurações'),
      ),
      drawer: MainDrawer(),
      body: Column(
        children: [
          Container(
            padding: EdgeInsets.all(20),
            child: Text(
              'Filtros',
              style: Theme.of(context).textTheme.titleLarge,
            ),
          ),
          Expanded(
            child: ListView(
              children: [
                _createSwitch(
                  'Sem Glúten', 
                  'Só exibe refeições sem glúten', 
                  settings.isGluttenFree, 
                  (value) => setState(() {
                    settings.isGluttenFree = value;
                  }),
                ),
                _createSwitch(
                  'Sem Lactose', 
                  'Só exibe refeições sem lactose', 
                  settings.isLactoseFree, 
                  (value) => setState(() {
                    settings.isLactoseFree = value;
                  }),
                ),
                _createSwitch(
                  'Vegana', 
                  'Só exibe refeições veganas', 
                  settings.isVegan, 
                  (value) => setState(() {
                    settings.isVegan = value;
                  }),
                ),
                _createSwitch(
                  'Vegetariana', 
                  'Só exibe refeições vegetarianas', 
                  settings.isVegetarian, 
                  (value) => setState(() {
                    settings.isVegetarian = value;
                  }),
                ),
              ],
            ),
          )
        ],
      )
    );
  }
}