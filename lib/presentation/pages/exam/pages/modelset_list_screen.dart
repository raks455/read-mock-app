import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:readmock/config/routes_manager.dart';
import 'package:readmock/domain/model/modelset.dart';
import 'package:readmock/domain/model/purchase_data.dart';
import 'package:readmock/presentation/pages/course_content/purchase_screen.dart';
import 'package:readmock/presentation/widgets/custom_scaffold.dart';
import 'package:readmock/presentation/widgets/modelset_card.dart';

class ModelsetListScreen extends StatelessWidget {
  ModelsetListScreen({super.key, required this.modelSetBundle});

  final ModelSetBundle modelSetBundle;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Column(
        children: [
          ...List.generate(
              modelSetBundle.modelSets!.length,
              (index) => InkWell(
                    onTap: () {
                      !modelSetBundle.isPurchase
                          ? Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (context) => PurchaseScreen(
                                        purchaseData: PurchaseData(
                                            type: 'bundle',
                                            id: modelSetBundle.id,
                                            title: modelSetBundle.title,
                                            price: modelSetBundle.price!,
                                            bundleMetaData:
                                                modelSetBundle.bundleMetaData,
                                            description:
                                                '${modelSetBundle.modelSets!.length} Model Sets'),
                                      )))
                          : Navigator.pushNamed(context, AppRouter.testScreen,
                              arguments: modelSetBundle.modelSets![index]);
                    },
                    child: ModelSetCard(
                      index: index,
                      isPurchase: modelSetBundle.isPurchase,
                      modelSet: modelSetBundle.modelSets![index],
                    ),
                  ))
        ],
      ),
    );
  }
}
