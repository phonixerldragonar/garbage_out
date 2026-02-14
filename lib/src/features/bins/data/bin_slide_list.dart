import 'package:garbage_out/src/features/bins/domain/slide_image_quote.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
part 'bin_slide_list.g.dart';

List<SlideImageQuote> binSlideList = [
  SlideImageQuote(
    backgroundImage: 'assets/images/trash_man.jpg',
    quote:
        'There is no such thing as away. When we throw anything away it must go somewhere.',
    author: 'Annie Leonard',
  ),
  SlideImageQuote(
    backgroundImage: 'assets/images/trash_recycle.jpg',
    quote: 'The most dangerous kind of waste is the waste we do not recognize.',
    author: 'Shigeo Shingo',
  ),
  SlideImageQuote(
    backgroundImage: 'assets/images/trash_trash.jpg',
    quote:
        'We live in a disposable society. It’s easier to throw things out than to fix them.',
    author: 'Neil LaBute',
  ),
];

@riverpod
List<SlideImageQuote> binSlideListItem(ref) => binSlideList;
