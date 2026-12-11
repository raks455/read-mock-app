import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:readmock/config/app_text_styles.dart';
import 'package:readmock/constant/assets.dart';
import 'package:readmock/domain/model/modelset.dart';

import '../../core/resources/styles_manager.dart';

class ModelSetCard extends StatelessWidget {
  ModelSetCard(
      {super.key,
      required this.modelSet,
      this.isActivity = false,
      this.isPurchase = false,
      required this.index});

  final ModelSet modelSet;
  bool isActivity;
  bool isPurchase;
  int index;

  @override
  Widget build(BuildContext context) {
    return Container(
        margin: const EdgeInsets.symmetric(vertical: 8),
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(10),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.5),
              spreadRadius: 1,
              blurRadius: 3,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          children: [
            Row(
              children: [
                Text('${index + 1}',
                    style: const TextStyle(
                        color: Colors.grey,
                        fontSize: 24,
                        fontWeight: FontWeight.bold)),
                const SizedBox(
                  width: 16,
                ),
                Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  const SizedBox(
                    height: 8,
                  ),
                  Row(
                    children: [
                      Text(modelSet.title!,
                          style:
                              Theme.of(context).textTheme.titleSmall!.copyWith(
                                    color: Colors.black87,
                                  )),
                    ],
                  ),
                  const SizedBox(
                    height: 10,
                  ),
                  Row(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          //total questions
                          Row(
                            children: [
                              const Icon(
                                Icons.quiz_outlined,
                                color: Colors.blueAccent,
                                size: 16,
                              ),
                              const SizedBox(
                                width: 4,
                              ),
                              Text('${modelSet.totalQuestions} Qns ',
                                  style: Theme.of(context)
                                      .textTheme
                                      .labelSmall!
                                      .copyWith(
                                          color: Colors.black54, fontSize: 12)),
                            ],
                          ),

                          Row(
                            children: [
                              const Icon(
                                Icons.watch_later_outlined,
                                color: Colors.indigo,
                                size: 16,
                              ),
                              Text(
                                ' 45 mins ',
                                style: Theme.of(context)
                                    .textTheme
                                    .labelSmall!
                                    .copyWith(
                                        color: Colors.black54, fontSize: 12),
                              ),
                            ],
                          ),

                          Row(
                            children: [
                              const Icon(
                                Icons.check_circle_outline,
                                color: Colors.green,
                                size: 16,
                              ),
                              const SizedBox(
                                width: 4,
                              ),
                              Text(
                                '${modelSet.totalMarks}  marks ',
                                style: Theme.of(context)
                                    .textTheme
                                    .labelSmall!
                                    .copyWith(fontSize: 12),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),
                  Divider(
                    color: Colors.grey.shade300,
                  ),
                ]),
                const Spacer(),
                !isActivity
                    ? modelSet.isAttempted!
                        ? Container(
                            height: 40,
                            decoration: BoxDecoration(
                              color: Colors.grey.shade200,
                              shape: BoxShape.circle,
                            ),
                            child: const Padding(
                              padding: EdgeInsets.all(2.0),
                              child: Icon(
                                Icons.check_circle_outline,
                                color: Colors.green,
                                size: 24,
                              ),
                            ),
                          )
                        : isPurchase
                            ? Container(
                                height: 40,
                                decoration: BoxDecoration(
                                  color: Colors.grey.shade200,
                                  shape: BoxShape.circle,
                                ),
                                child: const Padding(
                                  padding: EdgeInsets.all(2.0),
                                  child: Icon(
                                    Icons.play_circle_fill_outlined,
                                    color: Colors.green,
                                    size: 24,
                                  ),
                                ),
                              )
                            : Container(
                                height: 40,
                                decoration: BoxDecoration(
                                  color: Colors.grey.shade200,
                                  shape: BoxShape.circle,
                                ),
                                child: const Padding(
                                  padding: EdgeInsets.all(4.0),
                                  child: Icon(
                                    Icons.lock,
                                    color: Colors.grey,
                                    size: 24,
                                  ),
                                ),
                              )
                    : const Icon(
                        Icons.report_gmailerrorred_outlined,
                        color: Colors.green,
                        size: 24,
                      )
              ],
            ),
            //  two button one show no of atttmeps and another result or not attempted
            Row(
              children: [
                Expanded(
                  child: Container(
                    height: 40,
                    margin: const EdgeInsets.only(top: 10),
                    padding:
                        const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                    decoration: BoxDecoration(
                      color: modelSet.isAttempted!
                          ? Colors.green.shade50
                          : Colors.red.shade50,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Row(
                      children: [
                        Icon(
                          Icons.fact_check_outlined,
                          color:
                              modelSet.isAttempted! ? Colors.green : Colors.red,
                          size: 16,
                        ),
                        const SizedBox(
                          width: 4,
                        ),
                        modelSet.isAttempted!
                            ? Text('Result ',
                                style: Theme.of(context)
                                    .textTheme
                                    .titleSmall!
                                    .copyWith(
                                        color: modelSet.isAttempted!
                                            ? Colors.green
                                            : Colors.red,
                                        fontSize: 11))
                            : Text('Not Attempted ',
                                style: Theme.of(context)
                                    .textTheme
                                    .titleSmall!
                                    .copyWith(
                                        color: modelSet.isAttempted!
                                            ? Colors.green
                                            : Colors.red,
                                        fontSize: 11)),
                      ],
                    ),
                  ),
                ),
                const SizedBox(
                  width: 30,
                ),
                Expanded(
                  child: Container(
                    height: 40,
                    margin: const EdgeInsets.only(top: 10),
                    padding:
                        const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                    decoration: BoxDecoration(
                      color: Colors.grey.shade200,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Row(
                      children: [
                        const Icon(
                          Icons.fact_check_rounded,
                          color: Colors.grey,
                          size: 16,
                        ),
                        const SizedBox(
                          width: 4,
                        ),
                        Text('Attempted ',
                            style: Theme.of(context)
                                .textTheme
                                .titleSmall!
                                .copyWith(color: Colors.black, fontSize: 11)),
                        Text('- ${modelSet.totalAttempted} ',
                            style: Theme.of(context)
                                .textTheme
                                .labelSmall!
                                .copyWith(color: Colors.black, fontSize: 11)),
                      ],
                    ),
                  ),
                )
              ],
            )
          ],
        ));
  }
}
