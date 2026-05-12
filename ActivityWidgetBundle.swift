//
//  ActivityWidgetBundle.swift
//  ActivityWidget
//
//  Created by Zubear Nassimi on 2023-11-13.
//

import WidgetKit
import SwiftUI

@main
struct ActivityWidgetBundle: WidgetBundle {
    var body: some Widget {
        ActivityWidget()
        ActivityWidgetLiveActivity()
    }
}
