 ///-----------------DATA CLASS-------------------
class MCQDATA {
  final String question;
  final List<String> options;
  final int correctIndex;
  const MCQDATA({
    required this.question,
    required this.options,
    required this.correctIndex
  });
}