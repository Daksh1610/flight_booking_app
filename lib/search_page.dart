import 'package:flight_booking/seat_page.dart';
import 'package:flutter/material.dart';
import 'package:ticket_widget/ticket_widget.dart';
import 'package:get/get.dart';

class SearchPage extends StatelessWidget {
  const SearchPage({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> tickets = [
      {
        'airline': 'Canada Airways',
        'price': '\$550',
        'from': 'Canada',
        'to': 'Mexico',
        'cFrom': 'RRP',
        'cTo': 'TNA',
        'date': '10 June 2025',
        'time': '2 hour 50 min',
      },
      {
        'airline': 'Sky Glide Airlines',
        'price': '\$650',
        'from': 'Canada',
        'to': 'Mexico',
        'cFrom': 'CCP',
        'cTo': 'RFS',
        'date': '10 June 2025',
        'time': '2 hour 50 min',
      },
      {
        'airline': 'Stellar Airways',
        'price': '\$500',
        'from': 'Canada',
        'to': 'Mexico',
        'cFrom': 'RHP',
        'cTo': 'QTR',
        'date': '10 June 2025',
        'time': '2 hour 50 min',
      },
      {
        'airline': 'Pacific Airways',
        'price': '\$450',
        'from': 'Canada',
        'to': 'Mexico',
        'cFrom': 'RRP',
        'cTo': 'TNA',
        'date': '10 June 2025',
        'time': '2 hour 50 min',
      },
    ];
    return Scaffold(
      body: Column(
        children: [
          Container(
            height: 265,
            width: double.infinity,
            color: Color(0xFF001F3F),
            padding: EdgeInsets.symmetric(vertical: 50, horizontal: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    CircleAvatar(
                      backgroundColor: Colors.white,
                      radius: 22,
                      child: Icon(Icons.person, color: Colors.black, size: 22),
                    ),

                    SizedBox(width: 101),
                    Text(
                      "My Ticket",
                      style: TextStyle(fontSize: 22, color: Colors.white),
                    ),
                    SizedBox(width: 101),
                    CircleAvatar(
                      backgroundColor: Color(0xFF333333),
                      radius: 25,
                      child: Icon(
                        Icons.notifications,
                        size: 25,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 21),
                Row(
                  children: [
                    Text(
                      "Canada",
                      style: TextStyle(color: Colors.grey, fontSize: 20),
                    ),
                    Spacer(),
                    Text(
                      "Mexico",
                      style: TextStyle(color: Colors.grey, fontSize: 20),
                    ),
                  ],
                ),
                SizedBox(height: 03),
                Row(
                  children: [
                    Text(
                      "RRP",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 25,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(width: 55),
                    Padding(
                      padding: const EdgeInsets.only(top: 3),
                      child: CircleAvatar(
                        backgroundColor: Colors.white,
                        radius: 4,
                      ),
                    ),

                    Text(
                      "--------------",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    Icon(Icons.flight_takeoff_outlined, color: Colors.white),
                    Text(
                      "--------------",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    Padding(
                      padding: const EdgeInsets.only(top: 3),
                      child: CircleAvatar(
                        backgroundColor: Colors.white,
                        radius: 4,
                      ),
                    ),
                    SizedBox(width: 55),
                    Text(
                      "TNA",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 25,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 05),
                Row(
                  children: [
                    Text(
                      "10 June 2025",
                      style: TextStyle(color: Colors.grey, fontSize: 15),
                    ),
                    SizedBox(width: 50),
                    Text(
                      "2 hour 50 min",
                      style: TextStyle(color: Colors.grey, fontSize: 15),
                    ),
                    SizedBox(width: 50),
                    Text(
                      "10 June 2025",
                      style: TextStyle(color: Colors.grey, fontSize: 15),
                    ),
                  ],
                ),
              ],
            ),
          ),

          Expanded(
            child: ListView.builder(
              padding: EdgeInsets.zero,
              itemCount: tickets.length,
              itemBuilder: (context, index) {
                final ticket = tickets[index];
                return Padding(
                  padding: const EdgeInsets.only(
                    left: 10,
                    right: 10,
                    bottom: 8,
                  ),
                  child: GestureDetector(
                    onTap: () {
                      Get.to(() => SeatSelection(), arguments: ticket);
                    },
                    child: TicketWidget(
                      width: double.infinity,
                      height: 170,
                      isCornerRounded: true,
                      color: Colors.white,
                      padding: EdgeInsets.symmetric(
                        horizontal: 22,
                        vertical: 15,
                      ),
                      child: Column(
                        children: [
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                ticket['airline'],
                                style: TextStyle(
                                  color: Colors.black,
                                  fontSize: 20,
                                ),
                              ),
                              Spacer(),
                              Text(
                                ticket['price'],
                                style: TextStyle(
                                  color: Colors.black,
                                  fontSize: 20,
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 2),
                          Text(
                            "--------------------------------------------------------------------------",
                            style: TextStyle(color: Colors.black, fontSize: 10),
                          ),
                          SizedBox(height: 2),
                          Row(
                            children: [
                              Text(
                                ticket['from'],
                                style: TextStyle(
                                  color: Colors.black,
                                  fontSize: 20,
                                ),
                              ),
                              Spacer(),
                              Text(
                                ticket['to'],
                                style: TextStyle(
                                  color: Colors.black,
                                  fontSize: 20,
                                ),
                              ),
                            ],
                          ),

                          Row(
                            children: [
                              Text(
                                ticket['cFrom'],
                                style: TextStyle(
                                  color: Colors.black,
                                  fontSize: 25,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              SizedBox(width: 42),
                              Padding(
                                padding: const EdgeInsets.only(top: 3),
                                child: CircleAvatar(
                                  backgroundColor: Colors.black,
                                  radius: 4,
                                ),
                              ),

                              Text(
                                "--------------",
                                style: TextStyle(
                                  color: Colors.black,
                                  fontSize: 10,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),

                              Icon(
                                Icons.flight_takeoff_outlined,
                                color: Colors.black,
                              ),
                              Text(
                                "--------------",
                                style: TextStyle(
                                  color: Colors.black,
                                  fontSize: 10,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),

                              Padding(
                                padding: const EdgeInsets.only(top: 3),
                                child: CircleAvatar(
                                  backgroundColor: Colors.black,
                                  radius: 4,
                                ),
                              ),
                              SizedBox(width: 42),
                              Text(
                                ticket['cTo'],
                                style: TextStyle(
                                  color: Colors.black,
                                  fontSize: 25,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                          Row(
                            children: [
                              Text(
                                ticket['date'],
                                style: TextStyle(
                                  color: Colors.black,
                                  fontSize: 15,
                                ),
                              ),
                              SizedBox(width: 38),
                              Text(
                                ticket['time'],
                                style: TextStyle(
                                  color: Colors.black,
                                  fontSize: 15,
                                ),
                              ),
                              SizedBox(width: 38),
                              Text(
                                ticket['date'],
                                style: TextStyle(
                                  color: Colors.black,
                                  fontSize: 15,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
