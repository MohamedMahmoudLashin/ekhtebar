//import 'package:ekhtear_app/question.dart';
import 'package:flutter/material.dart';
import 'question_model.dart';
import 'package:rflutter_alert/rflutter_alert.dart';

QuestionModel questionModel=QuestionModel();

void main() {
  runApp(const ExamApp());
}

class ExamApp extends StatelessWidget {
  const ExamApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        backgroundColor: Colors.grey[300],
        appBar: AppBar(
          title: Text('اختبار'),
          backgroundColor:Colors.grey ,
        ),
        body: Padding(
          padding: const EdgeInsets.all(20),
          child: ExamPage(),
        ),
      ),
    );
  }
}

class ExamPage extends StatefulWidget {
  const ExamPage({super.key});

  @override
  State<ExamPage> createState() => _ExamPageState();
}

class _ExamPageState extends State<ExamPage> {
  List <Widget>answerResult = [];
  int rightAnswer=0;
  void checkAnswer(bool whatUserPicked){
    bool correctAnswer = questionModel.getQuestionAnswer();
    setState(() {
      if (whatUserPicked==correctAnswer){
        rightAnswer++;
        answerResult.add(Icon(Icons.thumb_up,color: Colors.green,));
      }
      else {
        answerResult.add(Icon(Icons.thumb_down, color: Colors.red,));
      }
      if(questionModel.isFinished()==true){
        Alert(
          context: context,
          type: AlertType.success,
          title: "انتهي الاختبار",
          desc: "لقد اجبت علي $rightAnswer من اصل 7 ",
          buttons: [
            DialogButton(
              child: Text(
                "اعادة",
                style: TextStyle(color: Colors.white, fontSize: 20),
              ),
              onPressed: () => Navigator.pop(context),
              width: 120,
            )
          ],
        ).show();
        questionModel.reset();
        answerResult=[];
        rightAnswer=0;
      }else{
        questionModel.nextQuestion();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: answerResult,
        ),
        Expanded(
          flex: 5,
            child:Column(
              children: [
              Image.asset(questionModel.getQuestionImage()),
              SizedBox(height: 0,),
              Text(questionModel.getQuestionText(),
              style: TextStyle(fontSize: 24),textAlign: TextAlign.center,),
              ],
            ) 
        ),
        Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 10.0),
              child: ElevatedButton(
              onPressed: (){
                checkAnswer(true);
              },
              child: Text('صح', style: TextStyle(fontSize: 24),textAlign: TextAlign.center,)),
            )),
        Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 10.0),
              child: ElevatedButton(
                  onPressed: (){
                    checkAnswer(false);
                  },
                  child: Text('خطأ', style: TextStyle(fontSize: 24),textAlign: TextAlign.center,)),
            ))
      ],
    );
  }
}



