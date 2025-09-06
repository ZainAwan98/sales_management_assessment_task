import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sales_management_app/features/customer/domain/entities/customer.dart';
import 'package:sales_management_app/features/customer/presentation/bloc/customer_bloc.dart';
import 'package:sales_management_app/features/product/domain/entities/product.dart';
import 'package:sales_management_app/features/product/presentation/bloc/product_bloc.dart';
import 'package:sales_management_app/features/sales/domain/entities/sales_invoice.dart';
import 'package:sales_management_app/features/sales/presentation/bloc/sales_bloc.dart';
import 'package:sales_management_app/injection_container.dart';

class SalesInvoicePage extends StatefulWidget {
  const SalesInvoicePage({super.key});

  @override
  State<SalesInvoicePage> createState() => _SalesInvoicePageState();
}

class _SalesInvoicePageState extends State<SalesInvoicePage> {
  late SalesBloc _salesBloc;
  late CustomerBloc _customerBloc;
  late ProductBloc _productBloc;

  @override
  void initState() {
    super.initState();
    _salesBloc = sl<SalesBloc>();
    _customerBloc = sl<CustomerBloc>();
    _productBloc = sl<ProductBloc>();

    _customerBloc.add(LoadCustomers());
    _productBloc.add(LoadProducts());
  }

  @override
  void dispose() {
    _salesBloc.close();
    _customerBloc.close();
    _productBloc.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider.value(value: _salesBloc),
        BlocProvider.value(value: _customerBloc),
        BlocProvider.value(value: _productBloc),
      ],
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Create Sales Invoice'),
          backgroundColor: Colors.green,
          foregroundColor: Colors.white,
        ),
        body: BlocBuilder<CustomerBloc, CustomerState>(
          builder: (context, customerState) {
            return BlocBuilder<ProductBloc, ProductState>(
              builder: (context, productState) {
                if (customerState is CustomerLoaded &&
                    productState is ProductLoaded) {
                  WidgetsBinding.instance.addPostFrameCallback((_) {
                    _salesBloc.add(LoadSalesData(
                      customers: customerState.customers,
                      products: productState.products,
                    ));
                  });
                }

                return BlocConsumer<SalesBloc, SalesState>(
                  listener: (context, state) {
                    if (state is SalesError) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(state.message),
                          backgroundColor: Colors.red,
                        ),
                      );
                    } else if (state is SalesOperationSuccess) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(state.message),
                          backgroundColor: Colors.green,
                        ),
                      );
                      _salesBloc.add(ClearInvoiceItems());
                    }
                  },
                  builder: (context, state) {
                    if (state is SalesLoading) {
                      return const Center(child: CircularProgressIndicator());
                    } else if (state is SalesDataLoaded) {
                      return _buildInvoiceForm(context, state);
                    }
                    return const Center(child: Text('Loading...'));
                  },
                );
              },
            );
          },
        ),
      ),
    );
  }

  Widget _buildInvoiceForm(BuildContext context, SalesDataLoaded state) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Customer Information',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                  const SizedBox(height: 12),
                  DropdownButtonFormField<Customer>(
                    value: state.selectedCustomer,
                    decoration: const InputDecoration(
                      labelText: 'Select Customer',
                      border: OutlineInputBorder(),
                    ),
                    items: state.customers.map((customer) {
                      return DropdownMenuItem(
                        value: customer,
                        child: Text(customer.name),
                      );
                    }).toList(),
                    onChanged: (customer) {
                      if (customer != null) {
                        _salesBloc.add(SelectCustomer(customer: customer));
                      }
                    },
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Add Products',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                  const SizedBox(height: 12),
                  SizedBox(
                    height: 120,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: state.products.length,
                      itemBuilder: (context, index) {
                        final product = state.products[index];
                        return Container(
                          width: 200,
                          margin: const EdgeInsets.only(right: 12),
                          child: Card(
                            child: InkWell(
                              onTap: () =>
                                  _showQuantityDialog(context, product),
                              child: Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      product.name,
                                      style: const TextStyle(
                                          fontWeight: FontWeight.bold),
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                    Text(
                                        '\$${product.price.toStringAsFixed(2)}'),
                                    Text('Stock: ${product.stockQuantity}'),
                                    const Spacer(),
                                    const Icon(Icons.add_circle,
                                        color: Colors.green),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('Total Items:'),
                      Text('${state.totalQuantity}'),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('Subtotal:'),
                      Text('\$${state.totalAmount.toStringAsFixed(2)}'),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('Tax (9%):'),
                      Text(
                          '\$${(state.totalAmount * 0.09).toStringAsFixed(2)}'),
                    ],
                  ),
                  const Divider(),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Total:',
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                      ),
                      Text(
                        '\$${(state.totalAmount * 1.09).toStringAsFixed(2)}',
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                              fontWeight: FontWeight.bold,
                              color: Colors.green,
                            ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: state.selectedCustomer != null &&
                              state.invoiceItems.isNotEmpty
                          ? () => _createInvoice(context, state)
                          : null,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.green,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                      ),
                      child: const Text('Create Invoice'),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _showQuantityDialog(BuildContext context, Product product) {
    int quantity = 1;
    showDialog(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setState) => AlertDialog(
          title: Text('Add ${product.name}'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text('Price: \$${product.price.toStringAsFixed(2)}'),
              Text('Available Stock: ${product.stockQuantity}'),
              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  IconButton(
                    onPressed:
                        quantity > 1 ? () => setState(() => quantity--) : null,
                    icon: const Icon(Icons.remove),
                  ),
                  Text('$quantity', style: const TextStyle(fontSize: 18)),
                  IconButton(
                    onPressed: quantity < product.stockQuantity
                        ? () => setState(() => quantity++)
                        : null,
                    icon: const Icon(Icons.add),
                  ),
                ],
              ),
              Text('Total: \$${(product.price * quantity).toStringAsFixed(2)}'),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.of(context).pop();
                _salesBloc
                    .add(AddInvoiceItem(product: product, quantity: quantity));
              },
              child: const Text('Add'),
            ),
          ],
        ),
      ),
    );
  }

  void _createInvoice(BuildContext context, SalesDataLoaded state) {
    final invoice = SalesInvoice(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      invoiceNumber: 'INV-${DateTime.now().millisecondsSinceEpoch}',
      customerId: state.selectedCustomer!.id,
      customerName: state.selectedCustomer!.name,
      items: state.invoiceItems
          .map((item) => SalesInvoiceItem(
                productId: item.productId,
                productName: item.productName,
                quantity: item.quantity,
                unitPrice: item.unitPrice,
                totalPrice: item.totalPrice,
              ))
          .toList(),
      subtotal: state.totalAmount,
      tax: state.totalAmount * 0.09,
      total: state.totalAmount * 1.09,
      createdAt: DateTime.now(),
    );

    _salesBloc.add(CreateSalesInvoiceEvent(invoice: invoice));
  }
}
