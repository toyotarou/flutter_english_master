import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../controllers/controllers_mixin.dart';
import '../model/english_word_model.dart';
import 'parts/icon_fadeout_overlay.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key, required this.englishWordList, required this.englishWordMap});

  final List<EnglishWordModel> englishWordList;
  final Map<String, List<EnglishWordModel>> englishWordMap;

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> with ControllersMixin<HomeScreen> {
  List<EnglishWordModel> _randomFour = <EnglishWordModel>[];
  EnglishWordModel? _randomOne;

  final GlobalKey _wordDisplayKey = GlobalKey();

  ///
  void _pickRandom() {
    final List<EnglishWordModel> shuffled = <EnglishWordModel>[...widget.englishWordList]..shuffle(Random());
    _randomFour = shuffled.take(4).toList();
    _randomOne = _randomFour.isNotEmpty ? _randomFour[Random().nextInt(_randomFour.length)] : null;

    // ignore: always_specify_types
    Future(() => appParamNotifier.setQuestionNum());
  }

  ///
  @override
  void initState() {
    super.initState();
    _pickRandom();
  }

  ///
  @override
  void didUpdateWidget(HomeScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.englishWordList != widget.englishWordList) {
      _pickRandom();
    }
  }

  ///
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: (_randomFour.isEmpty)
          ? const SizedBox()
          : SafeArea(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: DefaultTextStyle(
                  style: const TextStyle(fontSize: 12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      const SizedBox(height: 50),

                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 50),
                        child: Column(
                          children: <Widget>[
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: <Widget>[Text('Question: ${appParamState.questionNum}'), Text(_randomOne!.grade)],
                            ),

                            const SizedBox(height: 5),

                            Container(
                              key: _wordDisplayKey,
                              width: double.infinity,
                              height: 100,

                              decoration: BoxDecoration(border: Border.all(color: Colors.white.withValues(alpha: 0.5))),

                              child: Center(child: Text(_randomOne!.english, style: const TextStyle(fontSize: 20))),
                            ),

                            const SizedBox(height: 50),

                            Column(
                              children: _randomFour.map((EnglishWordModel e) {
                                return GestureDetector(
                                  onTap: () {
                                    if (_randomOne!.japanese == e.japanese) {
                                      iconFadeoutOverlay(
                                        context: context,
                                        targetKey: _wordDisplayKey,

                                        icon: Icon(
                                          Icons.circle_outlined,
                                          color: Colors.greenAccent.withOpacity(0.4),
                                          size: 100,
                                        ),

                                        overlayWidth: 120,
                                      );

                                      appParamNotifier.setMatchNum();
                                    } else {
                                      iconFadeoutOverlay(
                                        context: context,
                                        targetKey: _wordDisplayKey,
                                        icon: Icon(Icons.close, color: Colors.redAccent.withOpacity(0.4), size: 100),

                                        overlayWidth: 120,
                                      );
                                    }

                                    setState(_pickRandom);
                                  },
                                  child: Container(
                                    width: double.infinity,
                                    height: 40,
                                    margin: const EdgeInsets.symmetric(vertical: 10),

                                    decoration: BoxDecoration(
                                      border: Border.all(color: Colors.white.withValues(alpha: 0.5)),
                                    ),

                                    child: Center(child: Text(e.japanese)),
                                  ),
                                );
                              }).toList(),
                            ),

                            const SizedBox(height: 50),

                            DefaultTextStyle(
                              style: const TextStyle(fontSize: 12),
                              child: Container(
                                decoration: BoxDecoration(
                                  border: Border(bottom: BorderSide(color: Colors.white.withOpacity(0.3))),
                                ),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: <Widget>[const Text('正解数：'), Text(appParamState.matchNum.toString())],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
    );
  }
}
