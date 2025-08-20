import 'package:flutter/material.dart';

Widget buildWghtAgeCard({
  required String text,
  required tagAdd,
  required tagSub,
  required int num,
  required Function() add,
  required Function() sub,
}) {
  return Expanded(
    child: Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(
          20,
        ),
        color: Colors.grey,
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            text,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 30,
            ),
          ),
          Text(
            "$num",
            style: const TextStyle(
              fontSize: 30,
              fontWeight: FontWeight.bold,
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              FloatingActionButton(
                heroTag: tagSub,
                mini: true,
                onPressed: sub,
                child: const Icon(
                  Icons.remove,
                ),
              ),
              const SizedBox(
                width: 30,
              ),
              FloatingActionButton(
                heroTag: tagAdd,
                mini: true,
                onPressed: add,
                child: const Icon(
                  Icons.add,
                ),
              ),
            ],
          ),
        ],
      ),
    ),
  );
}
