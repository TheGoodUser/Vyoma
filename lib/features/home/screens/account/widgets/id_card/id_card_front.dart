import 'package:flutter/material.dart';
import 'package:vyoma/core/models/account_details_model.dart';
import 'package:vyoma/core/services/datetime_formatter.dart';
import 'package:vyoma/core/services/network_url_validator.dart';
import 'package:vyoma/features/home/screens/account/widgets/id_card/quadrilateral.dart';

class IdCardFront extends StatefulWidget {
  final AccountDetailsModel details;

  const IdCardFront({super.key, required this.details});

  @override
  State<IdCardFront> createState() => _IdCardFrontState();
}

class _IdCardFrontState extends State<IdCardFront> {
  late ImageProvider _imageProvider;

  @override
  void initState() {
    super.initState();
    String path = widget.details.avatarUrl!;
    _imageProvider = isNetworkUrl(path) ? NetworkImage(path) : AssetImage(path);
  }

  @override
  Widget build(BuildContext context) {
    final tableDataStyle = TextStyle(fontWeight: FontWeight.bold, fontSize: 13);
    final tableDataValueStyle = TextStyle(fontSize: 13);

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
      ),
      height: 486,
      width: 314,
      child: Stack(
        children: [
          Quadrilateral(),

          // Small Clip
          Align(
            alignment: Alignment.topCenter,
            child: Container(
              margin: EdgeInsets.only(top: 15),
              width: 100,
              height: 22,
              decoration: BoxDecoration(
                color: Colors.grey.shade300,
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),

          Row(
            children: [
              // channel name
              RotatedBox(
                quarterTurns: 3,
                child: Container(
                  width: double.infinity,
                  height: 70,
                  decoration: BoxDecoration(
                    color: Colors.red,
                    borderRadius: BorderRadius.only(
                      topRight: Radius.circular(24),
                      topLeft: Radius.circular(24),
                    ),
                  ),
                  child: Center(
                    child: Text(
                      widget.details.channelName!.toUpperCase(),
                      style: Theme.of(context).textTheme.titleSmall?.copyWith(
                        fontSize: 38,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                        overflow: TextOverflow.fade,
                      ),
                    ),
                  ),
                ),
              ),

              // personal info
              SizedBox(
                width: 215,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10.0),
                  child: Column(
                    // mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const SizedBox(height: 60),
                      // Photo
                      Container(
                        width: 143,
                        height: 150,
                        padding: EdgeInsets.all(7),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(29),
                          boxShadow: [
                            BoxShadow(
                              offset: Offset(0, 4),
                              blurRadius: 4,
                              color: Colors.grey.shade400,
                            ),
                          ],
                        ),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(20),
                          child: Image(
                            repeat: ImageRepeat.noRepeat,
                            height: double.infinity,
                            width: double.infinity,
                            fit: BoxFit.cover,
                            image: _imageProvider,
                          ),
                        ),
                      ),
                      const SizedBox(height: 10),
                      // name
                      Text(
                        widget.details.name!,
                        style: Theme.of(context).textTheme.titleMedium
                            ?.copyWith(
                              fontSize: 28,
                              fontWeight: FontWeight.w700,
                            ),
                      ),
                      // other details
                      Table(
                        columnWidths: const {
                          0: IntrinsicColumnWidth(),
                          1: FixedColumnWidth(15),
                          2: FlexColumnWidth(),
                        },
                        children: [
                          TableRow(
                            children: [
                              Text('REG. NO.', style: tableDataStyle),
                              Text(
                                ':',
                                textAlign: TextAlign.center,
                                style: tableDataValueStyle,
                              ),
                              Text(
                                widget.details.registrationNo ?? "NA",
                                style: tableDataValueStyle,
                              ),
                            ],
                          ),
                          TableRow(
                            children: [
                              SizedBox(height: 3), // Spacing
                              SizedBox(height: 3),
                              SizedBox(height: 3),
                            ],
                          ),
                          TableRow(
                            children: [
                              Text('DOB', style: tableDataStyle),
                              Text(
                                ':',
                                textAlign: TextAlign.center,
                                style: tableDataValueStyle,
                              ),
                              Text(
                                widget.details.dob == null
                                    ? "NA"
                                    : DatetimeFunctions.dateTimeFormatter(
                                        dateTime: widget.details.dob!,
                                        customFormat: 'dd MMM yyyy',
                                      ),
                                style: tableDataValueStyle,
                              ),
                            ],
                          ),
                          TableRow(
                            children: [
                              SizedBox(height: 3),
                              SizedBox(height: 3),
                              SizedBox(height: 3),
                            ],
                          ),
                          TableRow(
                            children: [
                              Text('MOBILE', style: tableDataStyle),
                              Text(
                                ':',
                                textAlign: TextAlign.center,
                                style: tableDataValueStyle,
                              ),
                              Text(
                                widget.details.phone!,
                                style: tableDataValueStyle,
                              ),
                            ],
                          ),
                          TableRow(
                            children: [
                              SizedBox(height: 3),
                              SizedBox(height: 3),
                              SizedBox(height: 3),
                            ],
                          ),
                          TableRow(
                            children: [
                              Text('EMAIL', style: tableDataStyle),
                              Text(
                                ':',
                                textAlign: TextAlign.center,
                                style: tableDataValueStyle,
                              ),
                              Text(
                                widget.details.email!,
                                style: tableDataValueStyle,
                              ),
                            ],
                          ),
                          TableRow(
                            children: [
                              SizedBox(height: 3),
                              SizedBox(height: 3),
                              SizedBox(height: 3),
                            ],
                          ),
                          TableRow(
                            children: [
                              Text('BLOOD', style: tableDataStyle),
                              Text(
                                ':',
                                textAlign: TextAlign.center,
                                style: tableDataValueStyle,
                              ),
                              Text(
                                widget.details.bloodGroup!,
                                style: tableDataValueStyle,
                              ),
                            ],
                          ),
                        ],
                      ),

                      Text(
                        'MEDIA',
                        style: Theme.of(context).textTheme.titleMedium
                            ?.copyWith(
                              fontSize: 50,
                              color: Colors.red,
                              fontWeight: FontWeight.bold,
                            ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
