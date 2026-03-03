// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// AutoRouterGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

part of 'app_router.dart';

/// generated route for
/// [DetailScreen]
class DetailRoute extends PageRouteInfo<DetailRouteArgs> {
  DetailRoute({Key? key, required int id, List<PageRouteInfo>? children})
    : super(
        DetailRoute.name,
        args: DetailRouteArgs(key: key, id: id),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'DetailRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<DetailRouteArgs>(
        orElse: () => DetailRouteArgs(id: pathParams.getInt('id')),
      );
      return DetailScreen(key: args.key, id: args.id);
    },
  );
}

class DetailRouteArgs {
  const DetailRouteArgs({this.key, required this.id});

  final Key? key;

  final int id;

  @override
  String toString() {
    return 'DetailRouteArgs{key: $key, id: $id}';
  }
}

/// generated route for
/// [HomeScreen]
class HomeRoute extends PageRouteInfo<void> {
  const HomeRoute({List<PageRouteInfo>? children})
    : super(HomeRoute.name, initialChildren: children);

  static const String name = 'HomeRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const HomeScreen();
    },
  );
}

/// generated route for
/// [IngredientFormScreen]
class IngredientFormRoute extends PageRouteInfo<IngredientFormRouteArgs> {
  IngredientFormRoute({
    Key? key,
    String rawText = '',
    List<PageRouteInfo>? children,
  }) : super(
         IngredientFormRoute.name,
         args: IngredientFormRouteArgs(key: key, rawText: rawText),
         rawPathParams: {'rawText': rawText},
         initialChildren: children,
       );

  static const String name = 'IngredientFormRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<IngredientFormRouteArgs>(
        orElse: () => IngredientFormRouteArgs(
          rawText: pathParams.getString('rawText', ''),
        ),
      );
      return IngredientFormScreen(key: args.key, rawText: args.rawText);
    },
  );
}

class IngredientFormRouteArgs {
  const IngredientFormRouteArgs({this.key, this.rawText = ''});

  final Key? key;

  final String rawText;

  @override
  String toString() {
    return 'IngredientFormRouteArgs{key: $key, rawText: $rawText}';
  }
}

/// generated route for
/// [ResultScreen]
class ResultRoute extends PageRouteInfo<ResultRouteArgs> {
  ResultRoute({
    Key? key,
    required IngredientEntity entity,
    List<PageRouteInfo>? children,
  }) : super(
         ResultRoute.name,
         args: ResultRouteArgs(key: key, entity: entity),
         initialChildren: children,
       );

  static const String name = 'ResultRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<ResultRouteArgs>();
      return ResultScreen(key: args.key, entity: args.entity);
    },
  );
}

class ResultRouteArgs {
  const ResultRouteArgs({this.key, required this.entity});

  final Key? key;

  final IngredientEntity entity;

  @override
  String toString() {
    return 'ResultRouteArgs{key: $key, entity: $entity}';
  }
}

/// generated route for
/// [ScannerScreen]
class ScannerRoute extends PageRouteInfo<void> {
  const ScannerRoute({List<PageRouteInfo>? children})
    : super(ScannerRoute.name, initialChildren: children);

  static const String name = 'ScannerRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const ScannerScreen();
    },
  );
}
