import 'package:flutter/material.dart';
import 'package:flutter_cached_pdfview/flutter_cached_pdfview.dart';
import 'package:readmock/domain/model/course_content.dart';
import 'package:readmock/presentation/widgets/custom_scaffold.dart';

class PDFViewer extends StatelessWidget {
  CourseContent courseContent;

  PDFViewer({required this.courseContent});

  @override
  Widget build(BuildContext context) {
    return CustomScaffold(
        appBar: AppBar(
          // Show page number here
          elevation: 2,
          title: Text(courseContent.title!,
              style: TextStyle(fontSize: 16, color: Colors.black)),
        ),
        body: Padding(
          padding: const EdgeInsets.all(8.0),
          child: PDF(
            enableSwipe: true,
            autoSpacing: false,
            pageFling: false,
            // with page no
            pageSnap: true,
            defaultPage: 0,

            fitPolicy: FitPolicy.BOTH,
            preventLinkNavigation:
                false, // if set to true the link is handled in flutter
            onError: (error) {
              print(error.toString());
            },
          ).cachedFromUrl(courseContent.file!),
        ));
  }
}
