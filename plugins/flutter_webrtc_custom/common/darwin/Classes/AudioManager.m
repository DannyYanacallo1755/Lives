#import "AudioManager.h"
#import "AudioProcessingAdapter.h"

@implementation AudioManager {
  RTCDefaultAudioProcessingModule* _audioProcessingModule;
  AudioProcessingAdapter* _capturePostProcessingAdapter;
  AudioProcessingAdapter* _renderPreProcessingAdapter;
}

@synthesize capturePostProcessingAdapter = _capturePostProcessingAdapter;
@synthesize renderPreProcessingAdapter = _renderPreProcessingAdapter;
@synthesize audioProcessingModule = _audioProcessingModule;

+ (instancetype)sharedInstance {
  static dispatch_once_t onceToken;
  static AudioManager* sharedInstance = nil;
  dispatch_once(&onceToken, ^{
    sharedInstance = [[self alloc] init];
  });
  return sharedInstance;
}

- (instancetype)init {
  if (self = [super init]) {
    @try {
      NSLog(@"[WebRTC-iOS AudioManager] 🎵 Inicializando AudioManager...");
      
      _audioProcessingModule = [[RTCDefaultAudioProcessingModule alloc] init];
      NSLog(@"[WebRTC-iOS AudioManager] ✅ RTCDefaultAudioProcessingModule creado");
      
      _capturePostProcessingAdapter = [[AudioProcessingAdapter alloc] init];
      NSLog(@"[WebRTC-iOS AudioManager] ✅ CapturePostProcessingAdapter creado");
      
      _renderPreProcessingAdapter = [[AudioProcessingAdapter alloc] init];
      NSLog(@"[WebRTC-iOS AudioManager] ✅ RenderPreProcessingAdapter creado");
      
      if (_audioProcessingModule && _capturePostProcessingAdapter) {
        _audioProcessingModule.capturePostProcessingDelegate = _capturePostProcessingAdapter;
        NSLog(@"[WebRTC-iOS AudioManager] ✅ CapturePostProcessingDelegate asignado");
      }
      
      if (_audioProcessingModule && _renderPreProcessingAdapter) {
        _audioProcessingModule.renderPreProcessingDelegate = _renderPreProcessingAdapter;
        NSLog(@"[WebRTC-iOS AudioManager] ✅ RenderPreProcessingDelegate asignado");
      }
      
      NSLog(@"[WebRTC-iOS AudioManager] 🎉 AudioManager inicializado exitosamente");
    }
    @catch (NSException *exception) {
      NSLog(@"[WebRTC-iOS AudioManager] ❌ ERROR durante inicialización: %@", exception.reason);
      NSLog(@"[WebRTC-iOS AudioManager] ❌ Stack trace: %@", [exception callStackSymbols]);
    }
  }
  return self;
}

- (void)addLocalAudioRenderer:(nonnull id<RTCAudioRenderer>)renderer {
  [_capturePostProcessingAdapter addAudioRenderer:renderer];
}

- (void)removeLocalAudioRenderer:(nonnull id<RTCAudioRenderer>)renderer {
  [_capturePostProcessingAdapter removeAudioRenderer:renderer];
}

- (void)addRemoteAudioSink:(nonnull id<RTCAudioRenderer>)sink {
  [_renderPreProcessingAdapter addAudioRenderer:sink];
}

- (void)removeRemoteAudioSink:(nonnull id<RTCAudioRenderer>)sink {
  [_renderPreProcessingAdapter removeAudioRenderer:sink];
}

@end
