//
//  CurrencyTip.swift
//  LOTRConverter
//
//  Created by Nick Coleman on 9/29/25.
//

import TipKit

struct CurrencyTip: Tip {
    var title = Text("Change Currency")
    var message: Text? = Text("Tap either currency icon to bring up the conversion screen.")
    var image: Image? = Image(systemName: "hand.tap.fill")
}
