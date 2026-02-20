
23
D/AudioTrack(24094): wirte set SP_FOREGROUND
2
D/FlutterWebRTCPlugin(24094): CameraEventsHandler.onCameraOpening: cameraName=0
I/ActivityThread(24094): smart_link is  not supported!!!
I/gralloc4(24094): register: id=1e80000176f
I/gralloc4(24094): register: id=1e800001770
I/gralloc4(24094): register: id=1e800001771
I/gralloc4(24094): register: id=1e800001772
I/flutter (24094): ┌───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────
I/flutter (24094): │ #0   AppLogger.i (package:live_stream_app/core/utils/logger.dart:21:13)
logger.dart:21
I/flutter (24094): │ #1   main (package:live_stream_app/main.dart:22:13)
main.dart:22
I/flutter (24094): ├┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄
I/flutter (24094): │ 16:16:36.954 (+0:00:00.006067)
I/flutter (24094): ├┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄
I/flutter (24094): │ 💡 🚀 Live Stream App Initialized
I/flutter (24094): └───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────
E/CameraCaptureSession(24094): Session 0: Failed to create capture session; configuration failed
D/VideoFilterProcessor(24094): Capturer started: false
D/FlutterWebRTCPlugin(24094): CameraEventsHandler.onFirstFrameAvailable
D/VideoFilterProcessor(24094): Capturer started: true
I/gralloc4(24094): register: id=1e800001773
I/gralloc4(24094): register: id=1e800001774
I/gralloc4(24094): register: id=1e800001775
I/gralloc4(24094): register: id=1e800001776
I/gralloc4(24094): register: id=1e800001777
D/FlutterWebRTCPlugin(24094): CameraEventsHandler.onFirstFrameAvailable
I/gralloc4(24094): register: id=1e800001778
D/FlutterWebRTCPlugin(24094): CameraEventsHandler.onCameraOpening: cameraName=0
I/gralloc4(24094): unregister: id=1e800001778
I/gralloc4(24094): unregister: id=1e800001773
I/gralloc4(24094): unregister: id=1e800001774
I/gralloc4(24094): unregister: id=1e800001775
I/gralloc4(24094): unregister: id=1e800001776
E/CameraCaptureSession(24094): Session 0: Exception while stopping repeating: 
E/CameraCaptureSession(24094): android.hardware.camera2.CameraAccessException: CAMERA_ERROR (3): cancelRequest:459: Camera 0: Error clearing streaming request: Function not implemented (-38)
E/CameraCaptureSession(24094): 	at android.hardware.camera2.CameraManager.throwAsPublicException(CameraManager.java:1065)
E/CameraCaptureSession(24094): 	at android.hardware.camera2.impl.ICameraDeviceUserWrapper.cancelRequest(ICameraDeviceUserWrapper.java:99)
E/CameraCaptureSession(24094): 	at android.hardware.camera2.impl.CameraDeviceImpl.stopRepeating(CameraDeviceImpl.java:1251)
E/CameraCaptureSession(24094): 	at android.hardware.camera2.impl.CameraCaptureSessionImpl.close(CameraCaptureSessionImpl.java:578)
E/CameraCaptureSession(24094): 	at android.hardware.camera2.impl.CameraCaptureSessionImpl$2.onDisconnected(CameraCaptureSessionImpl.java:789)
E/CameraCaptureSession(24094): 	at android.hardware.camera2.impl.CameraDeviceImpl$7.run(CameraDeviceImpl.java:245)
E/CameraCaptureSession(24094): 	at android.os.Handler.handleCallback(Handler.java:938)
E/CameraCaptureSession(24094): 	at android.os.Handler.dispatchMessage(Handler.java:99)
E/CameraCaptureSession(24094): 	at android.os.Looper.loop(Looper.java:223)
E/CameraCaptureSession(24094): 	at android.os.HandlerThread.run(HandlerThread.java:67)
E/CameraCaptureSession(24094): Caused by: android.os.ServiceSpecificException: cancelRequest:459: Camera 0: Error clearing streaming request: Function not implemented (-38) (code 10)
E/CameraCaptureSession(24094): 	at android.os.Parcel.createExceptionOrNull(Parcel.java:2387)
E/CameraCaptureSession(24094): 	at android.os.Parcel.createException(Parcel.java:2357)
E/CameraCaptureSession(24094): 	at android.os.Parcel.readException(Parcel.java:2340)
E/CameraCaptureSession(24094): 	at android.os.Parcel.readException(Parcel.java:2282)
E/CameraCaptureSession(24094): 	at android.hardware.camera2.ICameraDeviceUser$Stub$Proxy.cancelRequest(ICameraDeviceUser.java:732)
E/CameraCaptureSession(24094): 	at android.hardware.camera2.impl.ICameraDeviceUserWrapper.cancelRequest(ICameraDeviceUserWrapper.java:97)
E/CameraCaptureSession(24094): 	... 8 more
D/FlutterWebRTCPlugin(24094): CameraEventsHandler.onCameraDisconnected
D/VideoFilterProcessor(24094): Capturer stopped
D/FlutterWebRTCPlugin(24094): CameraEventsHandler.onFirstFrameAvailable
D/VideoFilterProcessor(24094): Capturer started: true
I/gralloc4(24094): register: id=1e800001779
I/gralloc4(24094): register: id=1e80000177a
I/gralloc4(24094): register: id=1e80000177b
I/gralloc4(24094): register: id=1e80000177c
I/gralloc4(24094): register: id=1e80000177d
D/FlutterWebRTCPlugin(24094): CameraEventsHandler.onFirstFrameAvailable
I/gralloc4(24094): register: id=1e80000177e
I/gralloc4(24094): register: id=1e80000177f
D/InputConnectionAdaptor(24094): The input method toggled cursor monitoring on
I/gralloc4(24094): register: id=1e800001783
I/flutter (24094): ┌───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────
I/flutter (24094): │ #0   AppLogger.i (package:live_stream_app/core/utils/logger.dart:21:13)
logger.dart:21
I/flutter (24094): │ #1   LiveStreamBloc._onCreateLiveStream (package:live_stream_app/features/live_streaming/presentation/bloc/live_stream_bloc.dart:28:15)
live_stream_bloc.dart:28
I/flutter (24094): ├┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄
I/flutter (24094): │ 16:16:42.416 (+0:00:05.468511)
I/flutter (24094): ├┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄
I/flutter (24094): │ 💡 📱 Creating live stream: hhhh
I/flutter (24094): └───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────
I/flutter (24094): ┌───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────
I/flutter (24094): │ #0   AppLogger.i (package:live_stream_app/core/utils/logger.dart:21:13)
logger.dart:21
I/flutter (24094): │ #1   LiveStreamService.createLiveStream (package:live_stream_app/services/live_stream_service.dart:20:17)
live_stream_service.dart:20
I/flutter (24094): ├┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄
I/flutter (24094): │ 16:16:42.421 (+0:00:05.473122)
I/flutter (24094): ├┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄
I/flutter (24094): │ 💡 📡 Creating live stream: hhhh
I/flutter (24094): └───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────
I/flutter (24094): *** Request ***
I/flutter (24094): uri: https://taller.ourshop.work/api/v1/streams
I/flutter (24094): method: POST
I/flutter (24094): responseType: ResponseType.json
I/flutter (24094): followRedirects: true
I/flutter (24094): persistentConnection: true
I/flutter (24094): connectTimeout: 0:00:30.000000
I/flutter (24094): sendTimeout: null
I/flutter (24094): receiveTimeout: 0:00:30.000000
I/flutter (24094): receiveDataWhenStatusError: true
I/flutter (24094): extra: {}
I/flutter (24094): headers:
I/flutter (24094):  Content-Type: application/json
I/flutter (24094):  Accept: application/json
I/flutter (24094): data:
I/flutter (24094): {title: hhhh}
I/flutter (24094): 
I/flutter (24094): *** Response ***
I/flutter (24094): uri: https://taller.ourshop.work/api/v1/streams
I/flutter (24094): statusCode: 200
I/flutter (24094): headers:
I/flutter (24094):  connection: keep-alive
I/flutter (24094):  content-type: application/json
I/flutter (24094):  date: Thu, 22 Jan 2026 21:16:43 GMT
I/flutter (24094):  vary: Origin
I/flutter (24094): 	Access-Control-Request-Method
I/flutter (24094): 	Access-Control-Request-Headers
I/flutter (24094):  content-length: 236
I/flutter (24094):  server: nginx/1.24.0 (Ubuntu)
I/flutter (24094): Response Text:
I/flutter (24094): {"id":"725d948e-4d71-42db-a877-0a5abcd6b84c","streamKey":"3784366517594c26a5b234552fa5d1ec","hlsUrl":null,"title":"hhhh","description":null,"status":"CREATED","createdAt":"2026-01-22T21:16:43.314711357Z","startedAt":null,"endedAt":null}
I/flutter (24094): 
I/flutter (24094): ┌───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────
I/flutter (24094): │ #0   AppLogger.i (package:live_stream_app/core/utils/logger.dart:21:13)
logger.dart:21
I/flutter (24094): │ #1   LiveStreamService.createLiveStream (package:live_stream_app/services/live_stream_service.dart:30:17)
live_stream_service.dart:30
I/flutter (24094): ├┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄
I/flutter (24094): │ 16:16:43.427 (+0:00:06.479017)
I/flutter (24094): ├┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄
I/flutter (24094): │ 💡 ✅ Live stream created successfully
I/flutter (24094): └───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────
I/flutter (24094): ┌───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────
I/flutter (24094): │ #0   AppLogger.i (package:live_stream_app/core/utils/logger.dart:21:13)
logger.dart:21
I/flutter (24094): │ #1   LiveStreamBloc._onCreateLiveStream (package:live_stream_app/features/live_streaming/presentation/bloc/live_stream_bloc.dart:36:17)
live_stream_bloc.dart:36
I/flutter (24094): ├┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄
I/flutter (24094): │ 16:16:43.449 (+0:00:06.501458)
I/flutter (24094): ├┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄
I/flutter (24094): │ 💡 ✅ Live stream created: 725d948e-4d71-42db-a877-0a5abcd6b84c
I/flutter (24094): └───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────
I/flutter (24094): ┌───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────
I/flutter (24094): │ #0   AppLogger.i (package:live_stream_app/core/utils/logger.dart:21:13)
logger.dart:21
I/flutter (24094): │ #1   WebRTCBloc._onInitializeWebRTC (package:live_stream_app/features/live_streaming/presentation/bloc/webrtc_bloc.dart:42:15)
webrtc_bloc.dart:42
I/flutter (24094): ├┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄
I/flutter (24094): │ 16:16:43.497 (+0:00:06.549224)
I/flutter (24094): ├┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄
I/flutter (24094): │ 💡 📱 Initializing WebRTC
I/flutter (24094): └───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────
I/flutter (24094): ┌───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────
I/flutter (24094): │ #0   AppLogger.i (package:live_stream_app/core/utils/logger.dart:21:13)
logger.dart:21
I/flutter (24094): │ #1   WebRTCService.getIceServers (package:live_stream_app/services/webrtc_service.dart:20:17)
webrtc_service.dart:20
I/flutter (24094): ├┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄
I/flutter (24094): │ 16:16:43.499 (+0:00:06.551568)
I/flutter (24094): ├┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄
I/flutter (24094): │ 💡 📡 Getting ICE servers
I/flutter (24094): └───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────
I/flutter (24094): *** Request ***
I/flutter (24094): uri: https://taller.ourshop.work/api/v1/webrtc/ice-servers
I/flutter (24094): method: GET
I/flutter (24094): responseType: ResponseType.json
I/flutter (24094): followRedirects: true
I/flutter (24094): persistentConnection: true
I/flutter (24094): connectTimeout: 0:00:30.000000
I/flutter (24094): sendTimeout: null
I/flutter (24094): receiveTimeout: 0:00:30.000000
I/flutter (24094): receiveDataWhenStatusError: true
I/flutter (24094): extra: {}
I/flutter (24094): headers:
I/flutter (24094):  Content-Type: application/json
I/flutter (24094):  Accept: application/json
I/flutter (24094): data:
I/flutter (24094): null
I/flutter (24094): 
I/flutter (24094): *** Response ***
I/flutter (24094): uri: https://taller.ourshop.work/api/v1/webrtc/ice-servers
I/flutter (24094): statusCode: 200
I/flutter (24094): headers:
I/flutter (24094):  connection: keep-alive
I/flutter (24094):  content-type: application/json
I/flutter (24094):  date: Thu, 22 Jan 2026 21:16:43 GMT
I/flutter (24094):  vary: Origin
I/flutter (24094): 	Access-Control-Request-Method
I/flutter (24094): 	Access-Control-Request-Headers
I/flutter (24094):  content-length: 312
I/flutter (24094):  server: nginx/1.24.0 (Ubuntu)
I/flutter (24094): Response Text:
I/flutter (24094): {"enabled":true,"iceServers":[{"urls":"stun:stun.l.google.com:19302"},{"urls":"stun:stun1.l.google.com:19302"},{"urls":"turn:taller.ourshop.work:3478?transport=udp","credential":"taller@333*2026","username":"ourshop"}],"turnAvailable":true,"turnCredentials":{"username":"ourshop","credential":"taller@333*2026"}}
I/flutter (24094): 
I/flutter (24094): ┌───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────
I/flutter (24094): │ #0   AppLogger.i (package:live_stream_app/core/utils/logger.dart:21:13)
logger.dart:21
I/flutter (24094): │ #1   WebRTCService.getIceServers (package:live_stream_app/services/webrtc_service.dart:33:17)
webrtc_service.dart:33
I/flutter (24094): ├┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄
I/flutter (24094): │ 16:16:43.790 (+0:00:06.842790)
I/flutter (24094): ├┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄
I/flutter (24094): │ 💡 ✅ Got 3 ICE servers
I/flutter (24094): └───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────
I/flutter (24094): ┌───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────
I/flutter (24094): │ #0   AppLogger.i (package:live_stream_app/core/utils/logger.dart:21:13)
logger.dart:21
I/flutter (24094): │ #1   WebRTCBloc._onInitializeWebRTC (package:live_stream_app/features/live_streaming/presentation/bloc/webrtc_bloc.dart:47:17)
webrtc_bloc.dart:47
I/flutter (24094): ├┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄
I/flutter (24094): │ 16:16:43.793 (+0:00:06.845410)
I/flutter (24094): ├┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄
I/flutter (24094): │ 💡 ✅ Got 3 ICE servers
I/flutter (24094): └───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────
I/flutter (24094): ┌───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────
I/flutter (24094): │ #0   AppLogger.i (package:live_stream_app/core/utils/logger.dart:21:13)
logger.dart:21
I/flutter (24094): │ #1   WebRTCService.createPeerConnectionWithIce (package:live_stream_app/services/webrtc_service.dart:46:17)
webrtc_service.dart:46
I/flutter (24094): ├┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄
I/flutter (24094): │ 16:16:43.795 (+0:00:06.847772)
I/flutter (24094): ├┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄
I/flutter (24094): │ 💡 🔧 Creating peer connection
I/flutter (24094): └───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────
D/InputConnectionAdaptor(24094): The input method toggled cursor monitoring off
I/flutter (24094): ┌───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────
I/flutter (24094): │ #0   AppLogger.i (package:live_stream_app/core/utils/logger.dart:21:13)
logger.dart:21
I/flutter (24094): │ #1   WebRTCService.createPeerConnectionWithIce (package:live_stream_app/services/webrtc_service.dart:96:17)
webrtc_service.dart:96
I/flutter (24094): ├┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄
I/flutter (24094): │ 16:16:43.854 (+0:00:06.906330)
I/flutter (24094): ├┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄
I/flutter (24094): │ 💡 ✅ Peer connection created with monitoring
I/flutter (24094): └───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────
I/flutter (24094): ┌───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────
I/flutter (24094): │ #0   AppLogger.i (package:live_stream_app/core/utils/logger.dart:21:13)
logger.dart:21
I/flutter (24094): │ #1   WebRTCBloc._onInitializeWebRTC (package:live_stream_app/features/live_streaming/presentation/bloc/webrtc_bloc.dart:51:17)
webrtc_bloc.dart:51
I/flutter (24094): ├┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄
I/flutter (24094): │ 16:16:43.855 (+0:00:06.907805)
I/flutter (24094): ├┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄
I/flutter (24094): │ 💡 ✅ Peer connection created
I/flutter (24094): └───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────
I/flutter (24094): ┌───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────
I/flutter (24094): │ #0   AppLogger.i (package:live_stream_app/core/utils/logger.dart:21:13)
logger.dart:21
I/flutter (24094): │ #1   WebRTCBloc._onSetupMedia (package:live_stream_app/features/live_streaming/presentation/bloc/webrtc_bloc.dart:70:15)
webrtc_bloc.dart:70
I/flutter (24094): ├┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄
I/flutter (24094): │ 16:16:43.861 (+0:00:06.913776)
I/flutter (24094): ├┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄
I/flutter (24094): │ 💡 📱 Setting up media: 1920x1080@60fps
I/flutter (24094): └───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────
I/flutter (24094): ┌───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────
I/flutter (24094): │ #0   AppLogger.i (package:live_stream_app/core/utils/logger.dart:21:13)
logger.dart:21
I/flutter (24094): │ #1   WebRTCService.setupLocalMedia (package:live_stream_app/services/webrtc_service.dart:112:17)
webrtc_service.dart:112
I/flutter (24094): ├┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄
I/flutter (24094): │ 16:16:43.864 (+0:00:06.916557)
I/flutter (24094): ├┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄
I/flutter (24094): │ 💡 📷 Setting up camera and microphone
I/flutter (24094): └───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────
D/MediaConstraintsUtils(24094): mandatory constraints are not a map
D/MediaConstraintsUtils(24094): optional constraints are not an array
I/FlutterWebRTCPlugin(24094): getUserMedia(audio): mandatory: [], optional: []
I/FlutterWebRTCPlugin(24094): getUserMedia(video): ConstraintsMap{mMap={facingMode=environment, optional=[], mandatory={minHeight=1080, minFrameRate=60, minWidth=1920}}}
D/FlutterWebRTCPlugin(24094): Creating video capturer using Camera2 API.
D/FlutterWebRTCPlugin(24094): Create back camera 0 succeeded
D/FlutterWebRTCPlugin(24094):  [Android-WebRTC] Target: 1920x1080 (aspect: 1.778)
D/FlutterWebRTCPlugin(24094):  [Android-WebRTC] Actual: 1920x1080 (aspect: 1.778)
D/FlutterWebRTCPlugin(24094):  [Android-WebRTC] Aspect ratio diff: 0.000
I/FlutterWebRTCPlugin(24094):  [Android-WebRTC] Aspect ratio compatible - sin crop esperado
D/FlutterWebRTCPlugin(24094): CameraEventsHandler.waitForCameraOpen
D/FlutterWebRTCPlugin(24094): CameraEventsHandler.onCameraOpening: cameraName=0
I/gralloc4(24094): unregister: id=1e800001779
I/gralloc4(24094): unregister: id=1e80000177a
I/gralloc4(24094): unregister: id=1e80000177b
I/gralloc4(24094): unregister: id=1e80000177d
I/gralloc4(24094): unregister: id=1e80000177e
E/CameraCaptureSession(24094): Session 0: Exception while stopping repeating: 
E/CameraCaptureSession(24094): android.hardware.camera2.CameraAccessException: CAMERA_ERROR (3): cancelRequest:459: Camera 0: Error clearing streaming request: Function not implemented (-38)
E/CameraCaptureSession(24094): 	at android.hardware.camera2.CameraManager.throwAsPublicException(CameraManager.java:1065)
E/CameraCaptureSession(24094): 	at android.hardware.camera2.impl.ICameraDeviceUserWrapper.cancelRequest(ICameraDeviceUserWrapper.java:99)
E/CameraCaptureSession(24094): 	at android.hardware.camera2.impl.CameraDeviceImpl.stopRepeating(CameraDeviceImpl.java:1251)
E/CameraCaptureSession(24094): 	at android.hardware.camera2.impl.CameraCaptureSessionImpl.close(CameraCaptureSessionImpl.java:578)
E/CameraCaptureSession(24094): 	at android.hardware.camera2.impl.CameraCaptureSessionImpl$2.onDisconnected(CameraCaptureSessionImpl.java:789)
E/CameraCaptureSession(24094): 	at android.hardware.camera2.impl.CameraDeviceImpl$7.run(CameraDeviceImpl.java:245)
E/CameraCaptureSession(24094): 	at android.os.Handler.handleCallback(Handler.java:938)
E/CameraCaptureSession(24094): 	at android.os.Handler.dispatchMessage(Handler.java:99)
E/CameraCaptureSession(24094): 	at android.os.Looper.loop(Looper.java:223)
E/CameraCaptureSession(24094): 	at android.os.HandlerThread.run(HandlerThread.java:67)
E/CameraCaptureSession(24094): Caused by: android.os.ServiceSpecificException: cancelRequest:459: Camera 0: Error clearing streaming request: Function not implemented (-38) (code 10)
E/CameraCaptureSession(24094): 	at android.os.Parcel.createExceptionOrNull(Parcel.java:2387)
E/CameraCaptureSession(24094): 	at android.os.Parcel.createException(Parcel.java:2357)
E/CameraCaptureSession(24094): 	at android.os.Parcel.readException(Parcel.java:2340)
E/CameraCaptureSession(24094): 	at android.os.Parcel.readException(Parcel.java:2282)
E/CameraCaptureSession(24094): 	at android.hardware.camera2.ICameraDeviceUser$Stub$Proxy.cancelRequest(ICameraDeviceUser.java:732)
E/CameraCaptureSession(24094): 	at android.hardware.camera2.impl.ICameraDeviceUserWrapper.cancelRequest(ICameraDeviceUserWrapper.java:97)
E/CameraCaptureSession(24094): 	... 8 more
D/FlutterWebRTCPlugin(24094): CameraEventsHandler.onCameraDisconnected
D/VideoFilterProcessor(24094): Capturer stopped
D/FlutterWebRTCPlugin(24094): CameraEventsHandler.onFirstFrameAvailable
I/gralloc4(24094): register: id=1e800001784
I/gralloc4(24094): register: id=1e800001785
I/gralloc4(24094): register: id=1e800001786
I/gralloc4(24094): register: id=1e800001787
I/gralloc4(24094): register: id=1e800001788
D/FlutterWebRTCPlugin(24094): CameraEventsHandler.onFirstFrameAvailable
D/FlutterWebRTCPlugin(24094): Target: 1920x1080@60, Actual: 1920x1080@60
D/FlutterWebRTCPlugin(24094):  Conectando VideoFilterProcessor al pipeline de video
D/VideoFilterProcessor(24094): Capturer started: true
D/FlutterWebRTCPlugin(24094): MediaStream id: 76e67f8b-f741-4a5a-b9d4-a245afcf9db1
I/flutter (24094): ┌───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────
I/flutter (24094): │ #0   AppLogger.i (package:live_stream_app/core/utils/logger.dart:21:13)
logger.dart:21
I/flutter (24094): │ #1   WebRTCService.setupLocalMedia (package:live_stream_app/services/webrtc_service.dart:123:17)
webrtc_service.dart:123
I/flutter (24094): ├┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄
I/flutter (24094): │ 16:16:44.674 (+0:00:07.726066)
I/flutter (24094): ├┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄
I/flutter (24094): │ 💡 ✅ Media setup complete
I/flutter (24094): └───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────
I/Choreographer(24094): Skipped 46 frames!  The application may be doing too much work on its main thread.
I/gralloc4(24094): register: id=1e800001789
I/OpenGLRenderer(24094): Davey! duration=781ms; Flags=0, IntendedVsync=169993758633621, Vsync=169994525269621, OldestInputEvent=9223372036854775807, NewestInputEvent=0, HandleInputStart=169994532573294, AnimationStart=169994532575025, PerformTraversalsStart=169994536243371, DrawStart=169994536343794, SyncQueued=169994536412102, SyncStart=169994536631294, IssueDrawCommandsStart=169994536738371, SwapBuffers=169994539840717, FrameCompleted=169994540698371, DequeueBufferDuration=546231, QueueBufferDuration=277000, GpuCompleted=169283738101225, 
I/flutter (24094): ┌───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────
I/flutter (24094): │ #0   AppLogger.i (package:live_stream_app/core/utils/logger.dart:21:13)
logger.dart:21
I/flutter (24094): │ #1   WebRTCBloc._onSetupMedia (package:live_stream_app/features/live_streaming/presentation/bloc/webrtc_bloc.dart:94:17)
webrtc_bloc.dart:94
I/flutter (24094): ├┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄
I/flutter (24094): │ 16:16:44.703 (+0:00:07.755015)
I/flutter (24094): ├┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄
I/flutter (24094): │ 💡 ✅ Media setup complete
I/flutter (24094): └───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────
W/FlutterWebRTCPlugin(24094): FlutterRTCVideoRenderer.setVideoTrack, set video track to c824b9c1-75f0-4ff5-8a86-ddbbb35d3f52
I/gralloc4(24094): register: id=1e80000178a
D/ImageReaderSurfaceProducer(24094): ImageTextureEntry can't wait on the fence on Android < 33
I/gralloc4(24094): register: id=1e80000178b
I/gralloc4(24094): register: id=1e80000178c
I/gralloc4(24094): register: id=1e80000178d
I/gralloc4(24094): register: id=1e80000178e
I/flutter (24094): ┌───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────
I/flutter (24094): │ #0   AppLogger.i (package:live_stream_app/core/utils/logger.dart:21:13)
logger.dart:21
I/flutter (24094): │ #1   WebRTCBloc._onStartStreaming (package:live_stream_app/features/live_streaming/presentation/bloc/webrtc_bloc.dart:115:15)
webrtc_bloc.dart:115
I/flutter (24094): ├┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄
I/flutter (24094): │ 16:16:46.848 (+0:00:09.900052)
I/flutter (24094): ├┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄
I/flutter (24094): │ 💡 📱 Starting stream - ID: 725d948e-4d71-42db-a877-0a5abcd6b84c, Key: 3784366517594c26a5b234552fa5d1ec
I/flutter (24094): └───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────
I/flutter (24094): ┌───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────
I/flutter (24094): │ #0   AppLogger.i (package:live_stream_app/core/utils/logger.dart:21:13)
logger.dart:21
I/flutter (24094): │ #1   WebRTCBloc._onStartStreaming (package:live_stream_app/features/live_streaming/presentation/bloc/webrtc_bloc.dart:116:15)
webrtc_bloc.dart:116
I/flutter (24094): ├┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄
I/flutter (24094): │ 16:16:46.850 (+0:00:09.902827)
I/flutter (24094): ├┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄
I/flutter (24094): │ 💡 📊 Local stream tracks: 2
I/flutter (24094): └───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────
I/flutter (24094): ┌───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────
I/flutter (24094): │ #0   AppLogger.i (package:live_stream_app/core/utils/logger.dart:21:13)
logger.dart:21
I/flutter (24094): │ #1   WebRTCService.createOffer (package:live_stream_app/services/webrtc_service.dart:136:17)
webrtc_service.dart:136
I/flutter (24094): ├┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄
I/flutter (24094): │ 16:16:46.854 (+0:00:09.906091)
I/flutter (24094): ├┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄
I/flutter (24094): │ 💡 📝 Creating SDP offer
I/flutter (24094): └───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────
D/MediaConstraintsUtils(24094): mandatory constraints are not a map
D/MediaConstraintsUtils(24094): optional constraints are not an array
I/o_lives_flutte(24094): Waiting for a blocking GC ProfileSaver
D/FlutterWebRTCPlugin(24094): onIceGatheringChangeGATHERING
D/FlutterWebRTCPlugin(24094): onIceCandidate
I/chatty  (24094): uid=10224(com.example.curso_lives_flutter) signaling_threa identical 4 lines
2
D/FlutterWebRTCPlugin(24094): onIceCandidate
I/chatty  (24094): uid=10224(com.example.curso_lives_flutter) signaling_threa identical 1 line
4
D/FlutterWebRTCPlugin(24094): onIceCandidate
I/o_lives_flutte(24094): WaitForGcToComplete blocked ProfileSaver on ProfileSaver for 11.682ms
I/flutter (24094): ┌───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────
I/flutter (24094): │ #0   AppLogger.i (package:live_stream_app/core/utils/logger.dart:21:13)
logger.dart:21
I/flutter (24094): │ #1   WebRTCService.createPeerConnectionWithIce.<anonymous closure> (package:live_stream_app/services/webrtc_service.dart:93:19)
webrtc_service.dart:93
I/flutter (24094): ├┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄
I/flutter (24094): │ 16:16:46.919 (+0:00:09.971353)
I/flutter (24094): ├┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄
I/flutter (24094): │ 💡 📶 Signaling State: RTCSignalingState.RTCSignalingStateHaveLocalOffer
I/flutter (24094): └───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────
I/flutter (24094): ┌───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────
I/flutter (24094): │ #0   AppLogger.i (package:live_stream_app/core/utils/logger.dart:21:13)
logger.dart:21
I/flutter (24094): │ #1   WebRTCService.createOffer (package:live_stream_app/services/webrtc_service.dart:152:17)
webrtc_service.dart:152
I/flutter (24094): ├┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄
I/flutter (24094): │ 16:16:46.923 (+0:00:09.975231)
I/flutter (24094): ├┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄
I/flutter (24094): │ 💡 ✅ SDP offer created
I/flutter (24094): └───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────
I/flutter (24094): ┌───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────
I/flutter (24094): │ #0   AppLogger.i (package:live_stream_app/core/utils/logger.dart:21:13)
logger.dart:21
I/flutter (24094): │ #1   WebRTCBloc._onStartStreaming (package:live_stream_app/features/live_streaming/presentation/bloc/webrtc_bloc.dart:124:17)
webrtc_bloc.dart:124
I/flutter (24094): ├┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄
I/flutter (24094): │ 16:16:46.924 (+0:00:09.976602)
I/flutter (24094): ├┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄
I/flutter (24094): │ 💡 ✅ SDP offer created
I/flutter (24094): └───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────
I/flutter (24094): ┌───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────
I/flutter (24094): │ #0   AppLogger.i (package:live_stream_app/core/utils/logger.dart:21:13)
logger.dart:21
I/flutter (24094): │ #1   WebRTCBloc._onStartStreaming (package:live_stream_app/features/live_streaming/presentation/bloc/webrtc_bloc.dart:125:17)
webrtc_bloc.dart:125
I/flutter (24094): ├┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄
I/flutter (24094): │ 16:16:46.925 (+0:00:09.977839)
I/flutter (24094): ├┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄
I/flutter (24094): │ 💡 📝 SDP type: offer
I/flutter (24094): └───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────
I/flutter (24094): ┌───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────
I/flutter (24094): │ #0   AppLogger.i (package:live_stream_app/core/utils/logger.dart:21:13)
logger.dart:21
I/flutter (24094): │ #1   WebRTCService.sendOffer (package:live_stream_app/services/webrtc_service.dart:167:17)
webrtc_service.dart:167
I/flutter (24094): ├┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄
I/flutter (24094): │ 16:16:46.928 (+0:00:09.980020)
I/flutter (24094): ├┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄
I/flutter (24094): │ 💡 📡 Sending SDP offer to backend
I/flutter (24094): └───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────
I/flutter (24094): ┌───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────
I/flutter (24094): │ #0   AppLogger.i (package:live_stream_app/core/utils/logger.dart:21:13)
logger.dart:21
I/flutter (24094): │ #1   WebRTCService.createPeerConnectionWithIce.<anonymous closure> (package:live_stream_app/services/webrtc_service.dart:88:19)
webrtc_service.dart:88
I/flutter (24094): ├┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄
I/flutter (24094): │ 16:16:46.932 (+0:00:09.984517)
I/flutter (24094): ├┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄
I/flutter (24094): │ 💡 📡 ICE Gathering State: RTCIceGatheringState.RTCIceGatheringStateGathering
I/flutter (24094): └───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────
I/gralloc4(24094): register: id=1e80000178f
I/flutter (24094): ┌───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────
I/flutter (24094): │ #0   AppLogger.i (package:live_stream_app/core/utils/logger.dart:21:13)
logger.dart:21
I/flutter (24094): │ #1   WebRTCBloc._setupIceCandidateHandler.<anonymous closure> (package:live_stream_app/features/live_streaming/presentation/bloc/webrtc_bloc.dart:286:19)
webrtc_bloc.dart:286
I/flutter (24094): ├┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄
I/flutter (24094): │ 16:16:46.940 (+0:00:09.992828)
I/flutter (24094): ├┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄
I/flutter (24094): │ 💡 🧊 ICE Candidate #1 generated: candidate:155142089 1 udp 2122260224 192.168.100.1...
I/flutter (24094): └───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────
I/flutter (24094): ┌───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────
I/flutter (24094): │ #0   AppLogger.i (package:live_stream_app/core/utils/logger.dart:21:13)
logger.dart:21
I/flutter (24094): │ #1   WebRTCBloc._setupIceCandidateHandler.<anonymous closure> (package:live_stream_app/features/live_streaming/presentation/bloc/webrtc_bloc.dart:286:19)
webrtc_bloc.dart:286
I/flutter (24094): ├┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄
I/flutter (24094): │ 16:16:46.947 (+0:00:09.999584)
I/flutter (24094): ├┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄
I/flutter (24094): │ 💡 🧊 ICE Candidate #2 generated: candidate:1929652025 1 udp 1686052608 186.4.210.23...
I/flutter (24094): └───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────
I/flutter (24094): *** Request ***
I/flutter (24094): uri: https://taller.ourshop.work/api/v1/streams/725d948e-4d71-42db-a877-0a5abcd6b84c/webrtc/offer
I/flutter (24094): method: POST
I/flutter (24094): responseType: ResponseType.json
I/flutter (24094): followRedirects: true
I/flutter (24094): persistentConnection: true
I/flutter (24094): connectTimeout: 0:00:30.000000
I/flutter (24094): sendTimeout: null
I/flutter (24094): receiveTimeout: 0:00:30.000000
I/flutter (24094): receiveDataWhenStatusError: true
I/flutter (24094): extra: {}
I/flutter (24094): headers:
I/flutter (24094):  Content-Type: application/json
I/flutter (24094):  Accept: application/json
I/flutter (24094): data:
I/flutter (24094): {type: offer, sdp: v=0
I/flutter (24094): o=- 541860234138198534 2 IN IP4 127.0.0.1
I/flutter (24094): s=-
I/flutter (24094): t=0 0
I/flutter (24094): a=group:BUNDLE 0 1
I/flutter (24094): a=extmap-allow-mixed
I/flutter (24094): a=msid-semantic: WMS 76e67f8b-f741-4a5a-b9d4-a245afcf9db1
I/flutter (24094): m=audio 9 UDP/TLS/RTP/SAVPF 111 63 9 0 8 13 110 126
I/flutter (24094): c=IN IP4 0.0.0.0
I/flutter (24094): a=rtcp:9 IN IP4 0.0.0.0
I/flutter (24094): a=ice-ufrag:WonT
I/flutter (24094): a=ice-pwd:QIzHJqCgAY43EU+KLETf16Q7
I/flutter (24094): a=ice-options:trickle renomination
I/flutter (24094): a=fingerprint:sha-256 BA:B5:70:8E:12:D7:D8:AE:00:FE:BD:67:FA:0A:B3:8F:91:D1:AC:6B:38:A7:43:6B:2D:77:2A:93:12:D5:0B:F0
I/flutter (24094): a=setup:actpass
I/flutter (24094): a=mid:0
I/flutter (24094): a=extmap:1 urn:ietf:params:rtp-hdrext:ssrc-audio-level
I/flutter (24094): a=extmap:2 http://www.webrtc.org/experiments/rtp-hdrext/abs-send-time
I/flutter (24094): a=extmap:3 http://www.ietf.org/id/draft-holmer-rmcat-transport-wide-cc-extensions-01
I/flutter (24094): a=extmap:4 urn:ietf:params:rtp-hdrext:sdes:mid
I/flutter (24094): a=sendrecv
I/flutter (24094): a=msid:76e67f8b-f741-4a5a-b9d4-a245afcf9db1 68ab5416-07fe-457f-bfc8-091c365176f0
I/flutter (24094): a=rtcp-mux
I/flutter (24094): a=rtcp-rsize
I/flutter (24094): a=rtpmap:111 opus/48000/2
I/flutter (24094): a=rtcp-fb:111 transport-cc
I/flutter (24094): a=fmtp:111 minptime=10;useinbandfec=1
I/flutter (24094): a=rtpmap:63 red/48000/2
I/flutter (24094): a=fmtp:63 111/111
I/flutter (24094): a=rtpmap:9 G722/8000
I/flutter (24094): a=rtpmap:0 PCMU/8000
I/flutter (24094): a=rtpmap:8 PCMA/8000
I/flutter (24094): a=rtpmap:13 CN/8000
I/flutter (24094): a=rtpmap:110 telephone-event/48000
I/flutter (24094): a=rtpmap:126 telephone-event/8000
I/flutter (24094): a=ssrc:1215495607 cname:9Fntn3ge12YCgSwc
I/flutter (24094): a=ssrc:1215495607 msid:76e67f8b-f741-4a5a-b9d4-a245afcf9db1 68ab5416-07fe-457f-bfc8-091c365176f0
I/flutter (24094): m=video 9 UDP/TLS/RTP/SAVPF 100 101 43 44 96 97 39 40 98 99 103 104 107
I/flutter (24094): c=IN IP4 0.0.0.0
I/flutter (24094): a=rtcp:9 IN IP4 0.0.0.0
I/flutter (24094): a=ice-ufrag:WonT
I/flutter (24094): a=ice-pwd:QIzHJqCgAY43EU+KLETf16Q7
I/flutter (24094): a=ice-options:trickle renomination
I/flutter (24094): a=fingerprint:sha-256 BA:B5:70:8E:12:D7:D8:AE:00:FE:BD:67:FA:0A:B3:8F:91:D1:AC:6B:38:A7:43:6B:2D:77:2A:93:12:D5:0B:F0
I/flutter (24094): a=setup:actpass
I/flutter (24094): a=mid:1
I/flutter (24094): a=extmap:14 urn:ietf:params:rtp-hdrext:toffset
I/flutter (24094): a=extmap:2 http://www.webrtc.org/experiments/rtp-hdrext/abs-send-time
I/flutter (24094): a=extmap:13 urn:3gpp:video-orientation
I/flutter (24094): a=extmap:3 http://www.ietf.org/id/draft-holmer-rmcat-transport-wide-cc-extensions-01
I/flutter (24094): a=extmap:5 http://www.webrtc.org/experiments/rtp-hdrext/playout-delay
I/flutter (24094): a=extmap:6 http://www.webrtc.org/experiments/rtp-hdrext/video-content-type
I/flutter (24094): a=extmap:7 http://www.webrtc.org/experiments/rtp-hdrext/video-timing
I/flutter (24094): a=extmap:8 http://www.webrtc.org/experiments/rtp-hdrext/color-space
I/flutter (24094): a=extmap:4 urn:ietf:params:rtp-hdrext:sdes:mid
I/flutter (24094): a=extmap:10 urn:ietf:params:rtp-hdrext:sdes:rtp-stream-id
I/flutter (24094): a=extmap:11 urn:ietf:params:rtp-hdrext:sdes:repaired-rtp-stream-id
I/flutter (24094): a=sendrecv
I/flutter (24094): a=msid:76e67f8b-f741-4a5a-b9d4-a245afcf9db1 c824b9c1-75f0-4ff5-8a86-ddbbb35d3f52
I/flutter (24094): a=rtcp-mux
I/flutter (24094): a=rtcp-rsize
I/flutter (24094): a=rtpmap:100 H264/90000
I/flutter (24094): b=AS:6000
I/flutter (24094): b=TIAS:6000000
I/flutter (24094): a=rtcp-fb:100 goog-remb
I/flutter (24094): a=rtcp-fb:100 transport-cc
I/flutter (24094): a=rtcp-fb:100 ccm fir
I/flutter (24094): a=rtcp-fb:100 nack
I/flutter (24094): a=rtcp-fb:100 nack pli
I/flutter (24094): a=fmtp:100 level-asymmetry-allowed=1;packetization-mode=1;profile-level-id=42e01f
I/flutter (24094): a=rtpmap:101 rtx/90000
I/flutter (24094): b=AS:6000
I/flutter (24094): b=TIAS:6000000
I/flutter (24094): a=fmtp:101 apt=100
I/flutter (24094): a=rtpmap:43 H265/90000
I/flutter (24094): b=AS:6000
I/flutter (24094): b=TIAS:6000000
I/flutter (24094): a=rtcp-fb:43 goog-remb
I/flutter (24094): a=rtcp-fb:43 transport-cc
I/flutter (24094): a=rtcp-fb:43 ccm fir
I/flutter (24094): a=rtcp-fb:43 nack
I/flutter (24094): a=rtcp-fb:43 nack pli
I/flutter (24094): a=rtpmap:44 rtx/90000
I/flutter (24094): b=AS:6000
I/flutter (24094): b=TIAS:6000000
I/flutter (24094): a=fmtp:44 apt=43
I/flutter (24094): a=rtpmap:96 VP8/90000
I/flutter (24094): b=AS:6000
I/flutter (24094): b=TIAS:6000000
I/flutter (24094): a=rtcp-fb:96 goog-remb
I/flutter (24094): a=rtcp-fb:96 transport-cc
I/flutter (24094): a=rtcp-fb:96 ccm fir
I/flutter (24094): a=rtcp-fb:96 nack
I/flutter (24094): a=rtcp-fb:96 nack pli
I/flutter (24094): a=rtpmap:97 rtx/90000
I/flutter (24094): b=AS:6000
I/flutter (24094): b=TIAS:6000000
I/flutter (24094): a=fmtp:97 apt=96
I/flutter (24094): a=rtpmap:39 AV1/90000
I/flutter (24094): b=AS:6000
I/flutter (24094): b=TIAS:6000000
I/flutter (24094): a=rtcp-fb:39 goog-remb
I/flutter (24094): a=rtcp-fb:39 transport-cc
I/flutter (24094): a=rtcp-fb:39 ccm fir
I/flutter (24094): a=rtcp-fb:39 nack
I/flutter (24094): a=rtcp-fb:39 nack pli
I/flutter (24094): a=fmtp:39 level-idx=5;profile=0;tier=0
I/flutter (24094): a=rtpmap:40 rtx/90000
I/flutter (24094): b=AS:6000
I/flutter (24094): b=TIAS:6000000
I/flutter (24094): a=fmtp:40 apt=39
I/flutter (24094): a=rtpmap:98 VP9/90000
I/flutter (24094): b=AS:6000
I/flutter (24094): b=TIAS:6000000
I/flutter (24094): a=rtcp-fb:98 goog-remb
I/flutter (24094): a=rtcp-fb:98 transport-cc
I/flutter (24094): a=rtcp-fb:98 ccm fir
I/flutter (24094): a=rtcp-fb:98 nack
I/flutter (24094): a=rtcp-fb:98 nack pli
I/flutter (24094): a=fmtp:98 profile-id=0
I/flutter (24094): a=rtpmap:99 rtx/90000
I/flutter (24094): b=AS:6000
I/flutter (24094): b=TIAS:6000000
I/flutter (24094): a=fmtp:99 apt=98
I/flutter (24094): a=rtpmap:103 red/90000
I/flutter (24094): b=AS:6000
I/flutter (24094): b=TIAS:6000000
I/flutter (24094): a=rtpmap:104 rtx/90000
I/flutter (24094): b=AS:6000
I/flutter (24094): b=TIAS:6000000
I/flutter (24094): a=fmtp:104 apt=103
I/flutter (24094): a=rtpmap:107 ulpfec/90000
I/flutter (24094): b=AS:6000
I/flutter (24094): b=TIAS:6000000
I/flutter (24094): a=ssrc-group:FID 321963667 3694306823
I/flutter (24094): a=ssrc:321963667 cname:9Fntn3ge12YCgSwc
I/flutter (24094): a=ssrc:321963667 msid:76e67f8b-f741-4a5a-b9d4-a245afcf9db1 c824b9c1-75f0-4ff5-8a86-ddbbb35d3f52
I/flutter (24094): a=ssrc:3694306823 cname:9Fntn3ge12YCgSwc
I/flutter (24094): a=ssrc:3694306823 msid:76e67f8b-f741-4a5a-b9d4-a245afcf9db1 c824b9c1-75f0-4ff5-8a86-ddbbb35d3f52
I/flutter (24094): , streamKey: 3784366517594c26a5b234552fa5d1ec, facing: user, platform: mobile, filtersEnabled: false}
I/flutter (24094): 
I/flutter (24094): ┌───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────
I/flutter (24094): │ #0   AppLogger.i (package:live_stream_app/core/utils/logger.dart:21:13)
logger.dart:21
I/flutter (24094): │ #1   WebRTCBloc._setupIceCandidateHandler.<anonymous closure> (package:live_stream_app/features/live_streaming/presentation/bloc/webrtc_bloc.dart:286:19)
webrtc_bloc.dart:286
I/flutter (24094): ├┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄
I/flutter (24094): │ 16:16:46.961 (+0:00:10.013267)
I/flutter (24094): ├┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄
I/flutter (24094): │ 💡 🧊 ICE Candidate #3 generated: candidate:1129608865 1 udp 2122129152 127.0.0.1 50...
I/flutter (24094): └───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────
I/flutter (24094): ┌───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────
I/flutter (24094): │ #0   AppLogger.i (package:live_stream_app/core/utils/logger.dart:21:13)
logger.dart:21
I/flutter (24094): │ #1   WebRTCBloc._setupIceCandidateHandler.<anonymous closure> (package:live_stream_app/features/live_streaming/presentation/bloc/webrtc_bloc.dart:286:19)
webrtc_bloc.dart:286
I/flutter (24094): ├┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄
I/flutter (24094): │ 16:16:46.970 (+0:00:10.022689)
I/flutter (24094): ├┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄
I/flutter (24094): │ 💡 🧊 ICE Candidate #4 generated: candidate:1850581626 1 udp 2122202368 ::1 36401 ty...
I/flutter (24094): └───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────
I/flutter (24094): *** Request ***
I/flutter (24094): uri: https://taller.ourshop.work/api/v1/streams/725d948e-4d71-42db-a877-0a5abcd6b84c/webrtc/ice
I/flutter (24094): method: POST
I/flutter (24094): responseType: ResponseType.json
I/flutter (24094): followRedirects: true
I/flutter (24094): persistentConnection: true
I/flutter (24094): connectTimeout: 0:00:30.000000
I/flutter (24094): sendTimeout: null
I/flutter (24094): receiveTimeout: 0:00:30.000000
I/flutter (24094): receiveDataWhenStatusError: true
I/flutter (24094): extra: {}
I/flutter (24094): headers:
I/flutter (24094):  Content-Type: application/json
I/flutter (24094):  Accept: application/json
I/flutter (24094): data:
I/flutter (24094): {candidate: candidate:155142089 1 udp 2122260224 192.168.100.121 53239 typ host generation 0 ufrag WonT network-id 3 network-cost 10, sdpMid: 0, sdpMLineIndex: 0}
I/flutter (24094): 
I/flutter (24094): ┌───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────
I/flutter (24094): │ #0   AppLogger.i (package:live_stream_app/core/utils/logger.dart:21:13)
logger.dart:21
I/flutter (24094): │ #1   WebRTCBloc._setupIceCandidateHandler.<anonymous closure> (package:live_stream_app/features/live_streaming/presentation/bloc/webrtc_bloc.dart:286:19)
webrtc_bloc.dart:286
I/flutter (24094): ├┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄
I/flutter (24094): │ 16:16:46.980 (+0:00:10.032071)
I/gralloc4(24094): register: id=1e800001790
I/flutter (24094): ├┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄
I/flutter (24094): │ 💡 🧊 ICE Candidate #5 generated: candidate:1033606201 1 tcp 1518149376 127.0.0.1 53...
I/flutter (24094): └───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────
I/flutter (24094): *** Request ***
I/flutter (24094): uri: https://taller.ourshop.work/api/v1/streams/725d948e-4d71-42db-a877-0a5abcd6b84c/webrtc/ice
I/flutter (24094): method: POST
I/flutter (24094): responseType: ResponseType.json
I/flutter (24094): followRedirects: true
I/flutter (24094): persistentConnection: true
I/flutter (24094): connectTimeout: 0:00:30.000000
I/flutter (24094): sendTimeout: null
I/flutter (24094): receiveTimeout: 0:00:30.000000
I/flutter (24094): receiveDataWhenStatusError: true
I/flutter (24094): extra: {}
I/flutter (24094): headers:
I/flutter (24094):  Content-Type: application/json
I/flutter (24094):  Accept: application/json
I/flutter (24094): data:
I/flutter (24094): {candidate: candidate:1929652025 1 udp 1686052608 186.4.210.236 53239 typ srflx raddr 192.168.100.121 rport 53239 generation 0 ufrag WonT network-id 3 network-cost 10, sdpMid: 0, sdpMLineIndex: 0}
I/flutter (24094): 
I/flutter (24094): ┌───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────
I/flutter (24094): │ #0   AppLogger.i (package:live_stream_app/core/utils/logger.dart:21:13)
logger.dart:21
I/flutter (24094): │ #1   WebRTCBloc._setupIceCandidateHandler.<anonymous closure> (package:live_stream_app/features/live_streaming/presentation/bloc/webrtc_bloc.dart:286:19)
webrtc_bloc.dart:286
I/flutter (24094): ├┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄
I/flutter (24094): │ 16:16:46.990 (+0:00:10.042801)
I/flutter (24094): ├┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄
I/flutter (24094): │ 💡 🧊 ICE Candidate #6 generated: candidate:276971746 1 tcp 1518222592 ::1 55699 typ...
I/flutter (24094): └───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────
I/flutter (24094): *** Request ***
I/flutter (24094): uri: https://taller.ourshop.work/api/v1/streams/725d948e-4d71-42db-a877-0a5abcd6b84c/webrtc/ice
I/flutter (24094): method: POST
I/flutter (24094): responseType: ResponseType.json
I/flutter (24094): followRedirects: true
I/flutter (24094): persistentConnection: true
I/flutter (24094): connectTimeout: 0:00:30.000000
I/flutter (24094): sendTimeout: null
I/flutter (24094): receiveTimeout: 0:00:30.000000
I/flutter (24094): receiveDataWhenStatusError: true
I/flutter (24094): extra: {}
I/flutter (24094): headers:
I/flutter (24094):  Content-Type: application/json
I/flutter (24094):  Accept: application/json
I/flutter (24094): data:
I/flutter (24094): {candidate: candidate:1129608865 1 udp 2122129152 127.0.0.1 50669 typ host generation 0 ufrag WonT network-id 1, sdpMid: 0, sdpMLineIndex: 0}
I/flutter (24094): 
I/flutter (24094): ┌───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────
I/flutter (24094): │ #0   AppLogger.i (package:live_stream_app/core/utils/logger.dart:21:13)
logger.dart:21
I/flutter (24094): │ #1   WebRTCBloc._setupIceCandidateHandler.<anonymous closure> (package:live_stream_app/features/live_streaming/presentation/bloc/webrtc_bloc.dart:286:19)
webrtc_bloc.dart:286
I/flutter (24094): ├┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄
I/flutter (24094): │ 16:16:46.999 (+0:00:10.051989)
I/flutter (24094): ├┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄
I/flutter (24094): │ 💡 🧊 ICE Candidate #7 generated: candidate:155142089 1 udp 2122260224 192.168.100.1...
I/flutter (24094): └───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────
I/flutter (24094): *** Request ***
I/flutter (24094): uri: https://taller.ourshop.work/api/v1/streams/725d948e-4d71-42db-a877-0a5abcd6b84c/webrtc/ice
I/flutter (24094): method: POST
I/flutter (24094): responseType: ResponseType.json
I/flutter (24094): followRedirects: true
I/flutter (24094): persistentConnection: true
I/flutter (24094): connectTimeout: 0:00:30.000000
I/flutter (24094): sendTimeout: null
I/flutter (24094): receiveTimeout: 0:00:30.000000
I/flutter (24094): receiveDataWhenStatusError: true
I/flutter (24094): extra: {}
I/flutter (24094): headers:
I/flutter (24094):  Content-Type: application/json
I/flutter (24094):  Accept: application/json
I/flutter (24094): data:
I/flutter (24094): {candidate: candidate:1850581626 1 udp 2122202368 ::1 36401 typ host generation 0 ufrag WonT network-id 2, sdpMid: 0, sdpMLineIndex: 0}
I/flutter (24094): 
I/flutter (24094): ┌───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────
I/flutter (24094): │ #0   AppLogger.i (package:live_stream_app/core/utils/logger.dart:21:13)
logger.dart:21
I/flutter (24094): │ #1   WebRTCBloc._setupIceCandidateHandler.<anonymous closure> (package:live_stream_app/features/live_streaming/presentation/bloc/webrtc_bloc.dart:286:19)
webrtc_bloc.dart:286
I/flutter (24094): ├┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄
I/flutter (24094): │ 16:16:47.008 (+0:00:10.060678)
I/flutter (24094): ├┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄
I/flutter (24094): │ 💡 🧊 ICE Candidate #8 generated: candidate:1929652025 1 udp 1686052608 186.4.210.23...
I/flutter (24094): └───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────
I/flutter (24094): *** Request ***
I/flutter (24094): uri: https://taller.ourshop.work/api/v1/streams/725d948e-4d71-42db-a877-0a5abcd6b84c/webrtc/ice
I/flutter (24094): method: POST
I/flutter (24094): responseType: ResponseType.json
I/flutter (24094): followRedirects: true
I/flutter (24094): persistentConnection: true
I/flutter (24094): connectTimeout: 0:00:30.000000
I/flutter (24094): sendTimeout: null
I/flutter (24094): receiveTimeout: 0:00:30.000000
I/flutter (24094): receiveDataWhenStatusError: true
I/flutter (24094): extra: {}
I/flutter (24094): headers:
I/flutter (24094):  Content-Type: application/json
I/flutter (24094):  Accept: application/json
I/flutter (24094): data:
I/flutter (24094): {candidate: candidate:1033606201 1 tcp 1518149376 127.0.0.1 53937 typ host tcptype passive generation 0 ufrag WonT network-id 1, sdpMid: 0, sdpMLineIndex: 0}
I/flutter (24094): 
I/flutter (24094): ┌───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────
I/flutter (24094): │ #0   AppLogger.i (package:live_stream_app/core/utils/logger.dart:21:13)
logger.dart:21
I/flutter (24094): │ #1   WebRTCBloc._setupIceCandidateHandler.<anonymous closure> (package:live_stream_app/features/live_streaming/presentation/bloc/webrtc_bloc.dart:286:19)
webrtc_bloc.dart:286
I/flutter (24094): ├┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄
I/flutter (24094): │ 16:16:47.017 (+0:00:10.069100)
I/flutter (24094): ├┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄
I/flutter (24094): │ 💡 🧊 ICE Candidate #9 generated: candidate:1129608865 1 udp 2122129152 127.0.0.1 33...
I/flutter (24094): └───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────
I/flutter (24094): *** Request ***
I/flutter (24094): uri: https://taller.ourshop.work/api/v1/streams/725d948e-4d71-42db-a877-0a5abcd6b84c/webrtc/ice
I/flutter (24094): method: POST
I/flutter (24094): responseType: ResponseType.json
I/flutter (24094): followRedirects: true
I/flutter (24094): persistentConnection: true
I/flutter (24094): connectTimeout: 0:00:30.000000
I/flutter (24094): sendTimeout: null
I/flutter (24094): receiveTimeout: 0:00:30.000000
I/flutter (24094): receiveDataWhenStatusError: true
I/flutter (24094): extra: {}
I/flutter (24094): headers:
I/flutter (24094):  Content-Type: application/json
I/flutter (24094):  Accept: application/json
I/flutter (24094): data:
I/flutter (24094): {candidate: candidate:276971746 1 tcp 1518222592 ::1 55699 typ host tcptype passive generation 0 ufrag WonT network-id 2, sdpMid: 0, sdpMLineIndex: 0}
I/flutter (24094): 
I/flutter (24094): ┌───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────
I/flutter (24094): │ #0   AppLogger.i (package:live_stream_app/core/utils/logger.dart:21:13)
logger.dart:21
I/flutter (24094): │ #1   WebRTCBloc._setupIceCandidateHandler.<anonymous closure> (package:live_stream_app/features/live_streaming/presentation/bloc/webrtc_bloc.dart:286:19)
webrtc_bloc.dart:286
I/flutter (24094): ├┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄
I/flutter (24094): │ 16:16:47.030 (+0:00:10.082479)
I/flutter (24094): ├┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄
I/flutter (24094): │ 💡 🧊 ICE Candidate #10 generated: candidate:1850581626 1 udp 2122202368 ::1 50700 ty...
I/flutter (24094): └───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────
I/flutter (24094): *** Request ***
I/flutter (24094): uri: https://taller.ourshop.work/api/v1/streams/725d948e-4d71-42db-a877-0a5abcd6b84c/webrtc/ice
I/flutter (24094): method: POST
I/flutter (24094): responseType: ResponseType.json
I/flutter (24094): followRedirects: true
I/flutter (24094): persistentConnection: true
I/flutter (24094): connectTimeout: 0:00:30.000000
I/flutter (24094): sendTimeout: null
I/flutter (24094): receiveTimeout: 0:00:30.000000
I/flutter (24094): receiveDataWhenStatusError: true
I/flutter (24094): extra: {}
I/flutter (24094): headers:
I/flutter (24094):  Content-Type: application/json
I/flutter (24094):  Accept: application/json
I/flutter (24094): data:
I/flutter (24094): {candidate: candidate:155142089 1 udp 2122260224 192.168.100.121 43027 typ host generation 0 ufrag WonT network-id 3 network-cost 10, sdpMid: 1, sdpMLineIndex: 1}
I/flutter (24094): 
I/flutter (24094): ┌───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────
I/flutter (24094): │ #0   AppLogger.i (package:live_stream_app/core/utils/logger.dart:21:13)
logger.dart:21
I/flutter (24094): │ #1   WebRTCBloc._setupIceCandidateHandler.<anonymous closure> (package:live_stream_app/features/live_streaming/presentation/bloc/webrtc_bloc.dart:286:19)
webrtc_bloc.dart:286
I/flutter (24094): ├┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄
I/flutter (24094): │ 16:16:47.041 (+0:00:10.093158)
I/flutter (24094): ├┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄
I/flutter (24094): │ 💡 🧊 ICE Candidate #11 generated: candidate:1033606201 1 tcp 1518149376 127.0.0.1 40...
I/flutter (24094): └───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────
I/flutter (24094): *** Request ***
I/flutter (24094): uri: https://taller.ourshop.work/api/v1/streams/725d948e-4d71-42db-a877-0a5abcd6b84c/webrtc/ice
I/flutter (24094): method: POST
I/flutter (24094): responseType: ResponseType.json
I/flutter (24094): followRedirects: true
I/flutter (24094): persistentConnection: true
I/flutter (24094): connectTimeout: 0:00:30.000000
I/flutter (24094): sendTimeout: null
I/flutter (24094): receiveTimeout: 0:00:30.000000
I/flutter (24094): receiveDataWhenStatusError: true
I/flutter (24094): extra: {}
I/flutter (24094): headers:
I/flutter (24094):  Content-Type: application/json
I/flutter (24094):  Accept: application/json
I/flutter (24094): data:
I/flutter (24094): {candidate: candidate:1929652025 1 udp 1686052608 186.4.210.236 43027 typ srflx raddr 192.168.100.121 rport 43027 generation 0 ufrag WonT network-id 3 network-cost 10, sdpMid: 1, sdpMLineIndex: 1}
I/flutter (24094): 
I/flutter (24094): ┌───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────
I/flutter (24094): │ #0   AppLogger.i (package:live_stream_app/core/utils/logger.dart:21:13)
logger.dart:21
I/flutter (24094): │ #1   WebRTCBloc._setupIceCandidateHandler.<anonymous closure> (package:live_stream_app/features/live_streaming/presentation/bloc/webrtc_bloc.dart:286:19)
webrtc_bloc.dart:286
I/flutter (24094): ├┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄
I/flutter (24094): │ 16:16:47.050 (+0:00:10.102976)
I/flutter (24094): ├┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄
I/flutter (24094): │ 💡 🧊 ICE Candidate #12 generated: candidate:276971746 1 tcp 1518222592 ::1 36893 typ...
I/flutter (24094): └───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────
I/flutter (24094): *** Request ***
I/flutter (24094): uri: https://taller.ourshop.work/api/v1/streams/725d948e-4d71-42db-a877-0a5abcd6b84c/webrtc/ice
I/flutter (24094): method: POST
I/flutter (24094): responseType: ResponseType.json
I/flutter (24094): followRedirects: true
I/flutter (24094): persistentConnection: true
I/flutter (24094): connectTimeout: 0:00:30.000000
I/flutter (24094): sendTimeout: null
I/flutter (24094): receiveTimeout: 0:00:30.000000
I/flutter (24094): receiveDataWhenStatusError: true
I/flutter (24094): extra: {}
I/flutter (24094): headers:
I/flutter (24094):  Content-Type: application/json
I/flutter (24094):  Accept: application/json
I/flutter (24094): data:
I/flutter (24094): {candidate: candidate:1129608865 1 udp 2122129152 127.0.0.1 33719 typ host generation 0 ufrag WonT network-id 1, sdpMid: 1, sdpMLineIndex: 1}
I/flutter (24094): 
I/flutter (24094): *** Request ***
I/flutter (24094): uri: https://taller.ourshop.work/api/v1/streams/725d948e-4d71-42db-a877-0a5abcd6b84c/webrtc/ice
I/flutter (24094): method: POST
I/flutter (24094): responseType: ResponseType.json
I/flutter (24094): followRedirects: true
I/flutter (24094): persistentConnection: true
I/flutter (24094): connectTimeout: 0:00:30.000000
I/flutter (24094): sendTimeout: null
I/flutter (24094): receiveTimeout: 0:00:30.000000
I/flutter (24094): receiveDataWhenStatusError: true
I/flutter (24094): extra: {}
I/flutter (24094): headers:
I/flutter (24094):  Content-Type: application/json
I/flutter (24094):  Accept: application/json
I/flutter (24094): data:
I/flutter (24094): {candidate: candidate:1850581626 1 udp 2122202368 ::1 50700 typ host generation 0 ufrag WonT network-id 2, sdpMid: 1, sdpMLineIndex: 1}
I/flutter (24094): 
I/flutter (24094): *** Request ***
I/flutter (24094): uri: https://taller.ourshop.work/api/v1/streams/725d948e-4d71-42db-a877-0a5abcd6b84c/webrtc/ice
I/flutter (24094): method: POST
I/flutter (24094): responseType: ResponseType.json
I/flutter (24094): followRedirects: true
I/flutter (24094): persistentConnection: true
I/flutter (24094): connectTimeout: 0:00:30.000000
I/flutter (24094): sendTimeout: null
I/flutter (24094): receiveTimeout: 0:00:30.000000
I/flutter (24094): receiveDataWhenStatusError: true
I/flutter (24094): extra: {}
I/flutter (24094): headers:
I/flutter (24094):  Content-Type: application/json
I/flutter (24094):  Accept: application/json
I/flutter (24094): data:
I/flutter (24094): {candidate: candidate:1033606201 1 tcp 1518149376 127.0.0.1 40529 typ host tcptype passive generation 0 ufrag WonT network-id 1, sdpMid: 1, sdpMLineIndex: 1}
I/flutter (24094): 
I/flutter (24094): *** Request ***
I/flutter (24094): uri: https://taller.ourshop.work/api/v1/streams/725d948e-4d71-42db-a877-0a5abcd6b84c/webrtc/ice
I/flutter (24094): method: POST
I/flutter (24094): responseType: ResponseType.json
I/flutter (24094): followRedirects: true
I/flutter (24094): persistentConnection: true
I/flutter (24094): connectTimeout: 0:00:30.000000
I/flutter (24094): sendTimeout: null
I/flutter (24094): receiveTimeout: 0:00:30.000000
I/flutter (24094): receiveDataWhenStatusError: true
I/flutter (24094): extra: {}
I/flutter (24094): headers:
I/flutter (24094):  Content-Type: application/json
I/flutter (24094):  Accept: application/json
I/flutter (24094): data:
I/flutter (24094): {candidate: candidate:276971746 1 tcp 1518222592 ::1 36893 typ host tcptype passive generation 0 ufrag WonT network-id 2, sdpMid: 1, sdpMLineIndex: 1}
I/flutter (24094): 
I/flutter (24094): *** Response ***
I/flutter (24094): uri: https://taller.ourshop.work/api/v1/streams/725d948e-4d71-42db-a877-0a5abcd6b84c/webrtc/ice
I/flutter (24094): statusCode: 200
I/flutter (24094): headers:
I/flutter (24094):  connection: keep-alive
I/flutter (24094):  date: Thu, 22 Jan 2026 21:16:47 GMT
I/flutter (24094):  vary: Origin
I/flutter (24094): 	Access-Control-Request-Method
I/flutter (24094): 	Access-Control-Request-Headers
I/flutter (24094):  content-length: 0
I/flutter (24094):  server: nginx/1.24.0 (Ubuntu)
I/flutter (24094): Response Text:
2
I/flutter (24094): 
I/flutter (24094): ┌───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────
I/flutter (24094): │ #0   AppLogger.i (package:live_stream_app/core/utils/logger.dart:21:13)
logger.dart:21
I/flutter (24094): │ #1   WebRTCService.sendIceCandidate (package:live_stream_app/services/webrtc_service.dart:208:19)
webrtc_service.dart:208
I/flutter (24094): ├┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄
I/flutter (24094): │ 16:16:47.369 (+0:00:10.421346)
I/flutter (24094): ├┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄
I/flutter (24094): │ 💡 ✅ ICE candidate sent to backend successfully
I/flutter (24094): └───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────
I/flutter (24094): *** Response ***
I/flutter (24094): uri: https://taller.ourshop.work/api/v1/streams/725d948e-4d71-42db-a877-0a5abcd6b84c/webrtc/ice
I/flutter (24094): statusCode: 200
I/flutter (24094): headers:
I/flutter (24094):  connection: keep-alive
I/flutter (24094):  date: Thu, 22 Jan 2026 21:16:47 GMT
I/flutter (24094):  vary: Origin
I/flutter (24094): 	Access-Control-Request-Method
I/flutter (24094): 	Access-Control-Request-Headers
I/flutter (24094):  content-length: 0
I/flutter (24094):  server: nginx/1.24.0 (Ubuntu)
I/flutter (24094): Response Text:
2
I/flutter (24094): 
I/flutter (24094): ┌───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────
I/flutter (24094): │ #0   AppLogger.i (package:live_stream_app/core/utils/logger.dart:21:13)
logger.dart:21
I/flutter (24094): │ #1   WebRTCService.sendIceCandidate (package:live_stream_app/services/webrtc_service.dart:208:19)
webrtc_service.dart:208
I/flutter (24094): ├┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄
I/flutter (24094): │ 16:16:47.383 (+0:00:10.435579)
I/flutter (24094): ├┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄
I/flutter (24094): │ 💡 ✅ ICE candidate sent to backend successfully
I/flutter (24094): └───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────
I/flutter (24094): *** Response ***
I/flutter (24094): uri: https://taller.ourshop.work/api/v1/streams/725d948e-4d71-42db-a877-0a5abcd6b84c/webrtc/ice
I/flutter (24094): statusCode: 200
I/flutter (24094): headers:
I/flutter (24094):  connection: keep-alive
I/flutter (24094):  date: Thu, 22 Jan 2026 21:16:47 GMT
I/flutter (24094):  vary: Origin
I/flutter (24094): 	Access-Control-Request-Method
I/flutter (24094): 	Access-Control-Request-Headers
I/flutter (24094):  content-length: 0
I/flutter (24094):  server: nginx/1.24.0 (Ubuntu)
I/flutter (24094): Response Text:
2
I/flutter (24094): 
I/flutter (24094): ┌───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────
I/flutter (24094): │ #0   AppLogger.i (package:live_stream_app/core/utils/logger.dart:21:13)
logger.dart:21
I/flutter (24094): │ #1   WebRTCService.sendIceCandidate (package:live_stream_app/services/webrtc_service.dart:208:19)
webrtc_service.dart:208
I/flutter (24094): ├┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄
I/flutter (24094): │ 16:16:47.387 (+0:00:10.439519)
I/flutter (24094): ├┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄
I/flutter (24094): │ 💡 ✅ ICE candidate sent to backend successfully
I/flutter (24094): └───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────
I/flutter (24094): *** Response ***
I/flutter (24094): uri: https://taller.ourshop.work/api/v1/streams/725d948e-4d71-42db-a877-0a5abcd6b84c/webrtc/ice
I/flutter (24094): statusCode: 200
I/flutter (24094): headers:
I/flutter (24094):  connection: keep-alive
I/flutter (24094):  date: Thu, 22 Jan 2026 21:16:47 GMT
I/flutter (24094):  vary: Origin
I/flutter (24094): 	Access-Control-Request-Method
I/flutter (24094): 	Access-Control-Request-Headers
I/flutter (24094):  content-length: 0
I/flutter (24094):  server: nginx/1.24.0 (Ubuntu)
I/flutter (24094): Response Text:
2
I/flutter (24094): 
I/flutter (24094): ┌───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────
I/flutter (24094): │ #0   AppLogger.i (package:live_stream_app/core/utils/logger.dart:21:13)
logger.dart:21
I/flutter (24094): │ #1   WebRTCService.sendIceCandidate (package:live_stream_app/services/webrtc_service.dart:208:19)
webrtc_service.dart:208
I/flutter (24094): ├┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄
I/flutter (24094): │ 16:16:47.401 (+0:00:10.453481)
I/flutter (24094): ├┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄
I/flutter (24094): │ 💡 ✅ ICE candidate sent to backend successfully
I/flutter (24094): └───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────
I/flutter (24094): *** Response ***
I/flutter (24094): uri: https://taller.ourshop.work/api/v1/streams/725d948e-4d71-42db-a877-0a5abcd6b84c/webrtc/ice
I/flutter (24094): statusCode: 200
I/flutter (24094): headers:
I/flutter (24094):  connection: keep-alive
I/flutter (24094):  date: Thu, 22 Jan 2026 21:16:47 GMT
I/flutter (24094):  vary: Origin
I/flutter (24094): 	Access-Control-Request-Method
I/flutter (24094): 	Access-Control-Request-Headers
I/flutter (24094):  content-length: 0
I/flutter (24094):  server: nginx/1.24.0 (Ubuntu)
I/flutter (24094): Response Text:
2
I/flutter (24094): 
I/flutter (24094): ┌───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────
I/flutter (24094): │ #0   AppLogger.i (package:live_stream_app/core/utils/logger.dart:21:13)
logger.dart:21
I/flutter (24094): │ #1   WebRTCService.sendIceCandidate (package:live_stream_app/services/webrtc_service.dart:208:19)
webrtc_service.dart:208
I/flutter (24094): ├┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄
I/flutter (24094): │ 16:16:47.409 (+0:00:10.461640)
I/flutter (24094): ├┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄
I/flutter (24094): │ 💡 ✅ ICE candidate sent to backend successfully
I/flutter (24094): └───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────
I/flutter (24094): *** Response ***
I/flutter (24094): uri: https://taller.ourshop.work/api/v1/streams/725d948e-4d71-42db-a877-0a5abcd6b84c/webrtc/ice
I/flutter (24094): statusCode: 200
I/flutter (24094): headers:
I/flutter (24094):  connection: keep-alive
I/flutter (24094):  date: Thu, 22 Jan 2026 21:16:47 GMT
I/flutter (24094):  vary: Origin
I/flutter (24094): 	Access-Control-Request-Method
I/flutter (24094): 	Access-Control-Request-Headers
I/flutter (24094):  content-length: 0
I/flutter (24094):  server: nginx/1.24.0 (Ubuntu)
I/flutter (24094): Response Text:
2
I/flutter (24094): 
I/flutter (24094): ┌───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────
I/flutter (24094): │ #0   AppLogger.i (package:live_stream_app/core/utils/logger.dart:21:13)
logger.dart:21
I/flutter (24094): │ #1   WebRTCService.sendIceCandidate (package:live_stream_app/services/webrtc_service.dart:208:19)
webrtc_service.dart:208
I/flutter (24094): ├┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄
I/flutter (24094): │ 16:16:47.419 (+0:00:10.471633)
I/flutter (24094): ├┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄
I/flutter (24094): │ 💡 ✅ ICE candidate sent to backend successfully
I/flutter (24094): └───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────
I/flutter (24094): *** Response ***
I/flutter (24094): uri: https://taller.ourshop.work/api/v1/streams/725d948e-4d71-42db-a877-0a5abcd6b84c/webrtc/ice
I/flutter (24094): statusCode: 200
I/flutter (24094): headers:
I/flutter (24094):  connection: keep-alive
I/flutter (24094):  date: Thu, 22 Jan 2026 21:16:47 GMT
I/flutter (24094):  vary: Origin
I/flutter (24094): 	Access-Control-Request-Method
I/flutter (24094): 	Access-Control-Request-Headers
I/flutter (24094):  content-length: 0
I/flutter (24094):  server: nginx/1.24.0 (Ubuntu)
I/flutter (24094): Response Text:
2
I/flutter (24094): 
I/flutter (24094): ┌───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────
I/flutter (24094): │ #0   AppLogger.i (package:live_stream_app/core/utils/logger.dart:21:13)
logger.dart:21
I/flutter (24094): │ #1   WebRTCService.sendIceCandidate (package:live_stream_app/services/webrtc_service.dart:208:19)
webrtc_service.dart:208
I/flutter (24094): ├┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄
I/flutter (24094): │ 16:16:47.427 (+0:00:10.479552)
I/flutter (24094): ├┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄
I/flutter (24094): │ 💡 ✅ ICE candidate sent to backend successfully
I/flutter (24094): └───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────
I/flutter (24094): *** Response ***
I/flutter (24094): uri: https://taller.ourshop.work/api/v1/streams/725d948e-4d71-42db-a877-0a5abcd6b84c/webrtc/ice
I/flutter (24094): statusCode: 200
I/flutter (24094): headers:
I/flutter (24094):  connection: keep-alive
I/flutter (24094):  date: Thu, 22 Jan 2026 21:16:47 GMT
I/flutter (24094):  vary: Origin
I/flutter (24094): 	Access-Control-Request-Method
I/flutter (24094): 	Access-Control-Request-Headers
I/flutter (24094):  content-length: 0
I/flutter (24094):  server: nginx/1.24.0 (Ubuntu)
I/flutter (24094): Response Text:
2
I/flutter (24094): 
I/flutter (24094): ┌───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────
I/flutter (24094): │ #0   AppLogger.i (package:live_stream_app/core/utils/logger.dart:21:13)
logger.dart:21
I/flutter (24094): │ #1   WebRTCService.sendIceCandidate (package:live_stream_app/services/webrtc_service.dart:208:19)
webrtc_service.dart:208
I/flutter (24094): ├┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄
I/flutter (24094): │ 16:16:47.433 (+0:00:10.485700)
I/flutter (24094): ├┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄
I/flutter (24094): │ 💡 ✅ ICE candidate sent to backend successfully
I/flutter (24094): └───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────
I/flutter (24094): *** Response ***
I/flutter (24094): uri: https://taller.ourshop.work/api/v1/streams/725d948e-4d71-42db-a877-0a5abcd6b84c/webrtc/ice
I/flutter (24094): statusCode: 200
I/flutter (24094): headers:
I/flutter (24094):  connection: keep-alive
I/flutter (24094):  date: Thu, 22 Jan 2026 21:16:47 GMT
I/flutter (24094):  vary: Origin
I/flutter (24094): 	Access-Control-Request-Method
I/flutter (24094): 	Access-Control-Request-Headers
I/flutter (24094):  content-length: 0
I/flutter (24094):  server: nginx/1.24.0 (Ubuntu)
I/flutter (24094): Response Text:
2
I/flutter (24094): 
I/flutter (24094): ┌───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────
I/flutter (24094): │ #0   AppLogger.i (package:live_stream_app/core/utils/logger.dart:21:13)
logger.dart:21
I/flutter (24094): │ #1   WebRTCService.sendIceCandidate (package:live_stream_app/services/webrtc_service.dart:208:19)
webrtc_service.dart:208
I/flutter (24094): ├┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄
I/flutter (24094): │ 16:16:47.447 (+0:00:10.499413)
I/flutter (24094): ├┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄
I/flutter (24094): │ 💡 ✅ ICE candidate sent to backend successfully
I/flutter (24094): └───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────
I/flutter (24094): *** Response ***
I/flutter (24094): uri: https://taller.ourshop.work/api/v1/streams/725d948e-4d71-42db-a877-0a5abcd6b84c/webrtc/ice
I/flutter (24094): statusCode: 200
I/flutter (24094): headers:
I/flutter (24094):  connection: keep-alive
I/flutter (24094):  date: Thu, 22 Jan 2026 21:16:47 GMT
I/flutter (24094):  vary: Origin
I/flutter (24094): 	Access-Control-Request-Method
I/flutter (24094): 	Access-Control-Request-Headers
I/flutter (24094):  content-length: 0
I/flutter (24094):  server: nginx/1.24.0 (Ubuntu)
I/flutter (24094): Response Text:
2
I/flutter (24094): 
I/flutter (24094): ┌───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────
I/flutter (24094): │ #0   AppLogger.i (package:live_stream_app/core/utils/logger.dart:21:13)
logger.dart:21
I/flutter (24094): │ #1   WebRTCService.sendIceCandidate (package:live_stream_app/services/webrtc_service.dart:208:19)
webrtc_service.dart:208
I/flutter (24094): ├┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄
I/flutter (24094): │ 16:16:47.461 (+0:00:10.513352)
I/flutter (24094): ├┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄
I/flutter (24094): │ 💡 ✅ ICE candidate sent to backend successfully
I/flutter (24094): └───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────
I/flutter (24094): *** Response ***
I/flutter (24094): uri: https://taller.ourshop.work/api/v1/streams/725d948e-4d71-42db-a877-0a5abcd6b84c/webrtc/ice
I/flutter (24094): statusCode: 200
I/flutter (24094): headers:
I/flutter (24094):  connection: keep-alive
I/flutter (24094):  date: Thu, 22 Jan 2026 21:16:47 GMT
I/flutter (24094):  vary: Origin
I/flutter (24094): 	Access-Control-Request-Method
I/flutter (24094): 	Access-Control-Request-Headers
I/flutter (24094):  content-length: 0
I/flutter (24094):  server: nginx/1.24.0 (Ubuntu)
I/flutter (24094): Response Text:
2
I/flutter (24094): 
I/flutter (24094): ┌───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────
I/flutter (24094): │ #0   AppLogger.i (package:live_stream_app/core/utils/logger.dart:21:13)
logger.dart:21
I/flutter (24094): │ #1   WebRTCService.sendIceCandidate (package:live_stream_app/services/webrtc_service.dart:208:19)
webrtc_service.dart:208
I/flutter (24094): ├┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄
I/flutter (24094): │ 16:16:47.481 (+0:00:10.533958)
I/flutter (24094): ├┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄
I/flutter (24094): │ 💡 ✅ ICE candidate sent to backend successfully
I/flutter (24094): └───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────
I/flutter (24094): *** Response ***
I/flutter (24094): uri: https://taller.ourshop.work/api/v1/streams/725d948e-4d71-42db-a877-0a5abcd6b84c/webrtc/ice
I/flutter (24094): statusCode: 200
I/flutter (24094): headers:
I/flutter (24094):  connection: keep-alive
I/flutter (24094):  date: Thu, 22 Jan 2026 21:16:47 GMT
I/flutter (24094):  vary: Origin
I/flutter (24094): 	Access-Control-Request-Method
I/flutter (24094): 	Access-Control-Request-Headers
I/flutter (24094):  content-length: 0
I/flutter (24094):  server: nginx/1.24.0 (Ubuntu)
I/flutter (24094): Response Text:
2
I/flutter (24094): 
I/flutter (24094): ┌───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────
I/flutter (24094): │ #0   AppLogger.i (package:live_stream_app/core/utils/logger.dart:21:13)
logger.dart:21
I/flutter (24094): │ #1   WebRTCService.sendIceCandidate (package:live_stream_app/services/webrtc_service.dart:208:19)
webrtc_service.dart:208
I/flutter (24094): ├┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄
I/flutter (24094): │ 16:16:47.484 (+0:00:10.536647)
I/flutter (24094): ├┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄
I/flutter (24094): │ 💡 ✅ ICE candidate sent to backend successfully
I/flutter (24094): └───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────
I/flutter (24094): *** Response ***
I/flutter (24094): uri: https://taller.ourshop.work/api/v1/streams/725d948e-4d71-42db-a877-0a5abcd6b84c/webrtc/offer
I/flutter (24094): statusCode: 200
I/flutter (24094): headers:
I/flutter (24094):  connection: keep-alive
I/flutter (24094):  content-type: application/json
I/flutter (24094):  date: Thu, 22 Jan 2026 21:16:48 GMT
I/flutter (24094):  vary: Origin
I/flutter (24094): 	Access-Control-Request-Method
I/flutter (24094): 	Access-Control-Request-Headers
I/flutter (24094):  content-length: 1866
I/flutter (24094):  server: nginx/1.24.0 (Ubuntu)
I/flutter (24094): Response Text:
I/flutter (24094): {"type":"answer","sdp":"v=0\r\no=- 541860234138198534 2 IN IP4 74.208.249.181\r\ns=VideoRoom 1234\r\nt=0 0\r\na=group:BUNDLE 0 1\r\na=ice-options:trickle\r\na=fingerprint:sha-256 EA:59:BD:92:FE:8B:EC:C4:48:5A:6F:F2:90:D6:6C:A3:E3:D9:96:BE:12:51:EA:0B:54:F5:D1:1C:69:09:CE:54\r\na=extmap-allow-mixed\r\na=msid-semantic: WMS *\r\nm=audio 9 UDP/TLS/RTP/SAVPF 111\r\nc=IN IP4 74.208.249.181\r\na=recvonly\r\na=mid:0\r\na=rtcp-mux\r\na=ice-ufrag:oMXn\r\na=ice-pwd:29QR/oxmnfhXYkELt/jJ/Q\r\na=ice-options:trickle\r\na=setup:active\r\na=rtpmap:111 opus/48000/2\r\na=fmtp:111 useinbandfec=1\r\na=extmap:1 urn:ietf:params:rtp-hdrext:ssrc-audio-level\r\na=extmap:4 urn:ietf:params:rtp-hdrext:sdes:mid\r\na=msid:janus janus0\r\na=ssrc:383717227 cname:janus\r\nm=video 9 UDP/TLS/RTP/SAVPF 100 101\r\nc=IN IP4 74.208.249.181\r\na=recvonly\r\na=mid:1\r\na=rtcp-mux\r\na=ice-ufrag:oMXn\r\na=ice-pwd:29QR/oxmnfhXYkELt/jJ/Q\r\na=ice-options:trickle\r\na=setup:active\r\na=rtpmap:100 H264/90000\r\na=rtcp-fb:100 ccm fir\r\na=rtcp-fb:100 nack
I/flutter (24094): 
I/flutter (24094): ┌───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────
I/flutter (24094): │ #0   AppLogger.i (package:live_stream_app/core/utils/logger.dart:21:13)
logger.dart:21
I/flutter (24094): │ #1   WebRTCService.sendOffer (package:live_stream_app/services/webrtc_service.dart:184:17)
webrtc_service.dart:184
I/flutter (24094): ├┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄
I/flutter (24094): │ 16:16:48.458 (+0:00:11.510117)
I/flutter (24094): ├┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄
I/flutter (24094): │ 💡 ✅ SDP answer received
I/flutter (24094): └───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────
I/flutter (24094): ┌───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────
I/flutter (24094): │ #0   AppLogger.i (package:live_stream_app/core/utils/logger.dart:21:13)
logger.dart:21
I/flutter (24094): │ #1   WebRTCBloc._onStartStreaming (package:live_stream_app/features/live_streaming/presentation/bloc/webrtc_bloc.dart:133:17)
webrtc_bloc.dart:133
I/flutter (24094): ├┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄
I/flutter (24094): │ 16:16:48.459 (+0:00:11.511278)
I/flutter (24094): ├┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄
I/flutter (24094): │ 💡 ✅ Got SDP answer from backend
I/flutter (24094): └───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────
I/flutter (24094): ┌───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────
I/flutter (24094): │ #0   AppLogger.i (package:live_stream_app/core/utils/logger.dart:21:13)
logger.dart:21
I/flutter (24094): │ #1   WebRTCBloc._onStartStreaming (package:live_stream_app/features/live_streaming/presentation/bloc/webrtc_bloc.dart:134:17)
webrtc_bloc.dart:134
I/flutter (24094): ├┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄
I/flutter (24094): │ 16:16:48.460 (+0:00:11.512255)
I/flutter (24094): ├┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄
I/flutter (24094): │ 💡 📝 SDP answer type: answer
I/flutter (24094): └───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────
I/flutter (24094): ┌───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────
I/flutter (24094): │ #0   AppLogger.i (package:live_stream_app/core/utils/logger.dart:21:13)
logger.dart:21
I/flutter (24094): │ #1   WebRTCService.createPeerConnectionWithIce.<anonymous closure> (package:live_stream_app/services/webrtc_service.dart:93:19)
webrtc_service.dart:93
I/flutter (24094): ├┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄
I/flutter (24094): │ 16:16:48.477 (+0:00:11.529293)
I/flutter (24094): ├┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄
I/flutter (24094): │ 💡 📶 Signaling State: RTCSignalingState.RTCSignalingStateStable
I/flutter (24094): └───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────
I/flutter (24094): ┌───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────
I/flutter (24094): │ #0   AppLogger.i (package:live_stream_app/core/utils/logger.dart:21:13)
logger.dart:21
I/flutter (24094): │ #1   WebRTCService.createPeerConnectionWithIce.<anonymous closure> (package:live_stream_app/services/webrtc_service.dart:72:19)
webrtc_service.dart:72
I/flutter (24094): ├┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄
I/flutter (24094): │ 16:16:48.485 (+0:00:11.537063)
I/flutter (24094): ├┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄
I/flutter (24094): │ 💡 🧊 ICE Connection State: RTCIceConnectionState.RTCIceConnectionStateChecking
I/flutter (24094): └───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────
I/flutter (24094): ┌───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────
I/flutter (24094): │ #0   AppLogger.i (package:live_stream_app/core/utils/logger.dart:21:13)
logger.dart:21
I/flutter (24094): │ #1   WebRTCService.createPeerConnectionWithIce.<anonymous closure> (package:live_stream_app/services/webrtc_service.dart:78:21)
webrtc_service.dart:78
I/flutter (24094): ├┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄
I/flutter (24094): │ 16:16:48.486 (+0:00:11.538216)
I/flutter (24094): ├┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄
I/flutter (24094): │ 💡 🔍 ICE CHECKING connectivity... (this may take a few seconds)
I/flutter (24094): └───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────
I/flutter (24094): ┌───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────
I/flutter (24094): │ #0   AppLogger.i (package:live_stream_app/core/utils/logger.dart:21:13)
logger.dart:21
I/flutter (24094): │ #1   WebRTCBloc._onStartStreaming (package:live_stream_app/features/live_streaming/presentation/bloc/webrtc_bloc.dart:138:17)
webrtc_bloc.dart:138
I/flutter (24094): ├┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄
I/flutter (24094): │ 16:16:48.487 (+0:00:11.539806)
I/flutter (24094): ├┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄
I/flutter (24094): │ 💡 ✅ Remote description set
I/flutter (24094): └───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────
I/flutter (24094): ┌───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────
I/flutter (24094): │ #0   AppLogger.i (package:live_stream_app/core/utils/logger.dart:21:13)
logger.dart:21
I/flutter (24094): │ #1   WebRTCBloc._onStartStreaming (package:live_stream_app/features/live_streaming/presentation/bloc/webrtc_bloc.dart:141:17)
webrtc_bloc.dart:141
I/flutter (24094): ├┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄
I/flutter (24094): │ 16:16:48.489 (+0:00:11.541190)
I/flutter (24094): ├┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄
I/flutter (24094): │ 💡 🔌 Connection state: null
I/flutter (24094): └───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────
I/flutter (24094): ┌───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────
I/flutter (24094): │ #0   AppLogger.i (package:live_stream_app/core/utils/logger.dart:21:13)
logger.dart:21
I/flutter (24094): │ #1   WebRTCBloc._onStartStreaming (package:live_stream_app/features/live_streaming/presentation/bloc/webrtc_bloc.dart:142:17)
webrtc_bloc.dart:142
I/flutter (24094): ├┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄
I/flutter (24094): │ 16:16:48.490 (+0:00:11.542485)
I/flutter (24094): ├┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄
I/flutter (24094): │ 💡 🧊 ICE connection state: RTCIceConnectionState.RTCIceConnectionStateChecking
I/flutter (24094): └───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────
I/flutter (24094): ┌───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────
I/flutter (24094): │ #0   AppLogger.i (package:live_stream_app/core/utils/logger.dart:21:13)
logger.dart:21
I/flutter (24094): │ #1   WebRTCBloc._onStartStreaming (package:live_stream_app/features/live_streaming/presentation/bloc/webrtc_bloc.dart:143:17)
webrtc_bloc.dart:143
I/flutter (24094): ├┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄
I/flutter (24094): │ 16:16:48.491 (+0:00:11.543771)
I/flutter (24094): ├┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄
I/flutter (24094): │ 💡 📶 Signaling state: RTCSignalingState.RTCSignalingStateStable
I/flutter (24094): └───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────
I/flutter (24094): ┌───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────
I/flutter (24094): │ #0   AppLogger.i (package:live_stream_app/core/utils/logger.dart:21:13)
logger.dart:21
I/flutter (24094): │ #1   WebRTCBloc._onStartStreaming (package:live_stream_app/features/live_streaming/presentation/bloc/webrtc_bloc.dart:148:17)
webrtc_bloc.dart:148
I/flutter (24094): ├┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄
I/flutter (24094): │ 16:16:48.493 (+0:00:11.545850)
I/flutter (24094): ├┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄
I/flutter (24094): │ 💡 ✅ Streaming started successfully
I/flutter (24094): └───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────
I/OMXClient(24094): IOmx service obtained
W/OMXUtils(24094): do not know color format 0x7f000789 = 2130708361
I/ACodec  (24094): setupAVCEncoderParameters with [profile: Baseline] [level: Level2]
I/ACodec  (24094): [OMX.sprd.h264.encoder] cannot encode HDR static metadata. Ignoring.
I/ACodec  (24094): setupVideoEncoder succeeded
W/OMXUtils(24094): do not know color format 0x7f000789 = 2130708361
I/OMXClient(24094): IOmx service obtained
W/OMXUtils(24094): do not know color format 0x7f000789 = 2130708361
I/ACodec  (24094): setupAVCEncoderParameters with [profile: Baseline] [level: Level2]
I/ACodec  (24094): [OMX.sprd.h264.encoder] cannot encode HDR static metadata. Ignoring.
I/ACodec  (24094): setupVideoEncoder succeeded
W/OMXUtils(24094): do not know color format 0x7f000789 = 2130708361
I/OMXClient(24094): IOmx service obtained
W/OMXUtils(24094): do not know color format 0x7f000789 = 2130708361
I/ACodec  (24094): setupAVCEncoderParameters with [profile: Baseline] [level: Level2]
I/ACodec  (24094): [OMX.sprd.h264.encoder] cannot encode HDR static metadata. Ignoring.
I/ACodec  (24094): setupVideoEncoder succeeded
W/OMXUtils(24094): do not know color format 0x7f000789 = 2130708361
I/OMXClient(24094): IOmx service obtained
W/OMXUtils(24094): do not know color format 0x7f000789 = 2130708361
I/ACodec  (24094): setupAVCEncoderParameters with [profile: Baseline] [level: Level2]
I/ACodec  (24094): [OMX.sprd.h264.encoder] cannot encode HDR static metadata. Ignoring.
I/ACodec  (24094): setupVideoEncoder succeeded
W/OMXUtils(24094): do not know color format 0x7f000789 = 2130708361
I/flutter (24094): ┌───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────
I/flutter (24094): │ #0   AppLogger.w (package:live_stream_app/core/utils/logger.dart:25:13)
logger.dart:25
I/flutter (24094): │ #1   WebRTCService.getStreamStats (package:live_stream_app/services/webrtc_service.dart:267:19)
webrtc_service.dart:267
I/flutter (24094): ├┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄
I/flutter (24094): │ 16:16:50.522 (+0:00:13.574830)
I/flutter (24094): ├┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄
I/flutter (24094): │ ⚠️ ⚠️ No packets sent yet - transmission may not be active
I/flutter (24094): └───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────
I/flutter (24094): ┌───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────
I/flutter (24094): │ #0   AppLogger.w (package:live_stream_app/core/utils/logger.dart:25:13)
logger.dart:25
I/flutter (24094): │ #1   WebRTCService.getStreamStats (package:live_stream_app/services/webrtc_service.dart:267:19)
webrtc_service.dart:267
I/flutter (24094): ├┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄
I/flutter (24094): │ 16:16:52.515 (+0:00:15.567217)
I/flutter (24094): ├┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄
I/flutter (24094): │ ⚠️ ⚠️ No packets sent yet - transmission may not be active
I/flutter (24094): └───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────
I/flutter (24094): ┌───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────
I/flutter (24094): │ #0   AppLogger.w (package:live_stream_app/core/utils/logger.dart:25:13)
logger.dart:25
I/flutter (24094): │ #1   WebRTCService.getStreamStats (package:live_stream_app/services/webrtc_service.dart:267:19)
webrtc_service.dart:267
I/flutter (24094): ├┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄
I/flutter (24094): │ 16:16:54.508 (+0:00:17.560197)
I/flutter (24094): ├┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄
I/flutter (24094): │ ⚠️ ⚠️ No packets sent yet - transmission may not be active
I/flutter (24094): └───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────
D/VideoFilterProcessor(24094):  Memory OK: 2.9% used
I/flutter (24094): ┌───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────
I/flutter (24094): │ #0   AppLogger.w (package:live_stream_app/core/utils/logger.dart:25:13)
logger.dart:25
I/flutter (24094): │ #1   WebRTCService.getStreamStats (package:live_stream_app/services/webrtc_service.dart:267:19)
webrtc_service.dart:267
I/flutter (24094): ├┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄
I/flutter (24094): │ 16:16:56.507 (+0:00:19.559900)
I/flutter (24094): ├┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄
I/flutter (24094): │ ⚠️ ⚠️ No packets sent yet - transmission may not be active
I/flutter (24094): └───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────
I/flutter (24094): ┌───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────
I/flutter (24094): │ #0   AppLogger.w (package:live_stream_app/core/utils/logger.dart:25:13)
logger.dart:25
I/flutter (24094): │ #1   WebRTCService.getStreamStats (package:live_stream_app/services/webrtc_service.dart:267:19)
webrtc_service.dart:267
I/flutter (24094): ├┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄
I/flutter (24094): │ 16:16:58.505 (+0:00:21.557208)
I/flutter (24094): ├┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄
I/flutter (24094): │ ⚠️ ⚠️ No packets sent yet - transmission may not be active
I/flutter (24094): └───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────
I/flutter (24094): ┌───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────
I/flutter (24094): │ #0   AppLogger.w (package:live_stream_app/core/utils/logger.dart:25:13)
logger.dart:25
I/flutter (24094): │ #1   WebRTCService.getStreamStats (package:live_stream_app/services/webrtc_service.dart:267:19)
webrtc_service.dart:267
I/flutter (24094): ├┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄
I/flutter (24094): │ 16:17:00.504 (+0:00:23.556837)
I/flutter (24094): ├┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄
I/flutter (24094): │ ⚠️ ⚠️ No packets sent yet - transmission may not be active
I/flutter (24094): └───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────
I/flutter (24094): ┌───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────
I/flutter (24094): │ #0   AppLogger.i (package:live_stream_app/core/utils/logger.dart:21:13)
logger.dart:21
I/flutter (24094): │ #1   WebRTCBloc._onStopStreaming (package:live_stream_app/features/live_streaming/presentation/bloc/webrtc_bloc.dart:205:15)
webrtc_bloc.dart:205
I/flutter (24094): ├┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄
I/flutter (24094): │ 16:17:02.134 (+0:00:25.186988)
I/flutter (24094): ├┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄
I/flutter (24094): │ 💡 📱 Stopping stream: 725d948e-4d71-42db-a877-0a5abcd6b84c
I/flutter (24094): └───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────
I/flutter (24094): ┌───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────
I/flutter (24094): │ #0   AppLogger.i (package:live_stream_app/core/utils/logger.dart:21:13)
logger.dart:21
I/flutter (24094): │ #1   WebRTCService.closeConnection (package:live_stream_app/services/webrtc_service.dart:292:17)
webrtc_service.dart:292
I/flutter (24094): ├┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄
I/flutter (24094): │ 16:17:02.138 (+0:00:25.190333)
I/flutter (24094): ├┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄
I/flutter (24094): │ 💡 🛑 Closing WebRTC connection
I/flutter (24094): └───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────
I/flutter (24094): ┌───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────
I/flutter (24094): │ #0   AppLogger.i (package:live_stream_app/core/utils/logger.dart:21:13)
logger.dart:21
I/flutter (24094): │ #1   LiveStreamBloc._onDeleteLiveStream (package:live_stream_app/features/live_streaming/presentation/bloc/live_stream_bloc.dart:51:15)
live_stream_bloc.dart:51
I/flutter (24094): ├┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄
I/flutter (24094): │ 16:17:02.142 (+0:00:25.194056)
I/flutter (24094): ├┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄
I/flutter (24094): │ 💡 📱 Ending live stream: 725d948e-4d71-42db-a877-0a5abcd6b84c
I/flutter (24094): └───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────
I/flutter (24094): ┌───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────
I/flutter (24094): │ #0   AppLogger.i (package:live_stream_app/core/utils/logger.dart:21:13)
logger.dart:21
I/flutter (24094): │ #1   LiveStreamService.endLiveStream (package:live_stream_app/services/live_stream_service.dart:61:17)
live_stream_service.dart:61
I/flutter (24094): ├┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄
I/flutter (24094): │ 16:17:02.143 (+0:00:25.195794)
I/flutter (24094): ├┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄
I/flutter (24094): │ 💡 📡 Ending live stream: 725d948e-4d71-42db-a877-0a5abcd6b84c
I/flutter (24094): └───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────
I/flutter (24094): *** Request ***
I/flutter (24094): uri: https://taller.ourshop.work/api/v1/streams/725d948e-4d71-42db-a877-0a5abcd6b84c/end
I/flutter (24094): method: PUT
I/flutter (24094): responseType: ResponseType.json
I/flutter (24094): followRedirects: true
I/flutter (24094): persistentConnection: true
I/flutter (24094): connectTimeout: 0:00:30.000000
I/flutter (24094): sendTimeout: null
I/flutter (24094): receiveTimeout: 0:00:30.000000
I/flutter (24094): receiveDataWhenStatusError: true
I/flutter (24094): extra: {}
I/flutter (24094): headers:
I/flutter (24094):  Content-Type: application/json
I/flutter (24094):  Accept: application/json
I/flutter (24094): data:
I/flutter (24094): null
I/flutter (24094): 
W/FlutterWebRTCPlugin(24094): FlutterRTCVideoRenderer.setVideoTrack, set video track to null
D/VideoFilterProcessor(24094): Capturer stopped
D/FlutterWebRTCPlugin(24094): CameraEventsHandler.waitForCameraClosed
I/gralloc4(24094): unregister: id=1e800001785
I/gralloc4(24094): unregister: id=1e800001786
I/gralloc4(24094): unregister: id=1e800001787
I/gralloc4(24094): unregister: id=1e800001788
I/gralloc4(24094): unregister: id=1e800001789
D/FlutterWebRTCPlugin(24094): CameraEventsHandler.onFirstFrameAvailable
D/FlutterWebRTCPlugin(24094): onConnectionChangeCLOSED
I/flutter (24094): *** Request ***
I/flutter (24094): uri: https://taller.ourshop.work/api/v1/streams/725d948e-4d71-42db-a877-0a5abcd6b84c/webrtc
I/flutter (24094): method: DELETE
I/flutter (24094): responseType: ResponseType.json
I/flutter (24094): followRedirects: true
I/flutter (24094): persistentConnection: true
I/flutter (24094): connectTimeout: 0:00:30.000000
I/flutter (24094): sendTimeout: null
I/flutter (24094): receiveTimeout: 0:00:30.000000
I/flutter (24094): receiveDataWhenStatusError: true
I/flutter (24094): extra: {}
I/flutter (24094): headers:
I/flutter (24094):  Content-Type: application/json
I/flutter (24094):  Accept: application/json
I/flutter (24094): data:
I/flutter (24094): null
I/flutter (24094): 
I/flutter (24094): *** Response ***
I/flutter (24094): uri: https://taller.ourshop.work/api/v1/streams/725d948e-4d71-42db-a877-0a5abcd6b84c/end
I/flutter (24094): statusCode: 200
I/flutter (24094): headers:
I/flutter (24094):  connection: keep-alive
I/flutter (24094):  content-type: application/json
I/flutter (24094):  date: Thu, 22 Jan 2026 21:17:02 GMT
I/flutter (24094):  vary: Origin
I/flutter (24094): 	Access-Control-Request-Method
I/flutter (24094): 	Access-Control-Request-Headers
I/flutter (24094):  content-length: 284
I/flutter (24094):  server: nginx/1.24.0 (Ubuntu)
I/flutter (24094): Response Text:
I/flutter (24094): {"id":"725d948e-4d71-42db-a877-0a5abcd6b84c","streamKey":"3784366517594c26a5b234552fa5d1ec","hlsUrl":null,"title":"hhhh","description":null,"status":"ENDED","createdAt":"2026-01-22T21:16:43.314711Z","startedAt":"2026-01-22T21:16:47.847007Z","endedAt":"2026-01-22T21:17:02.881227060Z"}
I/flutter (24094): 
I/flutter (24094): ┌───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────
I/flutter (24094): │ #0   AppLogger.i (package:live_stream_app/core/utils/logger.dart:21:13)
logger.dart:21
I/flutter (24094): │ #1   LiveStreamService.endLiveStream (package:live_stream_app/services/live_stream_service.dart:67:17)
live_stream_service.dart:67
I/flutter (24094): ├┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄
I/flutter (24094): │ 16:17:02.909 (+0:00:25.961894)
I/flutter (24094): ├┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄
I/flutter (24094): │ 💡 ✅ Live stream ended
I/flutter (24094): └───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────
I/flutter (24094): ┌───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────
I/flutter (24094): │ #0   AppLogger.i (package:live_stream_app/core/utils/logger.dart:21:13)
logger.dart:21
I/flutter (24094): │ #1   LiveStreamBloc._onDeleteLiveStream (package:live_stream_app/features/live_streaming/presentation/bloc/live_stream_bloc.dart:56:17)
live_stream_bloc.dart:56
I/flutter (24094): ├┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄
I/flutter (24094): │ 16:17:02.911 (+0:00:25.963184)
I/flutter (24094): ├┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄
I/flutter (24094): │ 💡 ✅ Live stream ended successfully
I/flutter (24094): └───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────
I/flutter (24094): *** Response ***
I/flutter (24094): uri: https://taller.ourshop.work/api/v1/streams/725d948e-4d71-42db-a877-0a5abcd6b84c/webrtc
I/flutter (24094): statusCode: 200
I/flutter (24094): headers:
I/flutter (24094):  connection: keep-alive
I/flutter (24094):  date: Thu, 22 Jan 2026 21:17:03 GMT
I/flutter (24094):  vary: Origin
I/flutter (24094): 	Access-Control-Request-Method
I/flutter (24094): 	Access-Control-Request-Headers
I/flutter (24094):  content-length: 0
I/flutter (24094):  server: nginx/1.24.0 (Ubuntu)
I/flutter (24094): Response Text:
2
I/flutter (24094): 
I/flutter (24094): ┌───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────
I/flutter (24094): │ #0   AppLogger.i (package:live_stream_app/core/utils/logger.dart:21:13)
logger.dart:21
I/flutter (24094): │ #1   WebRTCService.closeConnection (package:live_stream_app/services/webrtc_service.dart:311:19)
webrtc_service.dart:311
I/flutter (24094): ├┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄
I/flutter (24094): │ 16:17:03.031 (+0:00:26.083996)
I/flutter (24094): ├┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄
I/flutter (24094): │ 💡 ✅ Backend notified
I/flutter (24094): └───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────
I/flutter (24094): ┌───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────
I/flutter (24094): │ #0   AppLogger.i (package:live_stream_app/core/utils/logger.dart:21:13)
logger.dart:21
I/flutter (24094): │ #1   WebRTCService.closeConnection (package:live_stream_app/services/webrtc_service.dart:316:17)
webrtc_service.dart:316
I/flutter (24094): ├┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄
I/flutter (24094): │ 16:17:03.033 (+0:00:26.085305)
I/flutter (24094): ├┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄
I/flutter (24094): │ 💡 ✅ Connection closed
I/flutter (24094): └───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────
I/gralloc4(24094): unregister: id=1e800001784
I/gralloc4(24094): unregister: id=1e80000178e
I/gralloc4(24094): unregister: id=1e80000178d
I/gralloc4(24094): unregister: id=1e80000178a
E/BufferQueueProducer(24094): [ImageReader-1080x1920f22m7-24094-17](id:5e1e00000023,api:0,p:-1,c:24094) disconnect: not connected (req=1)
W/libEGL  (24094): EGLNativeWindowType 0xb40000780d866e70 disconnect failed
I/gralloc4(24094): unregister: id=1e800001790
I/gralloc4(24094): unregister: id=1e80000178f
I/gralloc4(24094): unregister: id=1e80000178b
I/gralloc4(24094): unregister: id=1e80000178c
I/flutter (24094): ┌───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────
I/flutter (24094): │ #0   AppLogger.i (package:live_stream_app/core/utils/logger.dart:21:13)
logger.dart:21
I/flutter (24094): │ #1   WebRTCBloc._onStopStreaming (package:live_stream_app/features/live_streaming/presentation/bloc/webrtc_bloc.dart:227:17)
webrtc_bloc.dart:227
I/flutter (24094): ├┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄
I/flutter (24094): │ 16:17:03.047 (+0:00:26.099395)
I/flutter (24094): ├┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄
I/flutter (24094): │ 💡 ✅ Stream stopped successfully
I/flutter (24094): └───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────
12
D/AudioTrack(24094): wirte set SP_FOREGROUND
I/gralloc4(24094): unregister: id=1e80000176f
I/gralloc4(24094): unregister: id=1e800001770
I/gralloc4(24094): unregister: id=1e800001771
2
D/AudioTrack(24094): wirte set SP_FOREGROUND
I/gralloc4(24094): unregister: id=1e800001772
I/gralloc4(24094): unregister: id=1e80000177f
I/gralloc4(24094): unregister: id=1e800001783
W/libEGL  (24094): EGLNativeWindowType 0xb40000780ca3b3f0 disconnect failed
1979
D/AudioTrack(24094): wirte set SP_FOREGROUND
I/chatty  (24094): uid=10224(com.example.curso_lives_flutter) AudioTrackJavaT identical 1 line
161
D/AudioTrack(24094): wirte set SP_FOREGROUND
I/chatty  (24094): uid=10224(com.example.curso_lives_flutter) AudioTrackJavaT identical 1 line
266
D/AudioTrack(24094): wirte set SP_FOREGROUND
2
D/FlutterWebRTCPlugin(24094): CameraEventsHandler.onCameraOpening: cameraName=0
I/ActivityThread(24094): smart_link is  not supported!!!
I/gralloc4(24094): register: id=1e800001796
I/gralloc4(24094): register: id=1e800001797
I/gralloc4(24094): register: id=1e800001798
I/gralloc4(24094): register: id=1e800001799
I/gralloc4(24094): register: id=1e80000179a
D/FlutterWebRTCPlugin(24094): CameraEventsHandler.onFirstFrameAvailable
D/VideoFilterProcessor(24094): Capturer started: true
I/gralloc4(24094): register: id=1e80000179b
I/gralloc4(24094): register: id=1e80000179c
I/gralloc4(24094): register: id=1e80000179d
I/gralloc4(24094): register: id=1e80000179e
I/gralloc4(24094): register: id=1e80000179f
I/gralloc4(24094): unregister: id=1e800001777
D/FlutterWebRTCPlugin(24094): CameraEventsHandler.onFirstFrameAvailable