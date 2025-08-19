import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:objectbox/objectbox.dart';
import 'package:todo_app/core/di/service_locator.dart';
import 'package:todo_app/core/helpers/extension.dart';
import 'package:todo_app/features/add_note/logic/models/note_model_box.dart';
import '../../../../core/helpers/spacing.dart';
import '../../../../core/theming/color.dart';
import '../../../../core/theming/styles.dart';
import '../../../../core/widgets/app_text_form_field.dart';
import '../../../../core/widgets/main_app_icon.dart';
import '../../../add_note/logic/fetch_note_cubit/fetch_note_cubit.dart';
import '../../../add_note/logic/models/note_model.dart';
import 'edit_color_list_view.dart';

class EditNoteBody extends StatefulWidget {
  const EditNoteBody({super.key, required this.noteModel});
  final NoteModelBox noteModel;

  @override
  State<EditNoteBody> createState() => _EditNoteBodyState();
}

final class _EditNoteBodyState extends State<EditNoteBody> {
  final box = getIt.get<Store>().box<NoteModelBox>();

  String? title, subTitle;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 12.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          verticalSpace(24),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Edit Note', style: TextStyles.font22DarkBlueMedium),
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  color: Colors.black.withOpacity(0.05),
                  shape: BoxShape.rectangle,
                ),
                child: MainAppIcon(
                  onPressed: () {
                    final note = box.get(widget.noteModel.id);
                    note?.title = title ?? widget.noteModel.title;
                    // note = widget.noteModel.title =
                    //     title ?? widget.noteModel.title;
                    note?.content = subTitle ?? widget.noteModel.content;
                    box.put(note!);
                    // widget.noteModel.content =
                    //     subTitle ?? widget.noteModel.content;
                    // widget.noteModel.save();
                    BlocProvider.of<FetchNoteCubit>(context).fetchNotes();
                    context.pop();
                  },
                  icon: Icons.done,
                  iconColor: Colors.black,
                ),
              ),
            ],
          ),
          verticalSpace(60),
          AppTextFormField(
            onChanged: (value) {
              title = value;
            },
            inputTextStyle: const TextStyle(color: Colors.white),
            hintText: widget.noteModel.title,
            backGroundColor: ColorManager.darkBlue,
          ),
          verticalSpace(24),
          AppTextFormField(
            inputTextStyle: const TextStyle(color: Colors.white),
            onChanged: (value) {
              subTitle = value;
            },
            backGroundColor: ColorManager.darkBlue,
            hintText: widget.noteModel.content,
            maxLines: 3,
          ),
          verticalSpace(24),
          EditColorListView(noteModel: widget.noteModel),
          const Spacer(flex: 1),
        ],
      ),
    );
  }
}
