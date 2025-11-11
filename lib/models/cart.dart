import 'package:flutter/material.dart';

import 'shoe.dart';

class Cart extends ChangeNotifier{
  // list all 
  List<Shoe> shoeShop = [
    Shoe(
      name: "Zoom FREAK", 
      price: "300", 
      imagePath: "lib/images/sneaker-3.jpg", 
      description: "The forward-thinking design of is latest signature shoe.",
    ),

    Shoe(
      name: "Air Jordan", 
      price: "230", 
      imagePath: "lib/images/sneaker-1.jpg", 
      description: "You\'ve got the hops and the speed-lace up in the shoe that enhance greatness.",
    ),

    Shoe(
      name: "Kid Trey", 
      price: "200", 
      imagePath: "lib/images/sneaker-2.jpg", 
      description: "A secure midfoot strap is suitted for scoring binges and defensive goals.",
    ),

    Shoe(
      name: "KD Trey", 
      price: "230", 
      imagePath: "lib/images/sneaker-4.jpg", 
      description: "Bouncy cuchioning is paired with soft yet supportive foam for respect.",
    ),

    Shoe(
      name: "Nike", 
      price: "320", 
      imagePath: "lib/images/sneaker-5.jpg", 
      description: "The forward-thinking design of is latest signature shoe.",
    ),

    Shoe(
      name: "Timber Land", 
      price: "290", 
      imagePath: "lib/images/sneaker-6jpg.webp", 
      description: "Bouncy cuchioning is paired with soft yet supportive foam for respect.",
    ),

  ];

  // list of items in user cart
  List<Shoe> userCart = [];

  // get list of shoes for sales
  List<Shoe> getShoeList (){
    return shoeShop;
  }

  // get cart
  List<Shoe> getUserCart() {
    return userCart;
  }

  // add item to cart
  void addItemToCart(Shoe shoe) {
    userCart.add(shoe);
    notifyListeners();
  }

  // remove item from cart
  void removeItemFromCart(Shoe shoe){
    userCart.remove(shoe);
    notifyListeners();
  }

}