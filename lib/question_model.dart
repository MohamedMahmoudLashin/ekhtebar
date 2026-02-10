import 'package:ekhtear_app/question.dart';

class QuestionModel {
  int _questionNumber=0;

  List <Question> _questionGroup = [
    Question(
        questionText:'عدد الكواكب في المجموعة الشمسية هو ثمانية كواكب',
        questionImage: 'assets/images/image-1.jpg',
        questionAnswer: true),
    Question(
        questionText:'القطط هي حيوانات اليفه',
        questionImage:'assets/images/image-2.jpg',
        questionAnswer: false),
    Question(
      questionText: 'الصين موجودة في افريقيا',
      questionImage:'assets/images/image-3.jpg',
      questionAnswer:true,),
    Question(
      questionText: 'الارض مسطحة وليست كروية',
      questionImage:'assets/images/image-4.jpg',
      questionAnswer:false,),
    Question(
        questionText:' باستطاعة الانسان البقاء علي قيد الحياة بدون اكل اللحوم' ,
        questionImage: 'assets/images/image-5.jpg',
        questionAnswer: true),
    Question(
        questionText:' الشمس تدور حول الارض والارض تدور حول القمر' ,
        questionImage: 'assets/images/image-6.jpg',
        questionAnswer: false),
    Question(
        questionText:'الحيوانات لاتشعر بالالم' ,
        questionImage: 'assets/images/image-7.jpg',
        questionAnswer: false),
  ];

  void nextQuestion(){
    if(_questionNumber<_questionGroup.length-1){
      _questionNumber++;
    }
  }
  String getQuestionText(){
    return _questionGroup[_questionNumber].questionText;
  }
  String getQuestionImage(){
    return _questionGroup[_questionNumber].questionImage;
  }
  bool getQuestionAnswer(){
    return _questionGroup[_questionNumber].questionAnswer;
  }

  bool isFinished(){
    if(_questionNumber>=_questionGroup.length-1){
      return true;
    }else{
      return false;
    }
  }
  void reset(){
    _questionNumber=0;
  }
}