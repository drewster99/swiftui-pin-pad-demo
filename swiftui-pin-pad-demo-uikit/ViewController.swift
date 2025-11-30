//
//  ViewController.swift
//  swiftui-pin-pad-demo-uikit
//
//  Created by Andrew Benson on 11/13/25.
//

import Foundation
import UIKit
import SwiftUI
import Combine

import swiftui_pin_pad

@Observable
class ViewController: UIViewController {
    @IBOutlet weak var statusLabel: UILabel!
    private var isUnlocked: Bool = false {
        didSet {
            let text = isUnlocked ? "--- UNLOCKED ---" : "*** LOCKED! (use code 12345) ***"
            statusLabel?.text = text
        }
    }


    private var pin: String = ""
    private var pinPadView: some View {
        @Bindable var myself: ViewController = self
        return SwiftUIPINPad(requiredLength: 5, pin: $myself.pin) {
            Text("Enter a PIN or something")
        } onPINComplete: { [self] pin in
            if pin == "12345" {
                isUnlocked = true
                return .clearPIN
            } else {
                return .indicateInvalidPIN
            }
        }
    }

    @IBSegueAction func hostingControllerSegue(_ coder: NSCoder) -> UIViewController? {
        let hc = UIHostingController(coder: coder, rootView: pinPadView)
        return hc
    }

    @IBAction func onResetTapped(_ sender: Any) {
        isUnlocked = false
        pin = ""
    }

    private var cancellables: Set<AnyCancellable> = []
    override func viewDidLoad() {
        super.viewDidLoad()
        isUnlocked = false
    }
}

