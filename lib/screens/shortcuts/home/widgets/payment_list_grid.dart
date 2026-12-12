import 'package:fine_pay/constsnts/sizedBox.dart';
import 'package:fine_pay/screens/shortcuts/home/model/payment_item_model.dart';
import 'package:flutter/material.dart';

class PaymentListGrid extends StatelessWidget {
  const PaymentListGrid({super.key});

  @override
  Widget build(BuildContext context) {
    final items = [
      PaymentItem(
        title: 'Internet',
        icon: Icons.wifi,
        color: Color(0xfff6e7ce),
      ),
      PaymentItem(
        title: 'Electricity',
        icon: Icons.bolt,
        color: Color(0xfff9dfd8),
      ),
      PaymentItem(
        title: 'Mobile',
        icon: Icons.phone_android,
        color: Color(0xffe2f1d6),
      ),
      PaymentItem(
        title: 'Water Bill',
        icon: Icons.water_drop,
        color: Color(0xfff4dcdc),
      ),
      PaymentItem(
        title: 'Gas Bill',
        icon: Icons.local_gas_station,
        color: Color(0xffe4f2db),
      ),
      PaymentItem(title: 'Tv', icon: Icons.tv, color: Color(0xffdce7f6)),
      PaymentItem(
        title: 'Merchnat',
        icon: Icons.shopping_cart,
        color: Color(0xffe0f4f1),
      ),
      PaymentItem(title: 'More', icon: Icons.apps, color: Color(0xffe8ddf5)),
    ];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Payment List',
          style: TextStyle(
            fontFamily: 'Inter',
            fontWeight: FontWeight.w600,
            fontSize: 18,
          ),
        ),
        height16,
        GridView.builder(
          shrinkWrap: true,
          physics: NeverScrollableScrollPhysics(),
          itemCount: items.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 4,
            mainAxisSpacing: 20,
            crossAxisSpacing: 20,
            childAspectRatio: 0.9
          ),
          itemBuilder: (context, index) {
            final item =  items[index];
            return GestureDetector(
              child: Column(
                children: [
                  Container(
                    height: 56,
                    width: 56,
                    decoration: BoxDecoration(
                      color: item.color,
                      shape: BoxShape.circle
                    ),
                    child: Icon(item.icon,color: Colors.black54,),
                  ),
                  height8,
                  Text(item.title,style: TextStyle(
                    fontFamily: 'Inter',
                    fontSize: 12,
                  ),)
                ],
              ),
            );
          },
        ),
      ],
    );
  }
}
