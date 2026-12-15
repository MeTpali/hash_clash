import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hash_clash/core/widgets/types/encryption_type.dart';
import 'package:hash_clash/presentation/home/providers/text/text_notifier.dart';
import 'package:hash_clash/presentation/home/providers/text/text_state.dart';
import 'package:hash_clash/repositories/texts_repository.dart';

void main() {
  late Dio dio;
  late TextNotifier notifier;
  late int statusCode;
  late List<RequestOptions> requests;

  setUp(() {
    statusCode = 201;
    requests = [];
    dio = Dio(BaseOptions(baseUrl: 'http://localhost/api/v1'));
    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) {
          requests.add(options);
          final response = Response<Map<String, dynamic>>(
            requestOptions: options,
            statusCode: statusCode,
            data: {
              'id': 42,
              'user_id': 7,
              'encryption_type': 'rsa',
              'text': 'Saved text',
              'is_active': true,
              'created_at': '2026-12-16T12:00:00',
            },
          );
          if (statusCode >= 400) {
            handler.reject(
              DioException(
                requestOptions: options,
                response: response,
                type: DioExceptionType.badResponse,
              ),
            );
          } else {
            handler.resolve(response);
          }
        },
      ),
    );
    notifier = TextNotifier(textsRepository: TextsRepository(dio));
  });

  tearDown(() {
    notifier.dispose();
    dio.close(force: true);
  });

  test('HTTP 201 completes creation and another text can be created', () async {
    notifier.startAdding(7);
    notifier.setText('First text');

    expect(await notifier.createText(), isTrue);
    expect(notifier.state, isA<UpdatingTextState>());

    notifier.startAdding(7);
    expect(notifier.state.mapOrNull(adding: (s) => s.text.text), isEmpty);
    notifier.setText('Second text');
    expect(await notifier.createText(), isTrue);
    expect(requests, hasLength(2));
    expect((requests.last.data as Map<String, dynamic>)['text'], 'Second text');
  });

  test('failed creation preserves the draft and allows retry', () async {
    notifier.startAdding(7);
    notifier.setText('Draft text');
    notifier.setEncryptionType(EncryptionType.rsa);
    final draft = notifier.state;
    statusCode = 500;

    expect(await notifier.createText(), isFalse);
    expect(notifier.state, draft);

    statusCode = 201;
    expect(await notifier.createText(), isTrue);
    final body = requests.last.data as Map<String, dynamic>;
    expect(body['text'], 'Draft text');
    expect(body['encryption_type'], 'rsa');
    expect(body['user_id'], 7);
  });

  test('failed update preserves edits and allows retry', () async {
    notifier.startAdding(7);
    notifier.setText('Original text');
    expect(await notifier.createText(), isTrue);
    notifier.setText('Edited text');
    final edited = notifier.state;
    statusCode = 500;

    expect(await notifier.updateText(), isFalse);
    expect(notifier.state, edited);

    statusCode = 200;
    expect(await notifier.updateText(), isTrue);
    expect(requests.last.method, 'PUT');
    expect(requests.last.path, '/texts/42');
    expect((requests.last.data as Map<String, dynamic>)['text'], 'Edited text');
  });
}
