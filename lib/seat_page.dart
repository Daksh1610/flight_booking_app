import 'package:flight_booking/payment_page.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SeatSelection extends StatelessWidget {
  final List<String> totalSeat = [
    "A1",
    "B1",
    "",
    "C1",
    "D1",
    "A2",
    "B2",
    "",
    "C2",
    "D2",
    "A3",
    "B3",
    "",
    "C3",
    "D3",
    "A4",
    "B4",
    "",
    "C4",
    "D4",
    "A5",
    "B5",
    "",
    "C5",
    "D5",
    "A6",
    "B6",
    "",
    "C6",
    "D6",
  ];

  final List<String> unavailableSeats = ["A2", "B4", "C4", "D2"];

  SeatSelection({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Container(
            width: double.infinity,
            height: 220,
            color: const Color(0xFF001F3F),
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 55, horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const CircleAvatar(
                        backgroundColor: Color(0xFF333333),
                        radius: 25,
                        child: Icon(
                          Icons.arrow_back_ios_new_sharp,
                          size: 25,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(width: 62),
                      const Text(
                        "Select Your Seat",
                        style: TextStyle(color: Colors.white, fontSize: 22),
                      ),
                      const SizedBox(width: 62),
                      const CircleAvatar(
                        backgroundColor: Color(0xFF333333),
                        radius: 25,
                        child: Icon(
                          Icons.refresh,
                          size: 25,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 30),
                  Row(
                    children: [
                      const CircleAvatar(
                        backgroundColor: Color(0xFF333333),
                        radius: 13.5,
                      ),
                      const SizedBox(width: 5),
                      const Text(
                        "Selected",
                        style: TextStyle(color: Colors.grey, fontSize: 18),
                      ),
                      const SizedBox(width: 25),
                      Container(
                        height: 25,
                        padding: const EdgeInsets.all(3),
                        decoration: const BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                        ),
                        child: const CircleAvatar(
                          backgroundColor: Color(0xFF001F3F),
                          radius: 10,
                        ),
                      ),
                      const SizedBox(width: 5),
                      const Text(
                        "Available",
                        style: TextStyle(color: Colors.grey, fontSize: 18),
                      ),
                      const SizedBox(width: 25),
                      Container(
                        height: 25,
                        padding: const EdgeInsets.all(3),
                        decoration: const BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                        ),
                        child: const CircleAvatar(
                          backgroundColor: Color(0xFF001F3F),
                          radius: 10,
                          child: Icon(
                            Icons.close,
                            size: 15,
                            color: Colors.white,
                          ),
                        ),
                      ),
                      const SizedBox(width: 5),
                      const Text(
                        "UnAvailable",
                        style: TextStyle(color: Colors.grey, fontSize: 18),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),

          Padding(
            padding: const EdgeInsets.all(15),
            child: Row(
              children: [
                const Text(
                  "Business Class",
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 25,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const Spacer(),
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Colors.grey[200],
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Center(
                    child: const Icon(
                      Icons.arrow_upward_sharp,
                      size: 25,
                      color: Colors.black,
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Colors.grey[200],
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Center(
                    child: const Icon(
                      Icons.arrow_downward,
                      size: 25,
                      color: Colors.grey,
                    ),
                  ),
                ),
              ],
            ),
          ),

          Padding(
            padding: const EdgeInsets.only(left: 20, right: 20, top: 10),
            child: Container(
              height: 470,
              padding: const EdgeInsets.all(15),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(5),
              ),
              child: GridView.builder(
                padding: EdgeInsets.all(9),
                itemCount: totalSeat.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 5,
                  mainAxisSpacing: 10,
                  crossAxisSpacing: 10,
                ),
                itemBuilder: (context, index) {
                  final seat = totalSeat[index];

                  if (seat == "") return const SizedBox();

                  bool isUnavailable = unavailableSeats.contains(seat);

                  return Container(
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: isUnavailable
                          ? Color(0xFF333333)
                          : Colors.grey[100],
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text(
                      seat,
                      style: TextStyle(
                        color: isUnavailable ? Colors.white : Colors.black,
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
          SizedBox(height: 20),
          Padding(
            padding: EdgeInsetsGeometry.symmetric(horizontal: 15, vertical: 30),
            child: ElevatedButton(
              onPressed: () {
                Get.to(PaymentPage());
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Color(0xFF001F3F),
                minimumSize: Size(double.infinity, 60),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text(
                  "Checkout",
                  style: TextStyle(color: Colors.white, fontSize: 25),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
