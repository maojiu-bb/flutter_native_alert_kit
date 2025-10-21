import Flutter
import UIKit

public class FlutterNativeAlertKitPlugin: NSObject, FlutterPlugin {
  public static func register(with registrar: FlutterPluginRegistrar) {
    let channel = FlutterMethodChannel(name: "flutter_native_alert_kit", binaryMessenger: registrar.messenger())
    let instance = FlutterNativeAlertKitPlugin()
    registrar.addMethodCallDelegate(instance, channel: channel)
  }

  public func handle(_ call: FlutterMethodCall, result: @escaping FlutterResult) {
    switch call.method {
    case "getPlatformVersion":
      result("iOS " + UIDevice.current.systemVersion)
      
    case "showAlert":
      showAlert(call: call, result: result)
      
    case "showActionSheet":
      showActionSheet(call: call, result: result)
      
    default:
      result(FlutterMethodNotImplemented)
    }
  }
  
  // MARK: - Show Alert Dialog
  /// Display a native iOS alert dialog with customizable parameters
  /// - Parameters:
  ///   - title: Optional alert title
  ///   - message: Optional alert message
  ///   - cancelText: Text for cancel button (default: "Cancel")
  ///   - confirmText: Text for confirm button (default: "OK")
  ///   - isDestructive: Whether the confirm button should be styled as destructive (red)
  private func showAlert(call: FlutterMethodCall, result: @escaping FlutterResult) {
    guard let args = call.arguments as? [String: Any] else {
      result(FlutterError(code: "INVALID_ARGUMENTS", message: "Arguments are required", details: nil))
      return
    }
    
    let title = args["title"] as? String
    let message = args["message"] as? String
    let cancelText = args["cancelText"] as? String ?? "Cancel"
    let confirmText = args["confirmText"] as? String ?? "OK"
    let isDestructive = args["isDestructive"] as? Bool ?? false
    
    DispatchQueue.main.async {
      let alertController = UIAlertController(
        title: title,
        message: message,
        preferredStyle: .alert
      )
      
      // Cancel button - always returns false
      let cancelAction = UIAlertAction(title: cancelText, style: .cancel) { _ in
        result(false)
      }
      
      // Confirm button - returns true, style based on isDestructive parameter
      let confirmAction = UIAlertAction(
        title: confirmText,
        style: isDestructive ? .destructive : .default
      ) { _ in
        result(true)
      }
      
      alertController.addAction(cancelAction)
      alertController.addAction(confirmAction)
      
      // Present the alert on the top view controller
      if let topVC = self.getTopViewController() {
        topVC.present(alertController, animated: true, completion: nil)
      } else {
        result(FlutterError(code: "NO_VIEW_CONTROLLER", message: "Unable to find top view controller", details: nil))
      }
    }
  }
  
  // MARK: - Show Action Sheet
  /// Display a native iOS action sheet with customizable actions
  /// - Parameters:
  ///   - title: Optional action sheet title
  ///   - message: Optional action sheet message
  ///   - actions: Array of action objects with title, style (default/destructive), and key
  ///   - cancelText: Text for cancel button (default: "Cancel")
  private func showActionSheet(call: FlutterMethodCall, result: @escaping FlutterResult) {
    guard let args = call.arguments as? [String: Any] else {
      result(FlutterError(code: "INVALID_ARGUMENTS", message: "Arguments are required", details: nil))
      return
    }
    
    let title = args["title"] as? String
    let message = args["message"] as? String
    let actions = args["actions"] as? [[String: Any]] ?? []
    let cancelText = args["cancelText"] as? String ?? "Cancel"
    
    DispatchQueue.main.async {
      let actionSheet = UIAlertController(
        title: title,
        message: message,
        preferredStyle: .actionSheet
      )
      
      // Add custom actions from the actions array
      for actionData in actions {
        guard let actionTitle = actionData["title"] as? String,
              let actionKey = actionData["key"] as? String else {
          continue
        }
        
        let actionStyle = actionData["style"] as? String
        let style: UIAlertAction.Style = (actionStyle == "destructive") ? .destructive : .default
        
        let action = UIAlertAction(title: actionTitle, style: style) { _ in
          result(actionKey)
        }
        
        actionSheet.addAction(action)
      }
      
      // Cancel action - returns null
      let cancelAction = UIAlertAction(title: cancelText, style: .cancel) { _ in
        result(nil)
      }
      
      actionSheet.addAction(cancelAction)
      
      // Present the action sheet on the top view controller
      if let topVC = self.getTopViewController() {      
        topVC.present(actionSheet, animated: true, completion: nil)
      } else {
        result(FlutterError(code: "NO_VIEW_CONTROLLER", message: "Unable to find top view controller", details: nil))
      }
    }
  }
  
  // MARK: - Helper Methods
  /// Get the topmost view controller in the view hierarchy
  /// - Returns: The topmost UIViewController or nil if not found
  private func getTopViewController() -> UIViewController? {
    guard let windowScene = UIApplication.shared.connectedScenes.first as? UIWindowScene,
          let rootViewController = windowScene.windows.first(where: { $0.isKeyWindow })?.rootViewController else {
      return nil
    }
    
    return findTopViewController(from: rootViewController)
  }
  
  /// Recursively find the topmost view controller
  /// - Parameter viewController: The starting view controller
  /// - Returns: The topmost UIViewController
  private func findTopViewController(from viewController: UIViewController) -> UIViewController {
    if let presented = viewController.presentedViewController {
      return findTopViewController(from: presented)
    }
    
    if let navigation = viewController as? UINavigationController {
      if let visible = navigation.visibleViewController {
        return findTopViewController(from: visible)
      }
    }
    
    if let tabBar = viewController as? UITabBarController {
      if let selected = tabBar.selectedViewController {
        return findTopViewController(from: selected)
      }
    }
    
    return viewController
  }
}
