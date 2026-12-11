// To parse this JSON data, do
//
//     final testResult = testResultFromJson(jsonString);

import 'dart:convert';

import 'modelset_details.dart';

TestResult testResultFromJson(String str) =>
    TestResult.fromJson(json.decode(str));

String testResultToJson(TestResult data) => json.encode(data.toJson());

class TestResult {
  int? id;
  List<Section>? sections;
  List<Response>? responses;

  TestResult({
    this.id,
    this.sections,
    this.responses,
  });

  factory TestResult.fromJson(Map<String, dynamic> json) => TestResult(
        id: json["id"],
        sections: json["sections"] == null
            ? []
            : List<Section>.from(
                json["sections"]!.map((x) => Section.fromJson(x))),
        responses: json["responses"] == null
            ? []
            : List<Response>.from(
                json["responses"]!.map((x) => Response.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "sections": sections == null
            ? []
            : List<Section>.from(sections!.map((x) => x.toJson())),
        "responses": responses == null
            ? []
            : List<Question>.from(responses!.map((x) => x.toJson())),
      };
}

class Response {
  int? id;
  Question? question;
  Option? option;

  Response({
    this.id,
    this.question,
    this.option,
  });

  factory Response.fromJson(Map<String, dynamic> json) => Response(
        id: json["id"],
        question: json["question"] == null
            ? null
            : Question.fromJson(json["question"]),
        option: json["option"] == null ? null : Option.fromJson(json["option"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "question": question?.toJson(),
        "option": option?.toJson(),
      };
}
