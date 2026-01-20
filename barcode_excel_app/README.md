# Barcode to Excel (Flutter)

A simple Flutter Android application that scans barcodes and appends the data (Timestamp, Barcode, Quantity, Notes) to a local CSV file. The file can then be exported/shared (e.g., to Google Drive, WhatsApp, Email).

## Features
- **Scan Barcodes**: Uses camera to scan QR codes and Barcodes.
- **Data Entry**: Input Quantity and Notes for each scan.
- **File Management**: Create multiple scan sessions (files) and switch between them.
- **Export**: Share the CSV file to other apps.
- **Offline First**: Data is stored locally on the device.

## How to Run

1.  **Install Flutter**: Ensure you have Flutter SDK installed.
2.  **Open Project**: Open this folder in Terminal/Command Prompt.
3.  **Initialize Project**: Run this command to generate Android build files:
    ```bash
    flutter create .
    ```
4.  **Get Dependencies**:
    ```bash
    flutter pub get
    ```
5.  **Run on Device**: Connect an Android device and run:
    ```bash
    flutter run
    ```

## Permissions
The app will request:
- **Camera**: To scan barcodes.
- **Storage**: To save the CSV files (internal app storage is used).

## Project Structure
- `lib/main.dart`: Contains all the logic (UI, Scanning, File Saving).
- `pubspec.yaml`: Dependencies list.
