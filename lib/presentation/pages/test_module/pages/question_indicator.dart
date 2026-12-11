import 'package:flutter/material.dart';

import 'circle_container.dart';

class QuestionIndicator extends StatelessWidget {
  const QuestionIndicator({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
        decoration: BoxDecoration(
          color: Colors.white,
          border: Border.all(color: Colors.grey.shade300),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      CircleContainer(color: Colors.green),
                      const SizedBox(
                        width: 10,
                      ),
                      Text('Answered',
                          style: Theme.of(context).textTheme.labelSmall),
                    ],
                  ),
                  SizedBox(
                    height: 8,
                  ),
                  Row(
                    children: [
                      CircleContainer(color: Colors.orange[100]!),
                      const SizedBox(
                        width: 10,
                      ),
                      Text('Not Answered',
                          style: Theme.of(context).textTheme.labelSmall),
                    ],
                  ),
                ],
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      CircleContainer(color: Colors.blue[400]!),
                      const SizedBox(
                        width: 10,
                      ),
                      Text('Marked',
                          style: Theme.of(context).textTheme.labelSmall),
                    ],
                  ),
                  SizedBox(
                    height: 8,
                  ),
                  Row(
                    children: [
                      CircleContainer(color: Colors.white),
                      const SizedBox(
                        width: 10,
                      ),
                      Text('Not Visited',
                          style: Theme.of(context).textTheme.labelSmall),
                    ],
                  )
                ],
              )
            ],
          ),
        ));
  }
}
