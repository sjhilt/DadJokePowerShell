# Dad Joke Fetcher

This PowerShell script fetches a random dad joke from an API and displays it with emojis in both the console and a popup window.

## Features

- Fetches random dad jokes from the icanhazdadjoke.com API
- Displays jokes with related emojis based on joke content
- Shows jokes in both the console and a stylish popup window
- Implements error handling and logging for better troubleshooting
- Checks for internet connectivity before fetching jokes
- Uses a batch file for easy execution on Windows systems

## Requirements

- Windows operating system
- PowerShell 5.1 or later
- Active internet connection

## Installation

1. Clone this repository or download it as a ZIP file.
2. Extract the contents to your desired location.

## Usage

1. Navigate to the DadJokeFetcher directory.
2. Double-click the `fetch_dad_joke.bat` file to execute the script.
3. Alternatively, you can run the PowerShell script directly from PowerShell:
   ```powershell
   powershell -ExecutionPolicy Bypass -File "fetch_dad_joke.ps1"
   ```

## File Structure

- `fetch_dad_joke.bat`: Batch file for easy execution
- `fetch_dad_joke.ps1`: Main PowerShell script
- `README.md`: This file, containing project information and instructions
- `fetch_dad_joke_log.txt`: Log file for troubleshooting (created when the script runs)

## How It Works

1. The script checks for an active internet connection.
2. It fetches a random dad joke from the icanhazdadjoke.com API.
3. The joke is analyzed to match relevant emojis based on its content.
4. The joke is displayed in the console with the matched emojis.
5. A popup window appears with the joke and emojis.
6. The script logs its actions for troubleshooting purposes.

## Note on Emoji Rendering

Emoji rendering may vary depending on your system's font support and Windows version. Some systems may display emojis in color, while others may show them in line art style.

## Troubleshooting

If you encounter any issues:
1. Check the `fetch_dad_joke_log.txt` file for error messages and execution details.
2. Ensure you have an active internet connection.
3. Make sure you're running the script from the DadJokeFetcher directory.
4. Verify that PowerShell 5.1 or later is installed on your system.

## License

This project is open source and available under the MIT License. See the [LICENSE](LICENSE) file for more details.

## Contributing

Contributions to this project are welcome! Here's how you can contribute:

1. Fork the repository
2. Create a new branch (`git checkout -b feature/AmazingFeature`)
3. Make your changes
4. Commit your changes (`git commit -m 'Add some AmazingFeature'`)
5. Push to the branch (`git push origin feature/AmazingFeature`)
6. Open a Pull Request

Please ensure your code adheres to the existing style and includes appropriate comments.

## Author

Your Name

## Acknowledgments

- Thanks to [icanhazdadjoke.com](https://icanhazdadjoke.com/) for providing the dad jokes API.
- Inspired by the joy of dad jokes and the power of PowerShell.

## Version History

- 1.0.0: Initial release with basic functionality
- 1.1.0: Added emoji matching based on joke content and improved error handling
- 1.2.0: Enhanced documentation and improved error handling

## Future Enhancements

- Add support for multiple joke APIs
- Implement a GUI for easier user interaction
- Create an option to save favorite jokes

For any questions or suggestions, please open an issue in the GitHub repository.
