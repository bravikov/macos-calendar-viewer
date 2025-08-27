# Calendar Viewer

A simple command-line utility for viewing your calendar events on macOS. The application displays your calendar events in a clean, easy-to-read format, showing all days in the selected date range with their respective events.

## Features

- Displays calendar events for a specified date range (default: 7 days)
- Shows all dates in the range, even if there are no events
- Clean, formatted output with localized dates and times
- Filters out all-day events
- Works with the system's built-in Calendar app

## Requirements

- macOS 13.0 (Ventura) or later
- Xcode 14.0 or later (for building from source)
- Swift 5.7 or later

## Installation

### Using Homebrew (coming soon)
```bash
brew install your-username/your-tap/calendar-viewer
```

### Building from Source
1. Clone the repository:
   ```bash
   git clone https://github.com/your-username/macos-calendar-viewer.git
   cd macos-calendar-viewer
   ```

2. Build the project:
   ```bash
   swift build -c release
   ```

3. Run the executable:
   ```bash
   .build/release/calendar-viewer
   ```

## Usage

Run the application without any arguments to see your calendar events for the next 7 days:

```bash
calendar-viewer
```

### Output Format

The application outputs calendar events in the following format:

```
[Date 1]
  [Start Time] - [End Time] [Event Title]
  [Start Time] - [End Time] [Event Title]

[Date 2]
  No events

[Date 3]
  [Start Time] - [End Time] [Event Title]
  ...
```

### First Run

On first run, you'll be prompted to grant calendar access. Follow these steps:

1. Click "OK" when prompted to allow calendar access
2. If you accidentally deny access, you can enable it in:
   - System Settings > Privacy & Security > Calendars
   - Enable access for Terminal (or your terminal emulator)

## Troubleshooting

### No Events Showing
- Ensure you have events in your Calendar app
- Verify the application has calendar access in System Settings > Privacy & Security > Calendars
- Check that your events are not marked as "All Day" (these are filtered out)

### Permission Issues
If you see "Access to calendar not granted":
1. Open System Settings
2. Go to Privacy & Security > Calendars
3. Enable access for Terminal (or your terminal emulator)
4. Run the application again

## Building for Distribution

To create a standalone executable:

```bash
swift build -c release --disable-sandbox
cp .build/release/calendar-viewer /usr/local/bin/
```

## License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## Contributing

Contributions are welcome! Please feel free to submit a Pull Request.

## Author

Dmitry Bravikov - dmitry@bravikov.ru

## Acknowledgments

- Built with Swift and EventKit
- Inspired by the need for a simple CLI calendar viewer
