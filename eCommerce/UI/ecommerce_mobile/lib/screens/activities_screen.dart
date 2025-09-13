import 'package:ecommerce_mobile/layouts/master_screen.dart';
import 'package:ecommerce_mobile/model/Status.dart';
import 'package:ecommerce_mobile/model/search_result.dart';
import 'package:ecommerce_mobile/model/user_activity.dart';
import 'package:ecommerce_mobile/providers/activity_provider.dart';
import 'package:ecommerce_mobile/providers/user.provider.dart';
import 'package:ecommerce_mobile/providers/user_activity.dart';
import 'package:ecommerce_mobile/screens/new_activity.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';

class ActivitiesScreen extends StatefulWidget {
  const ActivitiesScreen({super.key});

  @override
  State<ActivitiesScreen> createState() => _ActivitiesScreenState();
}

class _ActivitiesScreenState extends State<ActivitiesScreen> {
  late UserActivityProvider userActivityProvider;
  late UserProvider userProvider;
  late ActivityProvider activityProvider;

  final Map<String, dynamic> _filter = {"retrieveAll": true};

  SearchResult<UserActivity>? userActivity;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    userActivityProvider = context.read<UserActivityProvider>();
    userProvider = context.read<UserProvider>();
    activityProvider = context.read<ActivityProvider>();
    _loadData();
  }

  @override
  Widget build(BuildContext context) {
    return MasterScreen(
      title: "Activities",
      child: Center(
        child: Column(
          children: [_buildSearch(), _buildResultView()],
        ),
      ),
    );
  }

  Widget _buildSearch() {
    return FormBuilder(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            ElevatedButton(
              onPressed: () {
                Navigator.push(context,
                    MaterialPageRoute(builder: (context) => NewActivity()));
                _loadData();
              },
              child: Text("New"),
            ),
            FormBuilderDropdown(
                name: "status",
                decoration: InputDecoration(labelText: "Status"),
                items: Status.values
                    .map((e) =>
                        DropdownMenuItem(value: e.index, child: Text(e.name)))
                    .toList(),
                onChanged: (value) {
                  setState(() {
                    _filter["status"] = value;
                  });
                  _loadData();
                }),
          ],
        ),
      ),
    );
  }

  Widget _buildResultView() {
    return Expanded(
        child: Container(
      width: double.infinity,
      child: SingleChildScrollView(
        child: DataTable(
          columns: [
            DataColumn(label: Text("User")),
            DataColumn(label: Text("Activity")),
            DataColumn(label: Text("Status")),
            DataColumn(label: Text("Due date")),
            DataColumn(label: Text("Change status")),
          ],
          rows: userActivity?.items
                  ?.map((e) => DataRow(cells: [
                        DataCell(
                            Text("${e.user?.firstName} ${e.user?.lastName}")),
                        DataCell(Text(e.activity!.name)),
                        DataCell(Text(e.status.name)),
                        DataCell(Text(e.activity!.dueDate!.toIso8601String())),
                        DataCell(
                          DropdownButton<Status>(
                            value: e.status,
                            items: Status.values
                                .map((s) => DropdownMenuItem(
                                      value: s,
                                      child: Text(s.name),
                                    ))
                                .toList(),
                            onChanged: (newStatus) async {
                              if (newStatus != null) {
                                try {
                                  await userActivityProvider.changeStatus(
                                      e.id, newStatus.index);
                                  _loadData();
                                } catch (err) {
                                  print("${err}");
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                        content: Text(
                                            "Promjena statusa nije dozvoljena: $err")),
                                  );
                                }
                              }
                            },
                          ),
                        ),
                      ]))
                  .toList() ??
              [],
        ),
      ),
    ));
  }

  void _loadData() async {
    var ua = await userActivityProvider.get(filter: _filter);
    setState(() {
      userActivity = ua;
    });
  }
}
