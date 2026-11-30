import AdjustGoogleOdmPlugin

// Referencing the ODM plugin keeps its Objective-C implementation linked when
// this opt-in Swift package product is selected by Flutter.
private let adjustSdkGoogleOdmPluginClass: AnyClass = ADJOdmPlugin.self
