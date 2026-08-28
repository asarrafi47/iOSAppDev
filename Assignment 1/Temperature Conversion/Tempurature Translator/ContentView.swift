//Assignment 1 Part 1
//ContentView.swift
//  Tempurature Translator
// Created by Arman Sarrafi and Christopher Gutierrez Maldonado
//  Created by asarrafi on 8/24/26.
//

import SwiftUI

struct ContentView: View {
    @State private var inputTemp: String = ""
    @State private var conversionResult: String = "N/A"
    var body: some View {
        VStack {
            Text("Temperature Conversion")
            
            TextField("Enter Temperature", text:$inputTemp)
                .padding()
            
            Text("Conversion: \(conversionResult)")
            
            
            Button("C to F"){
                if let celsius = Double(inputTemp){
                    let farenheit = celsius * 9/5 + 32
                    conversionResult = String(format: "%.2f F", farenheit)
                } else{
                    print("Invalid input, retry")
                    conversionResult = "Invalid input"
                }
            }
            Button("F to C"){
                if let farenheit = Double(inputTemp){
                    let celsius = (farenheit - 32) * 5/9
                    conversionResult = String(format: "%.2f C", celsius)
                } else{
                    print("Invalid input, retry")
                    conversionResult = "Invalid input"
                }
            }
            Button("Reset"){
                inputTemp=""
                conversionResult="N/A"
            }
        }
    }
}

#Preview {
    ContentView()
}
