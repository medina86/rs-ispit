import 'dart:convert';
import 'dart:io';

import 'package:ecommerce_mobile/layouts/master_screen.dart';
import 'package:ecommerce_mobile/model/activity.dart';
import 'package:ecommerce_mobile/model/search_result.dart';
import 'package:ecommerce_mobile/model/user.dart';
import 'package:ecommerce_mobile/model/user_activity.dart';
import 'package:ecommerce_mobile/providers/activity_provider.dart';
import 'package:ecommerce_mobile/providers/user.provider.dart';
import 'package:ecommerce_mobile/providers/user_activity.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:provider/provider.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';

class NewActivity extends StatefulWidget {
  UserActivity? userActivity;
  NewActivity({super.key, this.userActivity});

  @override
  State<NewActivity> createState() => _NewActivityState();
}

class _NewActivityState extends State<NewActivity> {
  final formKey = GlobalKey<FormBuilderState>();

  Map<String, dynamic> _initalValue = {};

  late UserActivityProvider userActivityProvider;
  late UserProvider userProvider;
  late ActivityProvider activityProvider;

  SearchResult<Activity>? activities;
  SearchResult<User>? users;
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    userActivityProvider =
        Provider.of<UserActivityProvider>(context, listen: false);
    userProvider = Provider.of<UserProvider>(context, listen: false);
    activityProvider = Provider.of<ActivityProvider>(context, listen: false);

    initFormData();
  }

  initFormData() async {
    activities = await activityProvider.get();
    users = await userProvider.get();

    setState(() {
      isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MasterScreen(
      title: "New activity",
      child: Column(
        children: [_buildForm(), _buildSaveButton()],
      ),
    );
  }

  Widget _buildSaveButton() {
    return ElevatedButton(
      onPressed: () async {
        formKey.currentState?.saveAndValidate();
        if (formKey.currentState?.validate() ?? false) {
          print(formKey.currentState?.value.toString());
          var request = Map.from(formKey.currentState?.value ?? {});
          if (widget.userActivity == null) {
            widget.userActivity = await userActivityProvider.insert(request);
          }
        }
        if (mounted && Navigator.canPop(context)) {
          Navigator.of(context).pop(true);
        }
      },
      child: Text("Save"),
    );
  }

  Widget _buildForm() {
    if (isLoading) {
      return Center(child: CircularProgressIndicator());
    }

    return FormBuilder(
        key: formKey,
        initialValue: _initalValue,
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              FormBuilderTextField(
                name: "description",
                decoration: InputDecoration(labelText: "Description"),
              ),
              Row(
                children: [
                  Expanded(
                      child: FormBuilderDropdown(
                    name: "userId",
                    decoration: InputDecoration(labelText: "User"),
                    items: users?.items
                            ?.map((e) => DropdownMenuItem(
                                value: e.id,
                                child: Text("${e.firstName} ${e.lastName}")))
                            .toList() ??
                        [],
                  )),
                  Expanded(
                      child: FormBuilderDropdown(
                    name: "activityId",
                    decoration: InputDecoration(labelText: "Activity"),
                    items: activities?.items
                            ?.map((e) => DropdownMenuItem(
                                value: e.id, child: Text(e.name)))
                            .toList() ??
                        [],
                  ))
                ],
              ),
            ],
          ),
        ));
  }
}
