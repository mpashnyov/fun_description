//
//  DescriptionFormatter.swift
//  TestDescription
//
//  Created by Mikhail Pashnyov on 25.10.2019.
//  Copyright © 2019 Mikhail Pashnyov. All rights reserved.
//

import Foundation
import TestLibical

@objc
public class DescriptionFormatter: NSObject {

    @objc
    public func description(of recurranceString:String) -> String? {
        let rule = icalrecurrencetype_from_string(recurranceString)
        return "This description is not implemented"
    }
}
