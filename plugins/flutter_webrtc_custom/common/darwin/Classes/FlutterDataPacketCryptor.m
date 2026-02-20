#import "FlutterDataPacketCryptor.h"
#import "FlutterRTCFrameCryptor.h"

#include <WebRTC/WebRTC.h>
#import <objc/runtime.h>

@implementation FlutterWebRTCPlugin (DataPacketCryptor)

- (void)handleDataPacketCryptorMethodCall:(nonnull FlutterMethodCall*)call
                                   result:(nonnull FlutterResult)result {
  // ✅ COMENTADO: RTCDataPacketCryptor no disponible en WebRTC SDK 125.x
  NSLog(@"[WebRTC-iOS] ⚠️ DataPacketCryptor no disponible en WebRTC SDK 125.x");
  result([FlutterError errorWithCode:@"NotSupported"
                             message:@"DataPacketCryptor no disponible en WebRTC SDK 125.x"
                             details:nil]);
}

- (void)createDataPacketCryptor:(nonnull NSDictionary*)constraints
                         result:(nonnull FlutterResult)result {
  // ✅ COMENTADO: RTCDataPacketCryptor no disponible en WebRTC SDK 125.x
  NSLog(@"[WebRTC-iOS] ⚠️ createDataPacketCryptor no soportado en WebRTC SDK 125.x");
  result([FlutterError errorWithCode:@"NotSupported"
                             message:@"RTCDataPacketCryptor no disponible en WebRTC SDK 125.x"
                             details:nil]);
}

- (void)dataPacketCryptorEncrypt:(nonnull NSDictionary*)constraints
                          result:(nonnull FlutterResult)result {
  // ✅ COMENTADO: RTCDataPacketCryptor no disponible en WebRTC SDK 125.x
  NSLog(@"[WebRTC-iOS] ⚠️ dataPacketCryptorEncrypt no soportado en WebRTC SDK 125.x");
  result([FlutterError errorWithCode:@"NotSupported"
                             message:@"RTCDataPacketCryptor no disponible en WebRTC SDK 125.x"
                             details:nil]);
}

- (void)dataPacketCryptorDecrypt:(nonnull NSDictionary*)constraints
                          result:(nonnull FlutterResult)result {
  // ✅ COMENTADO: RTCDataPacketCryptor no disponible en WebRTC SDK 125.x
  NSLog(@"[WebRTC-iOS] ⚠️ dataPacketCryptorDecrypt no soportado en WebRTC SDK 125.x");
  result([FlutterError errorWithCode:@"NotSupported"
                             message:@"RTCDataPacketCryptor no disponible en WebRTC SDK 125.x"
                             details:nil]);
}

- (void)dataPacketCryptorDispose:(nonnull NSDictionary*)constraints
                          result:(nonnull FlutterResult)result {
  // ✅ COMENTADO: RTCDataPacketCryptor no disponible en WebRTC SDK 125.x
  NSLog(@"[WebRTC-iOS] ⚠️ dataPacketCryptorDispose no soportado en WebRTC SDK 125.x");
  result([FlutterError errorWithCode:@"NotSupported"
                             message:@"RTCDataPacketCryptor no disponible en WebRTC SDK 125.x"
                             details:nil]);
}

@end