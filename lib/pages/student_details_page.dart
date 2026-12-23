import 'package:classwork_3/models/student_model.dart';
import 'package:classwork_3/widgets/delete_alert_dialog_widget.dart';
import 'package:classwork_3/pages/listview_page.dart';
import 'package:material_ui/material_ui.dart';

class StudentDetailsPage extends StatefulWidget {
  const StudentDetailsPage({super.key});

  @override
  State<StudentDetailsPage> createState() => _StudentDetailsPageState();
}

class _StudentDetailsPageState extends State<StudentDetailsPage> {
  final _formKey = GlobalKey<FormState>();

  final fnameController = TextEditingController();
  final lnameController = TextEditingController();
  final rollNoController = TextEditingController();
  final ageController = TextEditingController();
  final cityController = TextEditingController();

  List<StudentModel> students = [
    StudentModel(
      rollNo: 1,
      fname: 'Ram',
      lname: 'Shah',
      age: 20,
      city: 'Kathmandu',
    ),
    StudentModel(
      rollNo: 2,
      fname: 'Shyam',
      lname: 'Bhandari',
      age: 21,
      city: 'Surkhet',
    ),
  ];

  // Reusable text field
  Widget textField(
    TextEditingController controller,
    String label, {
    bool isNumber = false,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextFormField(
        controller: controller,
        keyboardType: isNumber ? TextInputType.number : TextInputType.text,
        decoration: InputDecoration(
          labelText: label,
          border: const OutlineInputBorder(),
        ),
        validator: (value) {
          if (value == null || value.trim().isEmpty) {
            return 'Please enter $label';
          }

          if (isNumber && int.tryParse(value) == null) {
            return 'Enter a valid $label';
          }

          return null;
        },
      ),
    );
  }

  void addStudent() {
    if (_formKey.currentState!.validate()) {
      int rollNo = int.parse(rollNoController.text);
      int age = int.parse(ageController.text);

      if (students.any((student) => student.rollNo == rollNo)) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Roll number already exists!')),
        );
        return;
      }

      setState(() {
        students.add(
          StudentModel(
            rollNo: rollNo,
            fname: fnameController.text,
            lname: lnameController.text,
            age: age,
            city: cityController.text,
          ),
        );
      });

      fnameController.clear();
      lnameController.clear();
      rollNoController.clear();
      ageController.clear();
      cityController.clear();

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Student added successfully!')),
      );
    }
  }

  void deleteStudent(int index) {
    String studentName = students[index].fname;

    showDialog(
      context: context,
      builder: (context) {
        return DeleteAlertDialogWidget(
          studentName: studentName,
          onDelete: () {
            setState(() {
              students.removeAt(index);
            });

            ScaffoldMessenger.of(this.context).showSnackBar(
              SnackBar(content: Text('$studentName deleted successfully')),
            );
          },
        );
      },
    );
  }

  @override
  void dispose() {
    fnameController.dispose();
    lnameController.dispose();
    rollNoController.dispose();
    ageController.dispose();
    cityController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // appBar: AppBar(
      //   title: const Text('Student Details'),
      //   backgroundColor: Colors.blue,
      //   foregroundColor: Colors.white,
      // ),

      body: ListView(
        padding: const EdgeInsets.all(12),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(15),
              child: Form(
                key: _formKey,
                child: Column(
                  children: [
                    const Text(
                      'Add Student',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 15),

                    textField(fnameController, 'First Name'),
                    textField(lnameController, 'Last Name'),
                    textField(rollNoController, 'Roll Number', isNumber: true),
                    textField(ageController, 'Age', isNumber: true),
                    textField(cityController, 'City'),

                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton.icon(
                        onPressed: addStudent,
                        icon: const Icon(Icons.add),
                        label: const Text('Add Student'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.blue,
                          foregroundColor: Colors.white,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          const SizedBox(height: 15),

          const Text(
            'Student List',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),

          ListviewPage(students: students, onDelete: deleteStudent),
        ],
      ),
    );
  }
}
