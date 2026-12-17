import 'package:crud_factories/Backend/core/controlsMessagesError/errors.dart';
import 'package:crud_factories/Backend/Global/controllers/LineSend.dart' show LineSendController;
import 'package:crud_factories/Backend/ImportGeneral/import_Processor.dart' show processImport;
import 'package:crud_factories/Backend/Providers/FactoryProvider.dart' show FactoryProvider;
import 'package:crud_factories/Backend/Providers/SectorProvider.dart' show SectorProvider;
import 'package:crud_factories/Backend/Repositories/lineSendRepository.dart';
import 'package:crud_factories/Objects/Factory.dart';
import 'package:crud_factories/Objects/LineSend.dart' show LineSend, LineSendState, cardSend;
import 'package:crud_factories/Objects/importResult.dart' show ImportResult;
import 'package:crud_factories/generated/l10n.dart' show S;
import 'package:fluent_ui/fluent_ui.dart';
import 'package:flutter/foundation.dart' hide Factory;
import 'package:intl/intl.dart';


enum SendFilter {
    date,
    company
}

enum AddLineResult {
  success,
  duplicate,
  invalidData,
  error,
}
class LineSendProvider extends ChangeNotifier {

  LineSendProvider({
    required this.factoryProvider,
    required this.sectorProvider,
  });

  final FactoryProvider factoryProvider;
  final SectorProvider sectorProvider;


  LinesendRepository? repository;

  List<LineSend> _linesSends = [];


  SendFilter selectedFilter = SendFilter.date;

  List<LineSend> selectedLines = [];
  String? selectedCamp;
  SendFilter? selectedSendFilter;

  List<LineSend> get LineSends => List.unmodifiable(_linesSends);

  Set<String> modifiedIds = {};
  int selectionVersion = 0;


  // =========================
  // LOAD
  // =========================

  Future<void>load() async {

    try {
         final data = await _repo.load();

         _linesSends = data;
         notifyListeners();
    } catch(e) {
      print("Error load: $e");
      _linesSends = [];
      notifyListeners();
    }
  }

  // =========================
  //  SETLINES
  // =========================


  void setLines(List<LineSend> data) {
    _linesSends
      ..clear()
      ..addAll(List.from(data));

    notifyListeners();
  }

  // =========================
  //  ADDLINES
  // =========================
  Future<AddLineResult> addLines(List<LineSend> lines) async {

    try {
      final newLines = <LineSend>[];

      for (final line in lines) {
        final factory = factoryProvider.factories.firstWhere(
              (f) => f.name == line.factory,
        );

        line.sector = factory.sector;

        newLines.add(line);
      }

      if (newLines.isEmpty) {
        return AddLineResult.duplicate;
      }

      await _repo.insert(newLines);

      _linesSends.addAll(newLines);

      notifyListeners();

      return AddLineResult.success;
    } catch (e) {
      print('ERROR addLines: $e');
      return AddLineResult.error;
    }
  }

  // =========================
  //  IMPORTLIST
  // =========================
  Future<ImportResult> import({
    required BuildContext context,
    required List<LineSend> linesNew,
  }) async {

    final result = ImportResult(
      entity: S.of(context).lines,
    );

    if (linesNew.isEmpty) return result;

    final lines = await _repo.load();

    final newLines = await processImport(
      newList: linesNew,
      existingList: lines,
      getKey: (l) => '${l.date}_${l.factory}',
      setId: (l, id) => l.id = id,
    );

    result.inserted = newLines.length;

    if (newLines.isNotEmpty) {
      await _repo.save(newLines);
      await load();
    }

    return result;
  }

  // =========================
  //  CLEAR
  // =========================

  void clear() {
    _linesSends.clear();
    notifyListeners();
  }

  // =========================
  // GETREPO
  // =========================

  LinesendRepository get _repo {
      final l = repository;
      if (l == null) {
        throw Exception("Repository not initialized");
      }
      return l;
  }

  // =========================
  //   DISPLAY LINESSEND
  // =========================

  List<cardSend> displayLines({String shipmentText = "",  String? sectorId}){

    final lines = (sectorId == null || sectorId == "0")
        ? _linesSends
        : _linesSends.where((e) => e.sector == sectorId).toList();

         if(selectedFilter == SendFilter.date)
        {
             final dates = lines.map((e) => e.date).toSet().toList();


             dates.sort((a, b) {
               final dateA = DateFormat('dd-MM-yyyy').parse(a);
               final dateB = DateFormat('dd-MM-yyyy').parse(b);
               return dateA.compareTo(dateB);
             });

             return [
               for (int i = 0; i < dates.length; i++)
                 cardSend(
                   title: "${shipmentText} ${i + 1}",
                   description: dates.elementAt(i),
                 ),
             ];
        }

        final Map<String, int> factoryCount = {};

        for (final line in lines) {
          factoryCount[line.factory] =
              (factoryCount[line.factory] ?? 0) + 1;
        }

        return factoryCount.entries
            .map((entry) => cardSend(
            title: entry.key,
            description: entry.value.toString()
        )).toList();
   }

  // =========================
  // CHANGE LINE
  // =========================

  void changeFilter(SendFilter filter) {
    selectedFilter = filter;
    notifyListeners();
  }

  // =========================
  // SELECT lINES
  // =========================

  void selectShipment ({
    required List<LineSend> lines,
    required String camp,
    required SendFilter filter,
     }) {

       selectedLines = List.unmodifiable(lines);
       selectedCamp = camp;
       selectedSendFilter = filter;

       selectionVersion++;

       notifyListeners();
   }

  // =========================
  // CLEAR lINES
  // =========================

  void clearSelectedShipment() {
    selectedLines = [];
    selectedCamp = null;
    selectedSendFilter = null;
    notifyListeners();
  }

  // =========================
  // EXITS LINE
  // =========================

  bool exist(LineSend line, {LineSend? exclude}) {

    return  _linesSends.any((l) {
      if (exclude != null && l.id == exclude.id) return false;
      return l.id == line.id;
    });

  }

  // ==============================
  // SECTOR HAS LINES
  // ==============================

  bool sectorHasLines ({
    required String sectorId, required List<Factory> factories
 
    }){


    if (factories.isEmpty) return false;
    
    return factories.any(
        (factory) => getLines(factory: factory.name).isNotEmpty);
  }

  // ==============================
  // SEARCH
  // ==============================

  List<LineSend> getLines({
    String? date,
    String? factory,
    String? sectorId,
  }) {
    return _linesSends.where((line) {
      return
        (sectorId == null || sectorId == "0" || line.sector == sectorId) &&
            (date == null || line.date == date) &&
            (factory == null || line.factory == factory);
    }).toList();
  }

  List<Factory> getFactories({
       required List<Factory> factories,
       required List<LineSend> lines,
       String? sectorId
       }) {



    return factories.where((factory){
       return lines.any((line) => line.factory == factory.name);
    }).toList();
  }

  LineSend? getId(String id) {

    try{
      return _linesSends.firstWhere((e) => e.id == id);
    } catch (_) {
      return null;
    }
  }

  List<cardSend> searchCards(String search,  {
  String shipmentText = "Envio",
    String? sectorId,
  }) {

      if(search.trim().isEmpty)
      {
        return displayLines(
          shipmentText: shipmentText,
          sectorId: sectorId,
        );
      }

      final text = search.toLowerCase();

      bool matchesDate(String dateStr) {
        try {
          final date = DateFormat('dd-MM-yyyy').parse(dateStr);

          final dayNoZero = DateFormat('d', 'es_ES').format(date);
          final dayWithZero = DateFormat('dd', 'es_ES').format(date);
          final month = DateFormat('MMMM', 'es_ES').format(date).toLowerCase();
          final year = DateFormat('yyyy', 'es_ES').format(date);

          final formatted1 = '$dayNoZero de $month de $year';
          final formatted2 = '$dayWithZero de $month de $year';

          return formatted1.contains(text) ||
              formatted2.contains(text) ||
              year.contains(text) ||
              dateStr.toLowerCase().contains(text);
        } catch (_) {
          return false;
        }
      }

      return displayLines(shipmentText: shipmentText).where((card) {
        if (selectedFilter == SendFilter.date) {
          return matchesDate(card.description) ||
              card.title.toLowerCase().contains(text);
        }

        return card.title.toLowerCase().contains(text) ||
            card.description.toLowerCase().contains(text);
      }).toList();


  }

  // ==============================
  // FILTERED LINES
  // ==============================
  List<LineSend> filteredLines(
      String sectorId,
      List<Factory> factories,
      ) {
    final factoryNames = factories
        .where((f) => f.sector == sectorId)
        .map((f) => f.name)
        .toSet();

    return _linesSends.where((line) {
      return factoryNames.contains(line.factory);
    }).toList();
  }

  void enrichWithFactories(List<Factory> factories) async{
    final factoryMap = {
      for (final f in factories) f.name: f.sector,
    };

    for (final line in _linesSends) {
      line.sector = factoryMap[line.factory];
    }

    notifyListeners();
  }

  // ==============================
  // UPDATE LINES
  // ==============================

  void updateLines(String id, {String? state, String? observations}) {

      final index = _linesSends.indexWhere((e) => e.id == id);
      if (index == -1) return;

      bool hasChanged = false;

      final line = _linesSends[index];

      if(state != null && line.state != state)
      {
         line.state = state;
         hasChanged = true;
      }

      if(observations != null && line.observations != observations)
      {
        line.observations = observations;
        hasChanged = true;
      }

      if (!hasChanged) return;


        modifiedIds.add(id);
      notifyListeners();
  }


  //=============================
  // SAVE CHANGES
  //==============================

  Future<bool> saveChanges() async {
    if (modifiedIds.isEmpty) return true;

    final linesToUpdate = _linesSends
        .where((l) => modifiedIds.contains(l.id))
        .toList();

    final success = await repository!.upload(linesToUpdate);

    if (success) {
      modifiedIds.clear();
      notifyListeners();
    }

    return success;
  }

  // ==============================
  // UPDATE STATES
  // ==============================

  Future<void> updateStates({
    required Set<String> sentFactories,
    required Set<String> failedFactories,
  }) async {

    for(var i = 0; i <_linesSends.length; i++)
    {
          final line = _linesSends[i];

          if (sentFactories.contains(line.factory)) {
            _linesSends[i] =
                line.copyWith(state: LineSendState.sent.name);
          } else if (failedFactories.contains(line.factory)) {
            _linesSends[i] =
                line.copyWith(state: LineSendState.returned.name);
          }
    }
    notifyListeners();
  }


  // ==============================
  // DELETE LINES STATE RETURNED
  // ==============================
  Future<DeleteResult> removeReturned({
    String? factory,
    String? date,
  }) async {
    try {
      final linesToDelete = _linesSends.where((line) {
        final isReturned = line.state == LineSendState.returned.name;
        final matchFactory =
            factory == null || line.factory == factory;
        final matchDate =
            date == null || line.date == date;

        return isReturned && matchFactory && matchDate;
      }).toList();

      if (linesToDelete.isEmpty) {
        return DeleteResult.notFound;
      }

      await repository!.delete(linesToDelete);

      _linesSends.removeWhere(
            (line) => linesToDelete.any((deleted) => deleted.id == line.id),
      );

      modifiedIds.removeWhere(
            (id) => linesToDelete.any((line) => line.id == id),
      );

      notifyListeners();

      return DeleteResult.success;

    } catch (_) {
      return DeleteResult.error;
    }
  }
  // =========================
  //  RELOAD REPO
  // =========================

  Future<void> setRepositoryAndReload(LinesendRepository repo) async {
    repository = repo;
    _linesSends = [];
    notifyListeners();

    await load();
  }

}
