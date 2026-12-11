// To parse this JSON data, do
//
//     final modelSetDetails = modelSetDetailsFromJson(jsonString);

import 'dart:convert';

ModelSetDetails modelSetDetailsFromJson(String str) =>
    ModelSetDetails.fromJson(json.decode(str));

String modelSetDetailsToJson(ModelSetDetails data) =>
    json.encode(data.toJson());

class ModelSetDetails {
  int? id;
  List<Section>? sections;
  List<Question>? questions;
  Meta? meta;

  ModelSetDetails({
    this.id,
    this.sections,
    this.questions,
    this.meta,
  });

  ModelSetDetails copyWith({
    int? id,
    List<Section>? sections,
    List<Question>? questions,
  }) {
    return ModelSetDetails(
      id: id ?? this.id,
      sections: sections ?? this.sections,
      questions: questions ?? this.questions,
    );
  }

  factory ModelSetDetails.fromJson(Map<String, dynamic> json) =>
      ModelSetDetails(
        meta: json["meta"] == null ? null : Meta.fromJson(json["meta"]),
        id: json["id"],
        sections: json["sections"] == null
            ? []
            : List<Section>.from(
                json["sections"]!.map((x) => Section.fromJson(x))),
        questions: json["questions"] == null
            ? []
            : List<Question>.from(
                json["questions"]!.map((x) => Question.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "sections": sections == null
            ? []
            : List<dynamic>.from(sections!.map((x) => x.toJson())),
        "questions": questions == null
            ? []
            : List<dynamic>.from(questions!.map((x) => x.toJson())),
      };
}

class Meta {
  // "time": 0,
  //           "total_questions": 0,
  //           "full_marks": 0,
  //           "negative_marks": 0,
  //           "pass_marks": 0

  int? time;
  int? totalQuestions;
  int? fullMarks;
  int? negativeMarks;
  int? passMarks;

  Meta({
    this.time,
    this.totalQuestions,
    this.fullMarks,
    this.negativeMarks,
    this.passMarks,
  });

  factory Meta.fromJson(Map<String, dynamic> json) => Meta(
        time: json["time"],
        totalQuestions: json["total_questions"],
        fullMarks: json["full_marks"],
        negativeMarks: json["negative_marks"],
        passMarks: json["pass_marks"],
      );
}

class Question {
  int? id;
  int? section;
  String? question;
  String? file;
  int? marks;
  List<Option>? options;
  Option? selectedOption;
  bool? isAnswered = false;
  bool? isMarked = false;
  bool? isVisited = false;

  Question({
    this.id,
    this.section,
    this.question,
    this.file,
    this.marks,
    this.options,
    this.selectedOption,
    this.isAnswered,
    this.isMarked,
    this.isVisited,
  });

  factory Question.fromJson(Map<String, dynamic> json) => Question(
        id: json["id"],
        section: json["section"],
        question: json["question"],
        file: json["file"],
        marks: json["marks"],
        options: json["options"] == null
            ? []
            : List<Option>.from(
                json["options"]!.map((x) => Option.fromJson(x))),
        selectedOption: json["selectedOption"],
        isAnswered: json["isAnswered"] ?? false,
        isMarked: json["isMarked"] ?? false,
        isVisited: json["isVisited"] ?? false,
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "section": section,
        "question": question,
        "file": file,
        "marks": marks,
        "options": options == null
            ? []
            : List<dynamic>.from(options!.map((x) => x.toJson())),
        "selectedOption": selectedOption,
        "isAnswered": isAnswered,
        "isMarked": isMarked,
        "isVisited": isVisited,
      };

  Question copyWith({
    int? id,
    int? section,
    String? question,
    String? file,
    int? marks,
    List<Option>? options,
    Option? selectedOption,
    bool? isAnswered,
    bool? isMarked,
    bool? isVisited,
  }) {
    return Question(
      id: id ?? this.id,
      section: section ?? this.section,
      question: question ?? this.question,
      file: file ?? this.file,
      marks: marks ?? this.marks,
      options: options ?? this.options,
      selectedOption: selectedOption ?? this.selectedOption,
      isAnswered: isAnswered ?? this.isAnswered,
      isMarked: isMarked ?? this.isMarked,
      isVisited: isVisited ?? this.isVisited,
    );
  }
}

class Option {
  int? id;
  String? option;

  Option({
    this.id,
    this.option,
  });

  factory Option.fromJson(Map<String, dynamic> json) => Option(
        id: json["id"],
        option: json["option"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "option": option,
      };
}

class Section {
  int? id;
  String? title;
  int? modelSet;

  Section({
    this.id,
    this.title,
    this.modelSet,
  });

  factory Section.fromJson(Map<String, dynamic> json) => Section(
        id: json["id"],
        title: json["title"],
        modelSet: json["model_set"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "title": title,
        "model_set": modelSet,
      };
}
