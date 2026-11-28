import 'package:calmly/UI/themes.dart';
import 'package:calmly/UI/widgets/custom_textfield.dart';
import 'package:calmly/data/models/project.dart';
import 'package:calmly/data/providers/project_provider.dart';
import 'package:flutter/material.dart';
import 'package:heroicons/heroicons.dart';
import 'package:provider/provider.dart';

class NewProject extends StatefulWidget {
  const NewProject({super.key});

  @override
  State<StatefulWidget> createState() => _NewProjectState();
}

class _NewProjectState extends State<NewProject> {
  final TextEditingController _nameController = TextEditingController();
  bool isFavorite = false;
  int selectedColorIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 80,
        title: Text("New Project", style: Themes.screenTitle),
      ),

      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomTextfield(
                  label: "NAME",
                  controller: _nameController,
                  hint: "e.g. Office - Work",
                ),
                const SizedBox(height: 30),

                Text(
                  "COLOR",
                  style: Themes.label.copyWith(
                    color: Themes.secondaryTextLight,
                  ),
                ),

                const SizedBox(height: 10),

                SizedBox(
                  height: 40,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    shrinkWrap: true,
                    itemBuilder: (context, index) {
                      return GestureDetector(
                        onTap: () {
                          setState(() {
                            selectedColorIndex = index;
                            print(Themes.pickColorsList[index].toString());
                          });
                        },
                        child: Container(
                          height: 44,
                          width: 44,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: Themes.pickColorsList[index],
                          ),
                          child: (index == selectedColorIndex)
                              ? Center(
                                  child: HeroIcon(
                                    HeroIcons.check,
                                    color: Themes.surfaceLight,
                                    style: HeroIconStyle.outline,
                                    size: 18,
                                  ),
                                )
                              : null,
                        ),
                      );
                    },
                    separatorBuilder: (context, index) {
                      return const SizedBox(width: 20);
                    },
                    itemCount: Themes.pickColorsList.length,
                  ),
                ),

                const SizedBox(height: 30),

                ListTile(
                  tileColor: Themes.surfaceLight,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                  title: Text("Add to Favourites", style: Themes.itemTitle),
                  subtitle: Text(
                    "Show it at the top of Tasks",
                    style: Themes.caption.copyWith(color: Color(0xff5F665F)),
                  ),
                  trailing: Switch(
                    value: isFavorite,
                    onChanged: (bool value) {
                      setState(() {
                        isFavorite = value;
                      });
                    },
                    activeThumbColor: Themes.deepBlue,
                  ),
                ),
              ],
            ),
            SafeArea(
              top: false,
              child: Container(
                margin: EdgeInsets.symmetric(vertical: 10),
                width: double.infinity,
                height: 60,
                child: ElevatedButton(
                  onPressed: () async {
                    Project temp = Project(
                      id: 0,
                      name: _nameController.text,
                      icon: "",
                      colorId: selectedColorIndex,
                      sortOrder: 1,
                      isFavourite: isFavorite,
                      createAt: DateTime.now().millisecondsSinceEpoch,
                      updatedAt: DateTime.now().millisecondsSinceEpoch,
                    );

                    await context.read<ProjectProvider>().addProject(temp);

                    if (context.mounted) {
                      Navigator.pop(context);
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Themes.deepBlue,
                  ),
                  child: Text(
                    "Create Project",
                    style: Themes.button.copyWith(color: Themes.surfaceLight),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
