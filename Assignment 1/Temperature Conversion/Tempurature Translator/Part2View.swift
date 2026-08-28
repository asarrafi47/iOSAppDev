//
//  Part2View.swift
//  Tempurature Translator
//  Assignment 1 Part 2
//  Created by Arman Sarrafi and Christopher Gutierrez Maldonado
//8/25/26


import SwiftUI

struct Part2View: View {
    @State private var inputTemp: String=""
    @State private var conversionResult: String = "N/A"
    @State private var selectedConversion: String = "C to F"
    var body: some View {
        Text("Temperature Conversion")
        
        TextField("Enter Temperature", text: $inputTemp)
            .padding()
        
        HStack{
            Text("Select Conversion: ")
            Picker("", selection: $selectedConversion){
                Text("C to F").tag("C to F")
                Text("F to C").tag("F to C")
            }
            .pickerStyle(.segmented)
        }
        
        Text("Conversion: \(conversionResult)")
        
        HStack{
            Button("Reset"){
                inputTemp = ""
                conversionResult = "N/A"
            }
            Spacer()
            Button("Calculate"){
                if let value = Double(inputTemp){
                    if selectedConversion == "C to F"{
                        let farenheit = value * 9/5 + 32
                        conversionResult = String(format: "%.2f", farenheit)
                    }
                    else{
                        let celsius = (value - 32) * 5/9
                        conversionResult = String(format: "%.2f", celsius)
                    }
                }else{
                    print("Error Invalid temp input")
                    conversionResult = "Invalid Input"
                
                }
            }
        }
    }
}
#Preview {
    Part2View()
}
