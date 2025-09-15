import 'package:flutter/material.dart';

class Order {
  final String ticker;
  final String client;
  final String qty;
  final String product;
  final String time;
  final String price;
  final String side;

  Order({
    required this.ticker,
    required this.client,
    required this.qty,
    required this.product,
    required this.time,
    required this.price,
    required this.side,
  });
}

final List<Order> dummyOrders = [
  Order(
    ticker: 'RELIANCE',
    client: 'AAA001',
    qty: '50/100',
    product: 'CNC',
    time: '08:14:31',
    price: '250.50',
    side: 'Buy',
  ),
  Order(
    ticker: 'MRF',
    client: 'AAA003',
    qty: '10/20',
    product: 'NRML',
    time: '08:14:31',
    price: '2,700.00',
    side: 'Buy',
  ),
  Order(
    ticker: 'ASIANPAINT',
    client: 'AAA002',
    qty: '10/30',
    product: 'NRML',
    time: '08:14:31',
    price: '1,500.60',
    side: 'Buy',
  ),
  Order(
    ticker: 'TATAINVEST',
    client: 'AAA002',
    qty: '10/10',
    product: 'INTRADAY',
    time: '08:14:31',
    price: '2,300.10',
    side: 'Sell',
  ),
];