import 'package:calmly/UI/pages/new_project.dart';
import 'package:calmly/UI/themes.dart';
import 'package:calmly/data/models/project.dart';
import 'package:calmly/data/providers/project_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class CustomProjectPicker extends StatelessWidget {
  final ValueChanged<int> onSelect;

  const CustomProjectPicker({super.key, required this.onSelect});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 450,
      child: Consumer<ProjectProvider>(
        builder: (context, projProvider, child) {
          final projList = projProvider.projects;

          if (projProvider.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (projProvider.error != null) {
            Center(child: Text(projProvider.error.toString()));
          }

          if (projList.isEmpty) {
            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text("Choose Project", style: Themes.sectionTitle),
                      Text("0 Projects", style: Themes.secondary),
                    ],
                  ),

                  Expanded(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      spacing: 20,
                      children: [
                        Container(
                          height: 80,
                          width: 80,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: Themes.tint100,
                          ),
                          child: Icon(
                            Icons.add,
                            size: 32,
                            color: Themes.deepBlue,
                          ),
                        ),

                        Text("Add new Project", style: Themes.sectionTitle),
                      ],
                    ),
                  ),
                ],
              ),
            );
          }

          return Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(20.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text("Choose Project", style: Themes.sectionTitle),
                    Text(
                      "${projList.length} Projects",
                      style: Themes.secondary,
                    ),
                  ],
                ),
              ),
              Container(
                color: Themes.backgroundLight,
                height: 300,
                child: ListView.separated(
                  separatorBuilder: (context, index) {
                    return const SizedBox(height: 5);
                  },
                  itemCount: projList.length,
                  itemBuilder: (context, index) {
                    Project proj = projList[index];

                    return ListTile(
                      onTap: () {
                        onSelect(proj.id);
                        Navigator.of(context).pop();
                      },
                      leading: (proj.icon.isEmpty)
                          ? Container(
                              height: 15,
                              width: 15,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: Themes.pickColorsList[proj.colorId],
                              ),
                            )
                          : Text(proj.icon),
                      title: Text(proj.name, style: Themes.itemTitle),
                      trailing: Text("2 Tasks", style: Themes.caption),
                    );
                  },
                ),
              ),

              ListTile(
                onTap: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (context) => NewProject()),
                  );
                },
                leading: Icon(Icons.add),
                title: Text(
                  "New Project",
                  style: Themes.itemTitle.copyWith(color: Themes.deepBlue),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
