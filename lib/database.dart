
import 'dart:convert' as convert;
import 'package:http/http.dart' as http;
const String _baseURL = '12031016.mygamesonline.org';

class Question {
  final int qid;
  final String question;
  final int value;
  final String category;
  final String answer;

  Question({
    required this.qid,
    required this.question,
    required this.value,
    required this.category,
    required this.answer,
  });
}
List<Question> questions = [];
List<String> headers = [];

void getQuestions(Function(bool success) loaded) async {
  try {
    final url = Uri.http(_baseURL,'get_questions.php');
    final response = await http.get(url)
        .timeout(const Duration(seconds: 5));
    questions.clear();
    if (response.statusCode == 200) {
      final jsonResponse = convert.jsonDecode(response.body);
      for (var row in jsonResponse) {
        Question q = Question(
          qid: int.parse(row['qid'].toString()),
          question: row['question'],
          value: int.parse(row['value'].toString()),
          category: (row['category']),
          answer: row['answer'],);
        questions.add(q);
      }
      loaded(true);
    }
  }
  catch(e) {
    loaded(false);
  }
}


/////////////////////////////////////////////////////////////////////

void getCategories(Function(bool success) loaded) async {
  try {
    final url = Uri.http(_baseURL, 'get_categories.php');
    final response = await http.get(url).timeout(const Duration(seconds: 5));

    headers.clear();

    if (response.statusCode == 200) {
      final jsonResponse = convert.jsonDecode(response.body);
      for (var h in jsonResponse) {
        headers.add(h.toString());
      }
      loaded(true);
      return;
    }

    loaded(false);
  } catch (e) {
    loaded(false);
  }
}

///////////////////////////////////////////////////////////////////


Question? findQuestion(String category, int value) {
  for (var q in questions) {
    if (q.category == category && q.value == value) {
      return q;
    }
  }
  return null;
}



