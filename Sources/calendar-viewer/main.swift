import EventKit
import Foundation

@available(macOS 13.0, *)
@main
struct CalendarViewer {
    private static let eventStore = EKEventStore()
    
    private static let dateFormatter: DateFormatter = {
        let formatter = DateFormatter()
        formatter.locale = Locale(identifier: "ru_RU")
        formatter.dateFormat = "E, d MMMM"
        return formatter
    }()
    
    private static let timeFormatter: DateFormatter = {
        let formatter = DateFormatter()
        formatter.dateStyle = .none
        formatter.timeStyle = .short
        formatter.locale = Locale.current
        return formatter
    }()
    
    static func main() async {
        await fetchBusyTimes()
    }
    
    private static func fetchBusyTimes() async {
        // 1. Request calendar access
        do {
            let granted = try await eventStore.requestAccess(to: .event)
            if !granted {
                print("❌ Calendar access not granted")
                exit(1)
            }
        } catch {
            print("Error requesting access: \(error.localizedDescription)")
            exit(1)
        }
        
        // 2. Continue if access is granted
        let calendars = eventStore.calendars(for: .event)
        let now = Date()
        let daysAhead = 7
        
        guard let endDate = Calendar.current.date(byAdding: .day, value: daysAhead, to: now) else {
            print("Failed to calculate end date")
            return
        }
        
        let calendar = Calendar.current
        var currentDate = now
        var hasEvents = false
        
        // Iterate through all days in the range
        while currentDate <= endDate {
            let startOfDay = calendar.startOfDay(for: currentDate)
            let endOfDay = calendar.date(byAdding: .day, value: 1, to: startOfDay)!
            
            // Skip weekends (Saturday = 7, Sunday = 1)
            let dayOfWeek = calendar.component(.weekday, from: currentDate)
            if dayOfWeek == 1 || dayOfWeek == 7 {
                currentDate = endOfDay
                continue
            }
            
            // Get events for the current day
            let predicate = eventStore.predicateForEvents(withStart: startOfDay, end: endOfDay, calendars: calendars)
            let dayEvents = eventStore.events(matching: predicate)
                .filter { !$0.isAllDay }
                .sorted { $0.startDate < $1.startDate }
            
            // Print the date
            print("\n\(dateFormatter.string(from: startOfDay))")
            
            if dayEvents.isEmpty {
                print("  All day free")
            } else {
                hasEvents = true
                for event in dayEvents {
                    let startTime = timeFormatter.string(from: event.startDate)
                    let endTime = timeFormatter.string(from: event.endDate)
                    print("  \(startTime) - \(endTime) Busy")
                }
            }
            
            // Move to the next day
            currentDate = endOfDay
        }
        
        if !hasEvents {
            print("\nNo events found in the selected period.")
        }
        print()
    }
}
