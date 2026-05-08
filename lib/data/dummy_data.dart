import '../models/meal_model.dart';
import '../models/restaurant_model.dart';

final List<Restaurant> restaurants = [
  Restaurant(
    id: '1',
    name: 'Pizza Place',
    image: 'https://images.pexels.com/photos/315755/pexels-photo-315755.jpeg',
    category: 'Pizza',
    categories: ['Pizza', 'Drinks', 'Desserts'],
    rating: 4.8,
    time: '25-35 min',
    deliveryFee: 2.99,
    minOrder: 15,
    reviews: 250,
    featured: true,
  ),
  Restaurant(
    id: '2',
    name: 'Burger Haven',
    image: 'https://images.pexels.com/photos/1639557/pexels-photo-1639557.jpeg',
    category: 'Burgers',
    categories: ['Burgers', 'Drinks', 'Fries'],
    rating: 4.6,
    time: '20-30 min',
    deliveryFee: 1.99,
    minOrder: 10,
    reviews: 180,
  ),
];

final List<Meal> meals = [
  // Pizza Place meals
  Meal(
    id: '1',
    restaurantId: '1',
    name: 'Pepperoni Pizza',
    image: 'https://images.pexels.com/photos/825661/pexels-photo-825661.jpeg',
    price: 12.0,
    description: 'Delicious pepperoni pizza',
  ),
  Meal(
    id: '2',
    restaurantId: '1',
    name: 'Margherita Pizza',
    image: 'https://images.pexels.com/photos/2147491/pexels-photo-2147491.jpeg',
    price: 10.0,
    description: 'Classic cheese and tomato pizza',
  ),
  Meal(
    id: '3',
    restaurantId: '1',
    name: 'Cola Drink',
    image: 'https://images.pexels.com/photos/2983100/pexels-photo-2983100.jpeg',
    price: 2.0,
    description: 'Cold soft drink',
  ),
  Meal(
    id: '4',
    restaurantId: '1',
    name: 'Chocolate Cake',
    image: 'https://images.pexels.com/photos/291528/pexels-photo-291528.jpeg',
    price: 5.0,
    description: 'Sweet chocolate dessert',
  ),

  // Burger Haven meals
  Meal(
    id: '5',
    restaurantId: '2',
    name: 'Cheese Burger',
    image: 'https://images.pexels.com/photos/1633578/pexels-photo-1633578.jpeg',
    price: 9.0,
    description: 'Juicy beef burger',
  ),
  Meal(
    id: '6',
    restaurantId: '2',
    name: 'Double Burger',
    image: 'https://images.pexels.com/photos/1639557/pexels-photo-1639557.jpeg',
    price: 13.0,
    description: 'Double beef burger with cheese',
  ),
  Meal(
    id: '7',
    restaurantId: '2',
    name: 'French Fries',
    image: 'https://images.pexels.com/photos/1583884/pexels-photo-1583884.jpeg',
    price: 4.0,
    description: 'Crispy golden fries',
  ),
  Meal(
    id: '8',
    restaurantId: '2',
    name: 'Orange Juice',
    image: 'https://images.pexels.com/photos/96974/pexels-photo-96974.jpeg',
    price: 3.0,
    description: 'Fresh orange juice',
  ),
];