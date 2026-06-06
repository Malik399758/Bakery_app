
import 'package:flutter/material.dart';
import '../../constants/app_colors.dart';
import '../../widgets/custom_button.dart';


class DetailsScreen extends StatelessWidget {
  const DetailsScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Stack(
            children: [
              Container(height: 300, color: AppColors.greyPlaceholder),
              SafeArea(
                child: IconButton(
                  icon: const Icon(Icons.arrow_back, color: AppColors.textDark),
                  onPressed: () => Navigator.pop(context),
                ),
              )
            ],
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text("Beef Burger", style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: AppColors.textDark)),
                      Row(
                        children: [
                          IconButton(icon: const Icon(Icons.remove_circle_outline), onPressed: () {}),
                          const Text("1", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                          IconButton(icon: const Icon(Icons.add_circle_outline, color: AppColors.primary), onPressed: () {}),
                        ],
                      )
                    ],
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: const [
                      Icon(Icons.star, color: Colors.amber, size: 20),
                      Text(" 4.5", style: TextStyle(fontWeight: FontWeight.bold)),
                      Text(" (120+ Reviews)", style: TextStyle(color: AppColors.textLight)),
                    ],
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    "Juicy beef patty, dynamic sauce special sauce options layered inside our house-baked buns.",
                    style: TextStyle(color: AppColors.textLight, height: 1.5),
                  ),
                  const Spacer(),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: const [
                          Text("Total Price", style: TextStyle(color: AppColors.textLight)),
                          Text("\$12.50", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: AppColors.textDark)),
                        ],
                      ),
                      SizedBox(
                        width: 200,
                        child: CustomButton(text: "Add to Cart", onPressed: () {}),
                      )
                    ],
                  )
                ],
              ),
            ),
          )
        ],
      ),
    );
  }
}