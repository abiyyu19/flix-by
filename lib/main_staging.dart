import 'package:flix_by/app/app.dart';
import 'package:flix_by/bootstrap.dart';

Future<void> main() async {
  await bootstrap(() => const App());
}
