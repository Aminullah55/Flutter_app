import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../providers/app_store.dart';
import '../data/content.dart';
import '../models/content.dart';
import '../services/chapter_service.dart';

class ChapterEditorScreen extends StatefulWidget {
  final String subjectId;
  final String? chapterId;

  const ChapterEditorScreen({
    Key? key,
    required this.subjectId,
    this.chapterId,
  }) : super(key: key);

  @override
  State<ChapterEditorScreen> createState() => _ChapterEditorScreenState();
}

class _ChapterEditorScreenState extends State<ChapterEditorScreen> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _contentController = TextEditingController();
  int _estimatedReadTime = 5;
  int _chapterOrder = 1;
  bool _isLoading = false;
  late Chapter _chapter;
  late final ChapterService _chapterService;

  @override
  void initState() {
    super.initState();
    _chapterService = ChapterService();
    _loadChapterData();
  }

  void _loadChapterData() {
    final isNewChapter = widget.chapterId == 'new';
    
    if (isNewChapter) {
      // For new chapter, find the next available order number
      final existingChapters = chapters.where((ch) => ch.subjectId == widget.subjectId).toList();
      _chapterOrder = existingChapters.isEmpty ? 1 : existingChapters.map((e) => e.order).reduce((a, b) => a > b ? a : b) + 1;
      
      _chapter = Chapter(
        id: 'temp_${DateTime.now().millisecondsSinceEpoch}',
        subjectId: widget.subjectId,
        title: '',
        description: '',
        content: '',
        estimatedReadTime: 5,
        order: _chapterOrder,
      );
    } else {
      // Load existing chapter data
      try {
        _chapter = chapters.firstWhere((ch) => ch.id == widget.chapterId);
        _titleController.text = _chapter.title;
        _descriptionController.text = _chapter.description;
        _contentController.text = _chapter.content;
        _estimatedReadTime = _chapter.estimatedReadTime;
        _chapterOrder = _chapter.order;
      } catch (e) {
        // If chapter not found, create a new one
        _chapter = Chapter(
          id: widget.chapterId ?? 'temp_${DateTime.now().millisecondsSinceEpoch}',
          subjectId: widget.subjectId,
          title: '',
          description: '',
          content: '',
          estimatedReadTime: 5,
          order: _chapterOrder,
        );
      }
    }
  }

  Future<void> _saveChapter() async {
    if (_formKey.currentState!.validate()) {
      setState(() {
        _isLoading = true;
      });

      final updatedChapter = Chapter(
        id: _chapter.id == 'temp_${DateTime.now().millisecondsSinceEpoch}' 
            ? '${widget.subjectId}_ch$_chapterOrder' 
            : _chapter.id,
        subjectId: widget.subjectId,
        title: _titleController.text,
        description: _descriptionController.text,
        content: _contentController.text,
        estimatedReadTime: _estimatedReadTime,
        order: _chapterOrder,
      );

      try {
        await _chapterService.saveChapter(updatedChapter);
        if (mounted) {
          context.pop();
        }
      } catch (e) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Error saving chapter: $e')),
          );
        }
      } finally {
        if (mounted) {
          setState(() {
            _isLoading = false;
          });
        }
      }
    }
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    _contentController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final appStore = Provider.of<AppStore>(context);
    final isDarkMode = appStore.isDarkMode;
    final isNewChapter = widget.chapterId == 'new';
    
    // Get the subject
    final subject = subjects.firstWhere(
      (s) => s.id == widget.subjectId,
      orElse: () => subjects.first,
    );

    return Scaffold(
      backgroundColor: isDarkMode ? Colors.black : Colors.white,
      appBar: AppBar(
        backgroundColor: isDarkMode ? Colors.black : Colors.white,
        title: Text(
          isNewChapter 
              ? (appStore.isEnglish ? 'Create New Chapter' : 'إنشاء فصل جديد')
              : (appStore.isEnglish ? 'Edit Chapter' : 'تعديل الفصل'),
          style: TextStyle(
            color: isDarkMode ? Colors.white : Colors.black,
            fontWeight: FontWeight.bold,
          ),
        ),
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back,
            color: isDarkMode ? Colors.white : Colors.black,
          ),
          onPressed: () => context.pop(),
        ),
        actions: [
          IconButton(
            icon: Icon(
              Icons.save,
              color: isDarkMode ? Colors.white : Colors.black,
            ),
            onPressed: _isLoading ? null : _saveChapter,
            tooltip: appStore.isEnglish ? 'Save Chapter' : 'حفظ الفصل',
          ),
        ],
        elevation: 0,
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : Form(
              key: _formKey,
              child: ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  // Subject info
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: isDarkMode ? Colors.grey[900] : Colors.grey[100],
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Row(
                      children: [
                        Container(
                          width: 48,
                          height: 48,
                          decoration: BoxDecoration(
                            color: Theme.of(context).primaryColor.withOpacity(0.1),
                            shape: BoxShape.circle,
                          ),
                          child: Center(
                            child: Icon(
                              IconData(
                                int.parse(subject.icon),
                                fontFamily: 'MaterialIcons',
                              ),
                              color: Theme.of(context).primaryColor,
                              size: 24,
                            ),
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                subject.name,
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                  color: isDarkMode ? Colors.white : Colors.black,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                subject.description,
                                style: TextStyle(
                                  fontSize: 14,
                                  color: isDarkMode ? Colors.white70 : Colors.black54,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  
                  const SizedBox(height: 24),
                  
                  // Chapter order
                  Row(
                    children: [
                      Text(
                        appStore.isEnglish ? 'Chapter Number:' : 'رقم الفصل:',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: isDarkMode ? Colors.white : Colors.black,
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: DropdownButtonFormField<int>(
                          value: _chapterOrder,
                          decoration: InputDecoration(
                            filled: true,
                            fillColor: isDarkMode ? Colors.grey[800] : Colors.grey[200],
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(8),
                              borderSide: BorderSide.none,
                            ),
                          ),
                          dropdownColor: isDarkMode ? Colors.grey[800] : Colors.white,
                          items: List.generate(20, (index) => index + 1)
                              .map((number) => DropdownMenuItem(
                                    value: number,
                                    child: Text(
                                      number.toString(),
                                      style: TextStyle(
                                        color: isDarkMode ? Colors.white : Colors.black,
                                      ),
                                    ),
                                  ))
                              .toList(),
                          onChanged: (value) {
                            if (value != null) {
                              setState(() {
                                _chapterOrder = value;
                              });
                            }
                          },
                        ),
                      ),
                    ],
                  ),
                  
                  const SizedBox(height: 16),
                  
                  // Title field
                  TextFormField(
                    controller: _titleController,
                    decoration: InputDecoration(
                      labelText: appStore.isEnglish ? 'Chapter Title' : 'عنوان الفصل',
                      labelStyle: TextStyle(
                        color: isDarkMode ? Colors.white70 : Colors.black54,
                      ),
                      filled: true,
                      fillColor: isDarkMode ? Colors.grey[800] : Colors.grey[200],
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: BorderSide.none,
                      ),
                    ),
                    style: TextStyle(
                      color: isDarkMode ? Colors.white : Colors.black,
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return appStore.isEnglish
                            ? 'Please enter a title'
                            : 'الرجاء إدخال عنوان';
                      }
                      return null;
                    },
                  ),
                  
                  const SizedBox(height: 16),
                  
                  // Description field
                  TextFormField(
                    controller: _descriptionController,
                    decoration: InputDecoration(
                      labelText: appStore.isEnglish ? 'Chapter Description' : 'وصف الفصل',
                      labelStyle: TextStyle(
                        color: isDarkMode ? Colors.white70 : Colors.black54,
                      ),
                      filled: true,
                      fillColor: isDarkMode ? Colors.grey[800] : Colors.grey[200],
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: BorderSide.none,
                      ),
                    ),
                    style: TextStyle(
                      color: isDarkMode ? Colors.white : Colors.black,
                    ),
                    maxLines: 3,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return appStore.isEnglish
                            ? 'Please enter a description'
                            : 'الرجاء إدخال وصف';
                      }
                      return null;
                    },
                  ),
                  
                  const SizedBox(height: 16),
                  
                  // Estimated read time
                  Row(
                    children: [
                      Text(
                        appStore.isEnglish ? 'Estimated Read Time (minutes):' : 'وقت القراءة المقدر (دقائق):',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: isDarkMode ? Colors.white : Colors.black,
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Slider(
                          value: _estimatedReadTime.toDouble(),
                          min: 1,
                          max: 60,
                          divisions: 59,
                          label: _estimatedReadTime.toString(),
                          onChanged: (value) {
                            setState(() {
                              _estimatedReadTime = value.round();
                            });
                          },
                          activeColor: Theme.of(context).primaryColor,
                        ),
                      ),
                      Text(
                        '$_estimatedReadTime min',
                        style: TextStyle(
                          fontSize: 16,
                          color: isDarkMode ? Colors.white : Colors.black,
                        ),
                      ),
                    ],
                  ),
                  
                  const SizedBox(height: 24),
                  
                  // Content field
                  Text(
                    appStore.isEnglish ? 'Chapter Content' : 'محتوى الفصل',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: isDarkMode ? Colors.white : Colors.black,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    appStore.isEnglish
                        ? 'Use Markdown format for rich text formatting'
                        : 'استخدم تنسيق Markdown للنص المنسق',
                    style: TextStyle(
                      fontSize: 14,
                      color: isDarkMode ? Colors.white70 : Colors.black54,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Container(
                    decoration: BoxDecoration(
                      color: isDarkMode ? Colors.grey[800] : Colors.grey[200],
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: TextFormField(
                      controller: _contentController,
                      decoration: InputDecoration(
                        hintText: appStore.isEnglish
                            ? '# Chapter Title\n\nWrite your content here...'
                            : '# عنوان الفصل\n\nاكتب المحتوى هنا...',
                        hintStyle: TextStyle(
                          color: isDarkMode ? Colors.white38 : Colors.black38,
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide: BorderSide.none,
                        ),
                        contentPadding: const EdgeInsets.all(16),
                      ),
                      style: TextStyle(
                        color: isDarkMode ? Colors.white : Colors.black,
                        fontFamily: 'Courier New',
                      ),
                      maxLines: 20,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return appStore.isEnglish
                              ? 'Please enter content'
                              : 'الرجاء إدخال المحتوى';
                        }
                        return null;
                      },
                    ),
                  ),
                  
                  const SizedBox(height: 32),
                  
                  // Save button
                  ElevatedButton(
                    onPressed: _isLoading ? null : _saveChapter,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Theme.of(context).primaryColor,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: Text(
                      appStore.isEnglish ? 'Save Chapter' : 'حفظ الفصل',
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ),
    );
  }
}