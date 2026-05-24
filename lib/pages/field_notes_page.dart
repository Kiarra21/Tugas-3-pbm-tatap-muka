import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../controllers/field_notes_controller.dart';
import '../core/app_text.dart';
import '../core/app_theme.dart';
import '../widgets/empty_notes.dart';
import '../widgets/field_note_card.dart';
import '../widgets/field_note_composer.dart';
import '../widgets/section_label.dart';

class FieldNotesPage extends StatefulWidget {
  const FieldNotesPage({super.key});

  @override
  State<FieldNotesPage> createState() => _FieldNotesPageState();
}

class _FieldNotesPageState extends State<FieldNotesPage> {
  final _titleController = TextEditingController();
  final _bodyController = TextEditingController();
  String? _shownStatus;

  @override
  void initState() {
    super.initState();
    Future.microtask(context.read<FieldNotesController>().loadNotes);
  }

  @override
  void dispose() {
    _titleController.dispose();
    _bodyController.dispose();
    super.dispose();
  }

  Future<void> _save(FieldNotesController controller) async {
    await controller.saveNote(
      title: _titleController.text,
      body: _bodyController.text,
    );
    if (controller.status == AppText.saved) {
      _titleController.clear();
      _bodyController.clear();
    }
  }

  void _showStatus(FieldNotesController controller) {
    final status = controller.status;
    if (status == null || status == _shownStatus) {
      return;
    }
    _shownStatus = status;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) {
        return;
      }
      ScaffoldMessenger.of(context)
        ..clearSnackBars()
        ..showSnackBar(SnackBar(content: Text(status)));
    });
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<FieldNotesController>(
      builder: (context, controller, child) {
        _showStatus(controller);

        return Scaffold(
          appBar: AppBar(
            title: const Text(AppText.appName),
            centerTitle: false,
          ),
          body: SafeArea(
            child: controller.loading
                ? const Center(child: CircularProgressIndicator())
                : CustomScrollView(
                    slivers: [
                      SliverToBoxAdapter(
                        child: Padding(
                          padding: const EdgeInsets.all(AppSpacing.large),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              const SectionLabel(text: AppText.formSection),
                              const SizedBox(height: AppSpacing.medium),
                              FieldNoteComposer(
                                titleController: _titleController,
                                bodyController: _bodyController,
                                controller: controller,
                                onSave: () => _save(controller),
                              ),
                            ],
                          ),
                        ),
                      ),
                      SliverToBoxAdapter(
                        child: Padding(
                          padding: const EdgeInsets.fromLTRB(
                            AppSpacing.large,
                            0,
                            AppSpacing.large,
                            AppSpacing.medium,
                          ),
                          child: const SectionLabel(text: AppText.notesSection),
                        ),
                      ),
                      if (controller.notes.isEmpty)
                        const SliverFillRemaining(
                          hasScrollBody: false,
                          child: EmptyNotes(),
                        )
                      else
                        SliverPadding(
                          padding: const EdgeInsets.fromLTRB(
                            AppSpacing.large,
                            0,
                            AppSpacing.large,
                            AppSpacing.large,
                          ),
                          sliver: SliverList.separated(
                            itemCount: controller.notes.length,
                            itemBuilder: (context, index) {
                              final note = controller.notes[index];
                              return FieldNoteCard(
                                note: note,
                                onDelete: () => controller.deleteNote(note),
                              );
                            },
                            separatorBuilder: (context, index) {
                              return const SizedBox(height: AppSpacing.medium);
                            },
                          ),
                        ),
                    ],
                  ),
          ),
        );
      },
    );
  }
}
