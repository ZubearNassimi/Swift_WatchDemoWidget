//
//  ActivityWidget.swift
//  ActivityWidget
//
//  Created by Zubear Nassimi on 2023-11-13.
//

import WidgetKit
import SwiftUI

//controller
struct Provider: TimelineProvider {
    
    @ObservedObject var activityHelper = ActivityHelper()
    
    func placeholder(in context: Context) -> SimpleEntry {
        SimpleEntry(date: Date())
    }

    func getSnapshot(in context: Context, completion: @escaping (SimpleEntry) -> ()) {
        let entry = SimpleEntry(date: Date())
        completion(entry)
    }

    func getTimeline(in context: Context, completion: @escaping (Timeline<Entry>) -> ()) {
        var entries: [SimpleEntry] = []
        
        let refreshDuration = Calendar.current.date(byAdding: .second, value: 10, to: Date()) ?? Date()
        
        self.activityHelper.fetchActivity(withCompletion: {activity in
        
            print(#function, activity)
            
            var nextEntry = SimpleEntry(date: Date())
            nextEntry.activity = activity ?? Activity(activity: "Unavailable")
            
            entries.append(nextEntry)
            
            let timeline = Timeline(entries: entries, policy: .after(refreshDuration))
            completion(timeline)
        })
        
        

        // Generate a timeline consisting of five entries an hour apart, starting from the current date.
//        let currentDate = Date()
//        for hourOffset in 0 ..< 5 {
//            let entryDate = Calendar.current.date(byAdding: .hour, value: hourOffset, to: currentDate)!
//            let entry = SimpleEntry(date: entryDate)
//            entries.append(entry)
//        }
//
//        let timeline = Timeline(entries: entries, policy: .atEnd)
//        completion(timeline)
    }
}

//model
struct SimpleEntry: TimelineEntry {
    let date: Date
    var activity : Activity = Activity(activity: "Fetching...")
}

//view
struct ActivityWidgetEntryView : View {
    var entry: Provider.Entry

    var body: some View {
        VStack {
            Text("\(entry.activity.activityName ?? "NA")")
                .font(.title2)
                .foregroundColor(.blue)
                .padding()
        }
        .padding()
    }
}

//configuration
struct ActivityWidget: Widget {
    let kind: String = "ActivityWidget"

    var body: some WidgetConfiguration {
        StaticConfiguration(kind: kind, provider: Provider()) { entry in
            if #available(iOS 17.0, *) {
                ActivityWidgetEntryView(entry: entry)
                    .containerBackground(.fill.tertiary, for: .widget)
            } else {
                ActivityWidgetEntryView(entry: entry)
                    .padding()
                    .background()
            }
        }
        .configurationDisplayName("My Widget")
        .description("This is an example widget.")
        .supportedFamilies([.systemMedium, .systemLarge])
    }
}

//preview
#Preview(as: .systemSmall) {
    ActivityWidget()
} timeline: {
    SimpleEntry(date: .now, activity: Activity())
}
