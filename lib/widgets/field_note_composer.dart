import 'dart:io';

import 'package:flutter/material.dart';

import '../controllers/field_notes_controller.dart';
import '../core/app_text.dart';
import '../core/app_theme.dart';
import 'map_preview.dart';

class FieldNoteComposer extends StatelessWidget {
  const FieldNoteComposer({
    super.key,
    required this.titleController,
    required this.bodyController,
    required this.controller,
    required this.onSave,
  });

  final TextEditingController titleController;
  final TextEditingController bodyController;
  final FieldNotesController controller;
  final VoidCallback onSave;

  @override
  Widget build(BuildContext context) {
    final photo = controller.photo;
    return Container(
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppSpacing.radius),
        border: Border.all(color: AppColors.border, width: 1.5),
        boxShadow: const [
          BoxShadow(
            color: Color(0x26000000),
            blurRadius: 10,
            offset: Offset(0, 4),
          ),
        ],
      ),
      padding: const EdgeInsets.all(AppSpacing.medium),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          TextField(
            controller: titleController,
            textInputAction: TextInputAction.next,
            decoration: const InputDecoration(labelText: AppText.titleLabel),
          ),
          const SizedBox(height: AppSpacing.small),
          TextField(
            controller: bodyController,
            minLines: 2,
            maxLines: 4,
            decoration: const InputDecoration(labelText: AppText.noteLabel),
          ),
          const SizedBox(height: AppSpacing.medium),
          ClipRRect(
            borderRadius: BorderRadius.circular(AppSpacing.radius),
            child: SizedBox(
              height: AppSpacing.photoHeight,
              child: photo == null
                  ? ColoredBox(
                      color: AppColors.background,
                      child: Center(
                        child: Icon(
                          Icons.photo_camera_outlined,
                          size: 48,
                          color: Theme.of(context).colorScheme.primary,
                        ),
                      ),
                    )
                  : Image.file(File(photo.path), fit: BoxFit.cover),
            ),
          ),
          const SizedBox(height: AppSpacing.medium),
          MapPreview(position: controller.position),
          const SizedBox(height: AppSpacing.medium),
          if (controller.status != null)
            Padding(
              padding: const EdgeInsets.only(bottom: AppSpacing.small),
              child: Text(
                controller.status!,
                style: Theme.of(
                  context,
                ).textTheme.bodyMedium?.copyWith(color: AppColors.accent),
              ),
            ),
          Row(
            children: [
              Expanded(
                child: FilledButton.icon(
                  onPressed: controller.busy ? null : controller.takePhoto,
                  icon: const Icon(Icons.photo_camera),
                  label: const Text(AppText.takePhoto),
                ),
              ),
              const SizedBox(width: AppSpacing.small),
              Expanded(
                child: FilledButton.tonalIcon(
                  onPressed: controller.busy ? null : onSave,
                  icon: const Icon(Icons.save),
                  label: const Text(AppText.save),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
