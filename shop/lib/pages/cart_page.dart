import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:shop/components/cart_item.dart';
import 'package:shop/models/cart.dart';
import 'package:shop/models/order_list.dart';

class CartPage extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {

    final Cart cart = Provider.of<Cart>(context);
    final items = cart.items.values.toList();

    return Scaffold(
      appBar: AppBar(
        title: Text('Carrinho'),
        backgroundColor: Theme.of(context).colorScheme.primary,
      ),
      body: Column(
        children: [
          Card(
            margin: EdgeInsets.symmetric(
              horizontal: 15,
              vertical: 25,
            ),
            child: Padding(
              padding: const EdgeInsets.all(10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Total:',
                    style: TextStyle(
                      fontSize: 20,
                    ),
                  ),
                  SizedBox(width: 10),
                  Chip(
                    backgroundColor: Theme.of(context).colorScheme.primary,
                    label: Text(
                      'R\$${cart.totalAmount.toStringAsFixed(2)}',
                      style: TextStyle(
                        color: Theme.of(context).colorScheme.tertiary
                      ),
                    ),
                  ),
                  Spacer(),
                  CartButton(cart)
                ],
              ),
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: items.length,
              itemBuilder: (context, index) {
                final item = items[index];

                return CartItemWidget(
                  item,
                  key: ValueKey(item.id),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class CartButton extends StatefulWidget {

  final Cart cart;

  CartButton(this.cart);

  @override
  State<CartButton> createState() => _CartButtonState();
}

class _CartButtonState extends State<CartButton> {
  bool _isLoading = false;

  @override
  Widget build(BuildContext context) {
    return _isLoading 
    ? CircularProgressIndicator()
    : TextButton(
      child: Text('Comprar'),
      style: TextButton.styleFrom(
        textStyle: TextStyle(
          color: Theme.of(context).colorScheme.primary,
        )
      ),
      onPressed: widget.cart.itemsCount == 0 
      ? null
      : () async {
        setState(() => _isLoading = true);

        await Provider.of<OrderList>(
          context, 
          listen: false
        ).addOrder(widget.cart);
    
        setState(() => _isLoading = false);
        widget.cart.clear();
      }, 
    );
  }
}