//
//  ContentView.swift
//  WeSplit
//
//  Created by Cyril Yamoah on 02/08/2025.
//

import SwiftUI

struct ContentView: View {
    @State private var checkAmount = 0.00
    @State private var numberOfPeople = 2
    @State private var tipPercentage = 20
    @FocusState private var amountIsFocused: Bool

    let tipPercentages: [Int] = [10, 15, 20, 25, 0]
    
    var totalPerPerson:Double{
        let peopleCount=Double(numberOfPeople)
        let tipAmount=Double(tipPercentage)
        
        let tipValue=(checkAmount*tipAmount)/100
        let totalValue=checkAmount+tipValue
        return totalValue/peopleCount
    }
    
    var body: some View {
        NavigationStack {

            Form {
                Section {
                    TextField(
                        "Check Amount",
                        value: $checkAmount,
                        format: .currency(
                            code: Locale.current.currency?.identifier ?? "USD"
                        )

                    )
                    .keyboardType(.decimalPad)
                    .focused($amountIsFocused)

                    Picker("Number of People", selection: $numberOfPeople) {
                        ForEach(2...99, id: \.self) {
                            Text("\($0) people")
                        }

                    }
                    .pickerStyle(.navigationLink)

                }
                
                Section("How much do you want to tip?"){
                    Picker("Tip percentage",selection: $tipPercentage,){
                        ForEach(tipPercentages,id:\.self){
                            Text($0,format:.percent)
                        }
                    }
                    .pickerStyle(.segmented)
                    
                }
                
                Section {
                    Text(
                        totalPerPerson,
                        format: .currency(
                            code: Locale.current.currency?.identifier ?? "USD"
                        )
                        
                    )
                    .foregroundStyle(tipPercentage == 0 ? .red :.black)
                }
                Section {

                }
            }
            .navigationTitle("WeSplit")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar{
                if amountIsFocused{
                    Button("Done"){
                        amountIsFocused=false
                    }
                }
            }
        }

    }
}

#Preview {
    ContentView()
}
