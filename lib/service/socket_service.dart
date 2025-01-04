import 'package:flutter/foundation.dart';
import 'package:flutter_project_quiz_app/helper/shared_prefe/shared_prefe.dart';
import 'package:flutter_project_quiz_app/service/api_url.dart';
import 'package:flutter_project_quiz_app/utils/app_const/app_const.dart';
import 'package:flutter_project_quiz_app/view/screens/1v1_screen/one_vs_one_controller/one_vs_one_controller.dart';
import 'package:flutter_project_quiz_app/view/screens/quiz_screen/quiz_controller/quiz_controller.dart';
import 'package:get/get.dart';
import 'package:socket_io_client/socket_io_client.dart' as io;

class SocketApi {
  // Singleton instance
  static final SocketApi _instance = SocketApi._internal();
  factory SocketApi() => _instance;

  // Private constructor for singleton
  SocketApi._internal();

  static late io.Socket socket;
  static bool _isInitialized = false;
  static bool _isConnecting = false;

  ///<------------------------- Socket Initialization with dynamic User ID ------------------------->
  static Future<void> init() async {
    if (_isInitialized || _isConnecting)
      return; // Prevent multiple initializations
    _isConnecting = true;

    String userId = await SharePrefsHelper.getString(AppConstants.userId);
    if (userId.isEmpty || userId == "null") {
      debugPrint("User ID is empty or null. Socket not initialized.");
      _isConnecting = false;
      return;
    }

    socket = io.io(
      ApiUrl.socketUrl(id: userId),
      io.OptionBuilder()
          .setTransports(['websocket']) // Use websocket transport
          .setReconnectionAttempts(5) // Number of reconnection attempts
          .setReconnectionDelay(
              1000) // Delay between attempts in milliseconds (1 second)
          .setTimeout(5000) // Connection timeout in milliseconds (5 seconds)
          .build(),
    );

    _setupListeners(); // Set up core listeners
    _isInitialized = true;
    _isConnecting = false;
    debugPrint('Socket initialized for User ID: $userId');
  }

  ///<------------------------- Core Socket Listeners ------------------------->
  static void _setupListeners() {
    socket.onConnect((_) {
      debugPrint('Socket connected successfully.');

      final QuizController quizController = Get.find<QuizController>();
      final OneVOneController oneVOneController = Get.find<OneVOneController>();

      oneVOneController.chakeSocketConnection(isConnecting: true);

      // Get the controller and call methods

      quizController.isSocketConnected.value = true;
      quizController.isSocketConnected.refresh();
      quizController.startQuiz();
      quizController.listenNewNotification();
      //  quizController.rejectInvitationListener();
    });

    socket.onDisconnect((_) {
      debugPrint('Socket disconnected. Attempting to reconnect...');
      final OneVOneController oneVOneController = Get.find<OneVOneController>();

      oneVOneController.chakeSocketConnection(isConnecting: false);
    });

    socket.onConnectError((error) {
      debugPrint('Connection Error: $error');
      final OneVOneController oneVOneController = Get.find<OneVOneController>();

      oneVOneController.chakeSocketConnection(isConnecting: false);
    });

    socket.onError((error) {
      debugPrint('Socket Error: $error');
      final OneVOneController oneVOneController = Get.find<OneVOneController>();

      oneVOneController.chakeSocketConnection(isConnecting: false);
    });

    socket.on('unauthorized', (data) {
      debugPrint('Unauthorized access: $data');
    });

    socket.onReconnect((_) {
      debugPrint('Socket reconnected.');
      final OneVOneController oneVOneController = Get.find<OneVOneController>();

      oneVOneController.chakeSocketConnection(isConnecting: false);
    });

    socket.onReconnectAttempt((attempt) {
      debugPrint('Reconnect attempt #$attempt');
      final OneVOneController oneVOneController = Get.find<OneVOneController>();

      oneVOneController.chakeSocketConnection(isConnecting: false);
    });

    socket.onReconnectError((error) {
      debugPrint('Reconnect Error: $error');
      final OneVOneController oneVOneController = Get.find<OneVOneController>();

      oneVOneController.chakeSocketConnection(isConnecting: false);
    });

    socket.onReconnectFailed((_) {
      debugPrint('Reconnection failed.');
      final OneVOneController oneVOneController = Get.find<OneVOneController>();

      oneVOneController.chakeSocketConnection(isConnecting: false);
    });
  }

  ///<------------------------- Event Listener Management ------------------------->
  static void addEventListener(String eventName, Function(dynamic) handler) {
    if (!socket.hasListeners(eventName)) {
      socket.on(eventName, handler);
      debugPrint('Listener added for event: $eventName');
    }
  }

  static void removeEventListener(String eventName) {
    if (socket.hasListeners(eventName)) {
      socket.off(eventName);
      debugPrint('Listener removed for event: $eventName');
    }
  }

  ///<------------------------- Send Events with Acknowledgment ------------------------->
  static void sendEvent(String eventName, dynamic data,
      {Function(dynamic)? ack}) {
    if (socket.connected) {
      socket.emitWithAck(eventName, data, ack: (response) {
        if (ack != null) {
          ack(response); // Call acknowledgment callback if provided
        }
      });
      debugPrint('Event sent: $eventName with data: $data');
    } else {
      debugPrint('Socket not connected. Cannot send event: $eventName');
    }
  }

  ///<------------------------- Disconnect and Cleanup ------------------------->
  static void disconnect() {
    if (_isInitialized) {
      socket.disconnect();
      debugPrint('Socket disconnected.');
      _isInitialized = false;
    }
  }
}
