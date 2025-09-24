//
//  AppDelegate.swift
//  Playground-uikit
//
//  Created by Mekala Prudhvi Reddy on 20/05/25.
//

import UIKit
import mParticle_Apple_SDK
import Rokt_Widget

@main
class AppDelegate: UIResponder, UIApplicationDelegate {



    func application(_ application: UIApplication, didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?) -> Bool {
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 5) {
            let options = MParticleOptions(key: "us2-47601f2c7a67ea478dab38958b6a178f",
                                           secret: "tmlCjlspFNeyhRJpZM7KjE3iOfVZjUb9xbvD9O2o38Q5Sodx6HzC91CJJGcPv-FH") // TODO: Add Key and Secret
            options.environment = .development
            options.logLevel = .verbose
            Rokt.setLoggingEnabled(enable: true)

            MParticle.sharedInstance().start(with: options)
        }
        
        return true
    }

    // MARK: UISceneSession Lifecycle

    func application(_ application: UIApplication, configurationForConnecting connectingSceneSession: UISceneSession, options: UIScene.ConnectionOptions) -> UISceneConfiguration {
        // Called when a new scene session is being created.
        // Use this method to select a configuration to create the new scene with.
        return UISceneConfiguration(name: "Default Configuration", sessionRole: connectingSceneSession.role)
    }

    func application(_ application: UIApplication, didDiscardSceneSessions sceneSessions: Set<UISceneSession>) {
        // Called when the user discards a scene session.
        // If any sessions were discarded while the application was not running, this will be called shortly after application:didFinishLaunchingWithOptions.
        // Use this method to release any resources that were specific to the discarded scenes, as they will not return.
    }


}

