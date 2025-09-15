import 'package:assesment/Supporting_Widgets/search.dart';
import 'package:flutter/material.dart';
import 'package:assesment/order.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _searchController = TextEditingController();
  int currentIndex=0;
  String _searchText = '';
    String?_clientFilter; 
  String? _productFilter;
  @override
   Widget _buildOrderCard(Order order) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    order.ticker,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                const Icon(Icons.more_vert),
              ],
            ),
            const SizedBox(height: 8),
            Text('Client: ${order.client}'),
            Text('Side: ${order.side} (${order.product})'),
            Text('Qty: ${order.qty}'),
            Text('Time: ${order.time}'),
            const Spacer(),
            Align(
              alignment: Alignment.bottomRight,
              child: Text(
                order.price,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                  color: Colors.green,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: Text('Open Orders',style: TextStyle(
          backgroundColor: Colors.white,
          color: Colors.black87,
          fontSize: 20,
          fontWeight: FontWeight.bold,
        ),),
        actions: [TextButton.icon(onPressed: (){
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(content:Text('Download Initiated')));
        }, 
        icon: Icon(Icons.download),
        label: Text('Download'))],
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            appWidget.searchBoxAndCancel(context,
            (value){
            setState(() {
                  _searchText = value;
                });}
                ),
            SizedBox(height: 16,),
            appWidget.filter(
              clientFilter: _clientFilter,
              productFilter: _productFilter,
              onClientFilterChanged: (newValue) {
                 setState(() {
                  _clientFilter = newValue;
                });},
             onProductFilterChanged: (newValue) {
                setState(() {
                  _productFilter = newValue;
                });
              },
            ),
            SizedBox(height: 16,),
            appWidget.card(
               searchText: _searchController.text,
              clientFilter: _clientFilter,
              productFilter: _productFilter,
              allOrders: dummyOrders, // Use the imported dummyOrders
              buildOrderCard: _buildOrderCard,
            ),
            SizedBox(height: 16,),
             ],
        ),
      ),
      bottomNavigationBar: appWidget.bottomNavigation(
        context: context,
        currentIndex: currentIndex,
        onTabTapped: (index) {
          setState(() {
            currentIndex = index;
          });
        },
            )
    );
  }
}