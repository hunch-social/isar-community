import Flutter
import UIKit

// Exposed to Objective-C as `IsarFlutterLibsPlugin` (pubspec `pluginClass`),
// replacing the Objective-C forwarding wrapper: Swift Package Manager targets
// cannot mix Objective-C and Swift sources.
@objc(IsarFlutterLibsPlugin)
public class SwiftIsarFlutterLibsPlugin: NSObject, FlutterPlugin {
  public static func register(with registrar: FlutterPluginRegistrar) {
    }
    
    public func handle(_ call: FlutterMethodCall, result: @escaping FlutterResult) {
        result(nil)
    }
    
    public func dummyMethodToEnforceBundling() {
    }
}
