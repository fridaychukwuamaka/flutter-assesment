// dart format width=80

/// GENERATED CODE - DO NOT MODIFY BY HAND
/// *****************************************************
///  FlutterGen
/// *****************************************************

// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: deprecated_member_use,directives_ordering,implicit_dynamic_list_literal,unnecessary_import

import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_svg/flutter_svg.dart' as _svg;
import 'package:vector_graphics/vector_graphics.dart' as _vg;

class $GoogleFontsGen {
  const $GoogleFontsGen();

  /// File path: google_fonts/PublicSans-Black.ttf
  String get publicSansBlack => 'google_fonts/PublicSans-Black.ttf';

  /// File path: google_fonts/PublicSans-Bold.ttf
  String get publicSansBold => 'google_fonts/PublicSans-Bold.ttf';

  /// File path: google_fonts/PublicSans-ExtraBold.ttf
  String get publicSansExtraBold => 'google_fonts/PublicSans-ExtraBold.ttf';

  /// File path: google_fonts/PublicSans-Medium.ttf
  String get publicSansMedium => 'google_fonts/PublicSans-Medium.ttf';

  /// File path: google_fonts/PublicSans-Regular.ttf
  String get publicSansRegular => 'google_fonts/PublicSans-Regular.ttf';

  /// File path: google_fonts/PublicSans-SemiBold.ttf
  String get publicSansSemiBold => 'google_fonts/PublicSans-SemiBold.ttf';

  /// List of all assets
  List<String> get values => [
    publicSansBlack,
    publicSansBold,
    publicSansExtraBold,
    publicSansMedium,
    publicSansRegular,
    publicSansSemiBold,
  ];
}

class $AssetsIconsGen {
  const $AssetsIconsGen();

  /// File path: assets/icons/building.svg
  SvgGenImage get building =>
      const SvgGenImage.vec('assets/icons/building.svg');

  /// File path: assets/icons/dermis.svg
  SvgGenImage get dermis => const SvgGenImage.vec('assets/icons/dermis.svg');

  /// File path: assets/icons/ear.svg
  SvgGenImage get ear => const SvgGenImage.vec('assets/icons/ear.svg');

  /// File path: assets/icons/filter.svg
  SvgGenImage get filter => const SvgGenImage.vec('assets/icons/filter.svg');

  /// File path: assets/icons/heart.svg
  SvgGenImage get heart => const SvgGenImage.vec('assets/icons/heart.svg');

  /// File path: assets/icons/joint.svg
  SvgGenImage get joint => const SvgGenImage.vec('assets/icons/joint.svg');

  /// File path: assets/icons/lungs.svg
  SvgGenImage get lungs => const SvgGenImage.vec('assets/icons/lungs.svg');

  /// File path: assets/icons/menu_board.svg
  SvgGenImage get menuBoard =>
      const SvgGenImage.vec('assets/icons/menu_board.svg');

  /// File path: assets/icons/stethoscope.svg
  SvgGenImage get stethoscope =>
      const SvgGenImage.vec('assets/icons/stethoscope.svg');

  /// File path: assets/icons/stomach.svg
  SvgGenImage get stomach => const SvgGenImage.vec('assets/icons/stomach.svg');

  /// File path: assets/icons/teeth.svg
  SvgGenImage get teeth => const SvgGenImage.vec('assets/icons/teeth.svg');

  /// List of all assets
  List<SvgGenImage> get values => [
    building,
    dermis,
    ear,
    filter,
    heart,
    joint,
    lungs,
    menuBoard,
    stethoscope,
    stomach,
    teeth,
  ];
}

class Assets {
  const Assets._();

  static const $AssetsIconsGen icons = $AssetsIconsGen();
  static const $GoogleFontsGen googleFonts = $GoogleFontsGen();
}

class SvgGenImage {
  const SvgGenImage(this._assetName, {this.size, this.flavors = const {}})
    : _isVecFormat = false;

  const SvgGenImage.vec(this._assetName, {this.size, this.flavors = const {}})
    : _isVecFormat = true;

  final String _assetName;
  final Size? size;
  final Set<String> flavors;
  final bool _isVecFormat;

  _svg.SvgPicture svg({
    Key? key,
    bool matchTextDirection = false,
    AssetBundle? bundle,
    String? package,
    double? width,
    double? height,
    BoxFit fit = BoxFit.contain,
    AlignmentGeometry alignment = Alignment.center,
    bool allowDrawingOutsideViewBox = false,
    WidgetBuilder? placeholderBuilder,
    String? semanticsLabel,
    bool excludeFromSemantics = false,
    _svg.SvgTheme? theme,
    _svg.ColorMapper? colorMapper,
    ColorFilter? colorFilter,
    Clip clipBehavior = Clip.hardEdge,
    @deprecated Color? color,
    @deprecated BlendMode colorBlendMode = BlendMode.srcIn,
    @deprecated bool cacheColorFilter = false,
  }) {
    final _svg.BytesLoader loader;
    if (_isVecFormat) {
      loader = _vg.AssetBytesLoader(
        _assetName,
        assetBundle: bundle,
        packageName: package,
      );
    } else {
      loader = _svg.SvgAssetLoader(
        _assetName,
        assetBundle: bundle,
        packageName: package,
        theme: theme,
        colorMapper: colorMapper,
      );
    }
    return _svg.SvgPicture(
      loader,
      key: key,
      matchTextDirection: matchTextDirection,
      width: width,
      height: height,
      fit: fit,
      alignment: alignment,
      allowDrawingOutsideViewBox: allowDrawingOutsideViewBox,
      placeholderBuilder: placeholderBuilder,
      semanticsLabel: semanticsLabel,
      excludeFromSemantics: excludeFromSemantics,
      colorFilter:
          colorFilter ??
          (color == null ? null : ColorFilter.mode(color, colorBlendMode)),
      clipBehavior: clipBehavior,
      cacheColorFilter: cacheColorFilter,
    );
  }

  String get path => _assetName;

  String get keyName => _assetName;
}
