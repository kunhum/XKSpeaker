//
//  ViewController.swift
//  XKSpeaker
//
//  Created by kunhum on 02/14/2026.
//  Copyright (c) 2026 kunhum. All rights reserved.
//

import UIKit
import XKSpeaker

class ViewController: UIViewController {

    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view, typically from a nib.
    }

    override func didReceiveMemoryWarning() {
        super.didReceiveMemoryWarning()
        // Dispose of any resources that can be recreated.
    }

    override func touchesBegan(_ touches: Set<UITouch>, with event: UIEvent?) {
        super.touchesBegan(touches, with: event)
        
        XKSpeaker.shared.speak("你好，有新订单咯")
    }
}

