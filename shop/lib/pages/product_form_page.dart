import 'dart:math';

import 'package:material_ui/material_ui.dart';
import 'package:shop/models/product.dart';

class ProductFormPage extends StatefulWidget {
  @override
  State<ProductFormPage> createState() => _ProductFormPageState();
}

class _ProductFormPageState extends State<ProductFormPage> {
  @override
  Widget build(BuildContext context) {

    final priceFocus = FocusNode();
    final descriptionFocus = FocusNode();

    final imageUrlFocus = FocusNode();
    final imageUrlController = TextEditingController();

    final formKey = GlobalKey<FormState>();

    final formData = Map<String, Object>();

    void updateImage() {
      setState(() {});
    }

    void _submitForm() {
      formKey.currentState?.save();
      final newProduct = Product(
        id: Random().nextDouble().toString(), 
        name: formData['name'] as String, 
        description: formData['description'] as String, 
        price: formData['price'] as double, 
        imageUrl: formData['imageUrl'] as String,
      );
    }

    @override
    void initState() {
      super.initState();
      imageUrlFocus.addListener(updateImage);
    }

    @override
    void dispose() {
      super.dispose();
      priceFocus.dispose();
      descriptionFocus.dispose();
      imageUrlFocus.removeListener(updateImage);
      imageUrlFocus.dispose();
    }


    return Scaffold(
      appBar: AppBar(
        title: Text('Formulário de Produto'),
        actions: [
          IconButton(
            onPressed: _submitForm, 
            icon: Icon(Icons.save),
          )
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(15),
        child: Form(
          key: formKey,
          child: ListView(
            children: [
              TextFormField(
                decoration: InputDecoration(
                  labelText: 'Nome',
                ),
                textInputAction: TextInputAction.next,
                onFieldSubmitted: (_) {
                  FocusScope.of(context).requestFocus(priceFocus);
                },
                onSaved: (name) => formData['name'] = name ?? '',
              ),
              TextFormField(
                decoration: InputDecoration(
                  labelText: 'Preço',
                ),
                textInputAction: TextInputAction.next,
                focusNode: priceFocus,
                onFieldSubmitted: (_) {
                  FocusScope.of(context).requestFocus(descriptionFocus);
                },
                keyboardType: TextInputType.numberWithOptions(
                  decimal: true,
                ),
                onSaved: (price) => formData['price'] = double.parse(price ?? '0'),
              ),
              TextFormField(
                decoration: InputDecoration(
                  labelText: 'Descrição',
                ),
                focusNode: descriptionFocus,
                textInputAction: TextInputAction.next,
                keyboardType: TextInputType.multiline,
                maxLines: 3,
                onSaved: (description) => formData['description'] = description ?? '',
              ),
              Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Expanded(
                    child: TextFormField(
                      decoration: InputDecoration(
                        labelText: 'URL da Imagem',
                      ),
                      focusNode: imageUrlFocus,
                      textInputAction: TextInputAction.done,
                      keyboardType: TextInputType.url,
                      controller: imageUrlController,
                      onFieldSubmitted: (_) => _submitForm(),
                      onSaved: (imageUrl) => formData['imageUrl'] = imageUrl ?? '',
                    ),
                  ),
                  Container(
                    height: 100,
                    width: 100,
                    margin: const EdgeInsets.only(
                      top: 10,
                      left: 10,
                    ),
                    decoration: BoxDecoration(
                      border: Border.all(
                        color: Colors.blueGrey,
                        width: 1
                      ),
                    ),
                    alignment: Alignment.center,
                    child: imageUrlController.text.isEmpty
                    ? Text('Informe a URL')
                    : FittedBox(
                      child: Image.network(imageUrlController.text),
                      fit: BoxFit.cover,
                    ),
                  ),
                ],
              ),
            ],
          )
        ),
      ),
    );
  }
}