import 'package:flutter/material.dart';
import 'package:assesment/order.dart';

class appWidget {
  static searchBoxAndCancel (BuildContext context,Function(String) onSearchChanged){
  return Row(
    children: [
      Expanded(
        child: TextField(decoration: InputDecoration(
          hintText: 'Search for a stock, future, option index',
          prefixIcon: Icon(Icons.search)
           ),
           onChanged: (value){
             onSearchChanged(value);
            },
        ),
          ),
            SizedBox(width: 10,),
            ElevatedButton(
              onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content:Text('All orders cancelled!')),
              );
              },
            child: Text('Cancell All'),
            )           
    ]
  );
}

  static filter(
    {
       required String? clientFilter,
    required String? productFilter,
    required Function(String?) onClientFilterChanged,
    required Function(String?) onProductFilterChanged,
    }
  ){
    return Row(
      children: [
        Expanded(
          child: DropdownButtonFormField<String>(
            value: clientFilter,
            hint:  Text('Client'),
            icon:  Icon(Icons.keyboard_arrow_down),
            isExpanded: true, 
            decoration:  InputDecoration(
              filled: true,
          fillColor: Colors.grey[200],
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8.0),
            borderSide: BorderSide.none,
          ),
          hintStyle: TextStyle(color: Colors.grey[600]),
          contentPadding: const EdgeInsets.symmetric( horizontal: 10), 
            ),
            onChanged: onClientFilterChanged,
            
            items: <String>['AAA001', 'AAA002', 'AAA003', 'All Clients']
                .map<DropdownMenuItem<String>>((String value) {
              return DropdownMenuItem<String>(
                value: value,
                child: Text(value),
              );
            }).toList(),
        ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: DropdownButtonFormField<String>(
            value: productFilter,
            hint: const Text('Product'),
            icon: const Icon(Icons.keyboard_arrow_down),
            isExpanded: true,
            decoration:  InputDecoration(
                 filled: true,
          fillColor: Colors.grey[200],
          border: OutlineInputBorder(
           borderRadius: BorderRadius.circular(8.0),
            borderSide: BorderSide.none,
          ),
          hintStyle: TextStyle(color: Colors.grey[600]),
          contentPadding: const EdgeInsets.symmetric( horizontal: 10), 
            
            ),
            onChanged: onProductFilterChanged,
            items: <String>['CNC', 'NRML', 'INTRADAY', 'All Products']
                .map<DropdownMenuItem<String>>((String value) {
              return DropdownMenuItem<String>(
                value: value,
                child: Text(value),
              );
            }).toList(),
          )
        )
      ]
    );}

    static card(
      {
    required String searchText,
    required String? clientFilter,
    required String? productFilter,
    required List<Order> allOrders,
    required Widget Function(Order) buildOrderCard,
  }
    ){
       final List<Order> filteredOrders = allOrders.where((order) {
      final matchesSearch = searchText.isEmpty ||
            order.ticker.toLowerCase().contains(searchText.toLowerCase()) ||
          order.client.toLowerCase().contains(searchText.toLowerCase()); 

      final matchClient = clientFilter == null ||
          clientFilter == 'All Clients' ||
          order.client == clientFilter;

      final matchProduct = productFilter == null ||
          productFilter == 'All Products' ||
          order.product == productFilter;

      return matchesSearch && matchClient && matchProduct;
    }).toList();

    if (filteredOrders.isEmpty) {
      return const Center(
        child: Padding(
          padding: EdgeInsets.all(24.0),
          child: Text(
            'No open orders found for the current filters.',
            style: TextStyle(fontSize: 16, color: Colors.grey),
            textAlign: TextAlign.center,
          ),
        ),
      );
    }

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(), // Add this to prevent nested scrolling
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2, 
        crossAxisSpacing: 10.0, 
        mainAxisSpacing: 10.0, 
        childAspectRatio: 0.7, 
      ),
      itemCount: filteredOrders.length,
      itemBuilder: (context, index) {
        final order = filteredOrders[index];
        return buildOrderCard(order); // Call the passed function
      },
    );
  }

  static Widget bottomNavigation({
    required BuildContext context,
    required int currentIndex,
    required Function(int) onTabTapped,
  }) {
    return BottomNavigationBar(
      currentIndex: currentIndex,
      selectedItemColor: Theme.of(context).primaryColor,
      unselectedItemColor: Colors.grey,
      showUnselectedLabels: true,
      onTap: (index) {
        onTabTapped(index);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Navigated to ${['Home', 'Marketwatch', 'Portfolio', 'Funds'][index]}'),
            duration: const Duration(milliseconds: 800),
          ),
        );
      },
      items: const [
        BottomNavigationBarItem(
          icon: Icon(Icons.home),
          label: 'Home',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.bar_chart),
          label: 'Marketwatch',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.folder_open),
          label: 'Portfolio',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.account_balance_wallet),
          label: 'Funds',
        ),
      ],
    );
  }
}











