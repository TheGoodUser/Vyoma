import 'package:flutter/material.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:vyoma/core/models/account_details_model.dart';

class IdCardBack extends StatelessWidget {
  final AccountDetailsModel details;

  const IdCardBack({super.key, required this.details});

  @override
  Widget build(BuildContext context) {
    TableRow space() => TableRow(
      children: [
        SizedBox(height: 5), // Spacing
        SizedBox(height: 5),
        SizedBox(height: 5),
      ],
    );

    final textStyle = TextStyle(fontWeight: FontWeight.w600, fontSize: 15);

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 25),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
      ),
      height: 486,
      width: 314,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            margin: EdgeInsets.only(top: 15),
            width: 100,
            height: 22,
            decoration: BoxDecoration(
              color: Colors.grey.shade300,
              borderRadius: BorderRadius.circular(12),
            ),
          ),
          const SizedBox(height: 10),
          Text(
            'निर्देश',
            style: Theme.of(context).textTheme.headlineLarge?.copyWith(
              fontSize: 34,
              fontWeight: FontWeight.bold,
              color: Colors.red,
            ),
          ),
          const SizedBox(height: 5),
          Table(
            columnWidths: const {
              0: IntrinsicColumnWidth(),
              1: FixedColumnWidth(4),
              2: FlexColumnWidth(),
            },
            children: [
              TableRow(
                children: [
                  Text('1.', style: textStyle),
                  Text(''),
                  Text(
                    'इस कार्ड का दुरुपयोग न करें अन्यथा आप किसी भी दुर्घटना के लिए जिम्मेदार होंगे।',
                    style: textStyle,
                  ),
                ],
              ),

              space(),
              TableRow(
                children: [
                  Text('2.', style: textStyle),
                  Text(''),
                  Text('यह कार्ड हस्तांतरणीय नहीं है।', style: textStyle),
                ],
              ),

              space(),
              TableRow(
                children: [
                  Text('3.', style: textStyle),
                  Text(''),
                  Text(
                    'यह कार्ड प्रेस कॉन्फ्रेंस, सार्वजनिक कार्यों की प्रेस गैलरी, सरकारी प्रशासनिक अधिकारियों और सभी कार्यालयों आदि के साथ बैठकों में प्रवेश के लिए मान्य है|',
                    style: textStyle,
                  ),
                ],
              ),

              space(),
              TableRow(
                children: [
                  Text('4.', style: textStyle),
                  Text(''),
                  Text(
                    'यह कार्ड ${details.channelName ?? "NA"} की संपत्ति है|',
                    style: textStyle,
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 10),
          Divider(color: Colors.black, height: 2),
          const SizedBox(height: 10),
          Align(
            alignment: Alignment.centerLeft,
            child: Text(
              details.channelName!,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 16,
                color: Colors.black,
              ),
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Channel Contact',
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.bold,
                  color: Colors.red,
                ),
              ),
              Text(
                'Channel Website',
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.bold,
                  color: Colors.red,
                ),
              ),
            ],
          ),
          // const SizedBox(height: 5,),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  details.email!, // channel contact
                  style: TextStyle(fontSize: 12, color: Colors.black),
                ),
              ),
              const SizedBox(width: 30,),
              details.channelUrl != null
                  ? QrImageView(
                      data: details.channelUrl!,
                      version: QrVersions.auto,
                      size: 90.0,
                    )
                  : Container(
                      padding: EdgeInsets.symmetric(vertical: 10),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(15),
                        border: Border.all(color: Colors.grey),
                      ),
                      width: 90,
                      child: Text(
                        'Website Unavailable',
                        textAlign: TextAlign.center,
                        style: TextStyle(color: Colors.grey.shade500),
                      ),
                    ),
            ],
          ),
        ],
      ),
    );
  }
}
