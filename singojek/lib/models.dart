import 'package:flutter/material.dart';

class Driver {
  final String name;
  final String vehicle;
  final String distance;
  final String profileImage;

  const Driver({
    required this.name,
    required this.vehicle,
    required this.distance,
    required this.profileImage,
  });
}

class Review {
  final String userName;
  final String comment;
  final double rating;

  const Review({
    required this.userName,
    required this.comment,
    required this.rating,
  });
}

class FoodItem {
  final String name;
  final String restaurant;
  final String price;
  final String imagePath;
  final String address;
  final String description;
  final List<Review> reviews;

  const FoodItem({
    required this.name,
    required this.restaurant,
    required this.price,
    required this.imagePath,
    required this.address,
    required this.description,
    required this.reviews,
  });
}

class Order {
  final String id;
  final String customerName;
  final String total;
  final String status;

  const Order({
    required this.id,
    required this.customerName,
    required this.total,
    required this.status,
  });
}

class ShoppingCategory {
  final String name;
  final IconData icon;

  const ShoppingCategory({required this.name, required this.icon});
}

class Store {
  final String name;
  final String address;
  final String distance;

  const Store({required this.name, required this.address, required this.distance});
}