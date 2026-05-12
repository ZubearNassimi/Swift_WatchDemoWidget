//
//  ContentView.swift
//  WatchDemo Watch App
//
//  Created by Zubear Nassimi on 2023-11-13.
//

import SwiftUI

struct ContentView: View {
    
    @ObservedObject var activityHelper = ActivityHelper()
    @State private var activityName : String = "NA"
    
    var body: some View {
        NavigationStack{
            VStack {
                Text(self.activityName)
                #if os(watchOS)
                    .font(.body)
                #else
                    .font(.title)
                #endif
                    .foregroundColor(.red)
                
                Spacer()
                Button(action: {
                    self.getAnotherActivity()
                }){
                    Text("Try Another")
                        .foregroundColor(.green)
                }
                .buttonStyle(.borderedProminent)
                
            }//Vstack
            .padding()
            
            Spacer()
            .navigationBarTitle("Suggest me!")
        }//NavigationStack
        .onAppear(){
            self.getAnotherActivity()
        }
    }//body
    
    private func getAnotherActivity(){
        self.activityHelper.fetchActivity(withCompletion: {activity in
            self.activityName = activity?.activityName ?? "Nothing to do..."
        })
    }//func
}//struct

#Preview {
    ContentView()
}
