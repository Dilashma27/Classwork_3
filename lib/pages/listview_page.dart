
import 'package:classwork_3/models/student_model.dart';
import 'package:material_ui/material_ui.dart';

class ListviewPage extends StatelessWidget {
  const ListviewPage({
    super.key,
    required this.students,
    required this.onDelete,
  });

  final List<StudentModel> students;
  final Function(int) onDelete;

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: students.length,
      itemBuilder: (context, index) {
        return Card(
          margin: const EdgeInsets.symmetric(vertical: 7),
          child: ListTile(
            leading: CircleAvatar(
              backgroundColor: Colors.cyan[100],
              child: Text(students[index].fname[0]),
            ),
            title: Text(
              '${students[index].fname} ${students[index].lname}',
            ),
            subtitle: Text(
              'Roll No: ${students[index].rollNo}\n'
              'Age: ${students[index].age}\n'
              'City: ${students[index].city}',
            ),
            isThreeLine: true,
            trailing: IconButton(
              icon: const Icon(
                Icons.delete,
                color: Colors.red,
              ),
              onPressed: () {
                onDelete(index);
              },
            ),
          ),
        );
      },
    );
  }
}
