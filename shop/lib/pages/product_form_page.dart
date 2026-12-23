import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:shop/models/product.dart';
import 'package:shop/models/product_list.dart';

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

    bool _isLoading = false;

    void updateImage() {
      setState(() {});
    }

    bool isValidImageUrl(String url) {
      bool isValidUrl = Uri.tryParse(url)?.hasAbsolutePath ?? false;
      bool endsWithFile = url.toLowerCase().endsWith('.png') ||
        url.toLowerCase().endsWith('.jpg') ||
        url.toLowerCase().endsWith('.jpeg');

      return isValidUrl && endsWithFile;
    }

    Future <void> _submitForm() async {
      final isValid = formKey.currentState?.validate() ?? false;

      if(!isValid) {
        return;
      }

      formKey.currentState?.save();

      setState(() {
        _isLoading = true;
      });

      try {
        await Provider.of<ProductList>(
        context,
        listen: false,
        ).saveProduct(formData);

        Navigator.of(context).pop();
      } catch(error) {
        await showDialog(
          context: context, 
          builder: (context) => AlertDialog(
            title: Text('Ocorreu um erro'),
            content: Text('Ocorreu um erro para salvar o produto'),
            actions: [
              TextButton(
                child: Text('Ok'),
                onPressed: () => Navigator.of(context).pop(), 
              ),
            ],
          ),
        );
      }
    } finally {
      setState(() => _isLoading = false);
    }
  
    @override
    void initState() {
      super.initState();
      imageUrlFocus.addListener(updateImage);
    }

    @override 
    void didChangeDependencies() {
      super.didChangeDependencies();

      if(formData.isEmpty) {
        final arg = ModalRoute.of(context)?.settings.arguments;

        if(arg != null) {
          final product = arg as Product;
          formData['id'] = product.id;
          formData['name'] = product.name;
          formData['price'] = product.price;
          formData['description'] = product.description;
          formData['imageUrl'] = product.imageUrl;

          imageUrlController.text = product.imageUrl;
        }
      }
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
      body: _isLoading 
        ? Center(
          child: CircularProgressIndicator(),
        ) 
        : Padding(
        padding: const EdgeInsets.all(15),
        child: Form(
          key: formKey,
          child: ListView(
            children: [
              TextFormField(
                initialValue: formData['name']?.toString(),
                decoration: InputDecoration(
                  labelText: 'Nome',
                ),
                textInputAction: TextInputAction.next,
                onFieldSubmitted: (_) {
                  FocusScope.of(context).requestFocus(priceFocus);
                },
                onSaved: (name) => formData['name'] = name ?? '',
                validator: (_name) {
                  final name = _name ?? '';

                  if(name.trim().isEmpty) {
                    return 'Nome é obrigatório';
                  }
                  if(name.trim().length < 3) {
                    return 'Nome precisa de no mínimo 3 letras';
                  }

                  return null;
                },
              ),
              TextFormField(
                initialValue: formData['price']?.toString(),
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
                validator: (_price) {
                  final priceString = _price ?? '';
                  final price = double.tryParse(priceString) ?? -1;

                  if(price <= 0) {
                    return 'Informe um preço válido';
                  }

                  return null;
                },
              ),
              TextFormField(
                initialValue: formData['description']?.toString(),
                decoration: InputDecoration(
                  labelText: 'Descrição',
                ),
                focusNode: descriptionFocus,
                textInputAction: TextInputAction.next,
                keyboardType: TextInputType.multiline,
                maxLines: 3,
                onSaved: (description) => formData['description'] = description ?? '',
                validator: (_description) {
                  final description = _description ?? '';

                  if(description.trim().isEmpty) {
                    return 'Descrição é obrigatória';
                  }
                  if(description.trim().length < 10) {
                    return 'Descrição precisa de no mínimo 10 letras';
                  }

                  return null;
                },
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
                      validator: (_imageUrl) {
                        final imageUrl = _imageUrl ?? '';
                        if(!isValidImageUrl(imageUrl)) {
                          return 'Informe uma URL válida';
                        }

                        return null;
                      },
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