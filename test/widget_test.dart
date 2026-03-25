
import 'package:flutter_test/flutter_test.dart';
import 'package:myapp/main.dart';
import 'package:network_image_mock/network_image_mock.dart';

void main() {
  testWidgets('Welcome screen test', (WidgetTester tester) async {
    // Mock the network image to prevent network errors in the test.
    mockNetworkImagesFor(() async {
      // Build our app and trigger a frame.
      await tester.pumpWidget(const StudioMochiApp());

      // Verify that the welcome screen shows the title.
      expect(find.text('Bienvenido'), findsOneWidget);
      expect(find.text('0'), findsNothing);
    });
  });
}
