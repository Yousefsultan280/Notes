import 'package:hive/hive.dart';

class HiveHelper{
  static const notebox="Note_box";
  static const notekey="Note_key";

  static List<String> MyNotes=[];

  static var box =Hive.box(notebox);
  static void AddNote(String note) async{
    MyNotes.add(note);
   await box.put(notekey, MyNotes);
  }
  static Future<void> GetMyNote()async{
     MyNotes= box.get(notekey);
  }
  static void RemoveNote(int i)async{
    MyNotes.removeAt(i);
    await box.put(notekey, MyNotes);

  }
  static void RemoveAllNote()async{
    MyNotes.clear();
    await box.put(notekey, MyNotes);

  }
  static void EditNote(int i,String t)async{
    MyNotes[i]=t;
    await box.put(notekey, MyNotes);

  }


}