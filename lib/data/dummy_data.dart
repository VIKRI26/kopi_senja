import '../models/menu_item.dart';

const _u = 'https://images.unsplash.com/';
const _q = '?auto=format&fit=crop&w=400&q=70';

const List<String> categories = ['Semua', 'Kopi', 'Non-Kopi', 'Makanan'];

const List<MenuItem> dummyMenu = [
  MenuItem(id: 1, name: 'Caffe Latte', category: 'Kopi', price: 28000, rating: 4.8, imageUrl: '${_u}photo-1509042239860-f550ce710b93$_q'),
  MenuItem(id: 2, name: 'Espresso', category: 'Kopi', price: 20000, rating: 4.6, imageUrl: '${_u}photo-1495474472287-4d71bcdd2085$_q'),
  MenuItem(id: 3, name: 'Cappuccino', category: 'Kopi', price: 30000, rating: 4.7, imageUrl: '${_u}photo-1461023058943-07fcbe16d735$_q'),
  MenuItem(id: 4, name: 'Kopi Susu Aren', category: 'Kopi', price: 25000, rating: 4.9, imageUrl: '${_u}photo-1517701604599-bb29b565090c$_q'),
  MenuItem(id: 5, name: 'Matcha Latte', category: 'Non-Kopi', price: 32000, rating: 4.5, imageUrl: '${_u}photo-1515823064-d6e0c04616a7$_q'),
  MenuItem(id: 6, name: 'Coklat Panas', category: 'Non-Kopi', price: 27000, rating: 4.4, imageUrl: '${_u}photo-1542990253-0d0f5be5f0ed$_q'),
  MenuItem(id: 7, name: 'Croissant', category: 'Makanan', price: 22000, rating: 4.6, imageUrl: '${_u}photo-1555507036-ab1f4038808a$_q'),
  MenuItem(id: 8, name: 'Choco Cake', category: 'Makanan', price: 35000, rating: 4.7, imageUrl: '${_u}photo-1578985545062-69928b1d9587$_q'),
];
