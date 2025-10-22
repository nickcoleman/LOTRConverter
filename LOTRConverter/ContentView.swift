//
//  ContentView.swift
//  LOTRConverter
//
//  Created by Nick Coleman on 9/8/25.
//

import SwiftUI
import TipKit

struct ContentView: View {
    @State var showExchangeInfo = false
    @State var showCurrencySelection = false
    
    @State var leftCurrencyAmount = ""
    @State var rightCurrencyAmount = ""
    
    @FocusState var leftTyping
    @FocusState var rightTyping
    
    @State var leftCurrency = Currency.silverPiece
    @State var rightCurrency: Currency = .goldPiece
    
    let currencyTip = CurrencyTip()
    
    var body: some View {
        ZStack {
            Image(.background)
                .resizable()
                .ignoresSafeArea()
            
            VStack {
                Image(.prancingpony)
                    .resizable()
                    .scaledToFit()
                    .frame(height: 200)
                
                Text("Currency Exchange")
                    .font(.largeTitle)
                    .foregroundStyle(.white)
                
                HStack {
                    // Currency
                    VStack {
                        HStack {
                            Image(leftCurrency.image)
                                .resizable()
                                .scaledToFit()
                                .frame(height: 33)
                            
                            // Currency Text: "Silver Piece"
                            Text(leftCurrency.name)
                                .font(.headline)
                                .foregroundStyle(.white)
                            
                        } // End HStack: Silver Currency Info
                        .padding(.bottom, -5)
                        
                        TextField("Amount", text: $leftCurrencyAmount)
                            .keyboardType(.decimalPad)
                            .textFieldStyle(.roundedBorder)
                            .focused($leftTyping)
                            .onChange(of: leftCurrencyAmount) {
                                if leftTyping {
                                    rightCurrencyAmount = leftCurrency.convert(
                                        leftCurrencyAmount,
                                        to: rightCurrency
                                    )
                                }
                            }
                        
                    } // End VStack: Left Currency Section
                    .onTapGesture {
                        showCurrencySelection.toggle()
                        currencyTip.invalidate(reason: .actionPerformed)
                    }
                    .popoverTip(currencyTip, arrowEdge: .top)
                    
                    
                    Image(systemName: "equal")
                        .font(.largeTitle)
                        .foregroundStyle(.white)
                        .symbolEffect(.pulse)
                    
                    VStack {
                        HStack {
                            Text(rightCurrency.name)
                                .font(.headline)
                                .foregroundStyle(.white)
                            
                            Image(rightCurrency.image)
                                .resizable()
                                .scaledToFit()
                                .frame(height: 33)

                            
                        } // End HStack: Gold Currency Info
                        .padding(.bottom, -5)
                        .onTapGesture {
                            showCurrencySelection.toggle()
                            currencyTip.invalidate(reason: .actionPerformed)
                        }
                        .popoverTip(currencyTip, arrowEdge: .top)
                            
                            
                        
                        TextField("Amount", text: $rightCurrencyAmount)
                            .keyboardType(.decimalPad)
                            .textFieldStyle(.roundedBorder)
                            .multilineTextAlignment(.trailing)
                            .focused($rightTyping)
                            .onChange(of: rightCurrencyAmount) {
                                // Only update leftCurrencyAmount if the user is typing in the right field
                                if rightTyping {
                                    leftCurrencyAmount = rightCurrency.convert(
                                        rightCurrencyAmount,
                                        to: leftCurrency
                                    )
                                }
                            }
                        
                    } // End VStack: Right Currency Conversion Section
                } // End HStack: Currency Conversion Section
                .padding()
                .background(.black.opacity(0.5))
                .clipShape(.capsule)
                
                Spacer()
                
                HStack {
                    Spacer()
                    Button {
                        showExchangeInfo.toggle()
                        print("showExchange Value \(showExchangeInfo)" )
                    } label: {
                        Image(systemName: "info.circle.fill")
                            .font(.largeTitle)
                            .foregroundStyle(.white)
                    }
                    .padding(.trailing, 20)
                } // End HStack: Info Button
            } // End Main VStack
        } // End ZStack
        .task {
            try? Tips.configure()
        }
        .onChange(of: leftCurrency) {
            // Whenever the left currency changes such as when a new Coin type is selected, update the right amount
            rightCurrencyAmount = leftCurrency.convert(
                leftCurrencyAmount,
                to: rightCurrency
            )
        }
        .onChange(of: rightCurrency) {
            // Whenever the right currency changes such as when a new Coin type is selected, update the right amount
            rightCurrencyAmount = leftCurrency.convert(
                leftCurrencyAmount,
                to: rightCurrency
            )
        }
        .sheet(isPresented: $showExchangeInfo) {
            ExchangeInfo()
        }
        .sheet(isPresented: $showCurrencySelection) {
            // leftCurrency and rightCurrency are passed as bindings
            //   by having the $ prefix
            // In SelectCurrency, topCurrency and bottomCurrency
            //   are declared as @Binding
            SelectCurrency(
                topCurrency: $leftCurrency,
                bottomCurrency: $rightCurrency
            )
                
        }

    }
}

#Preview {
    ContentView()
}
