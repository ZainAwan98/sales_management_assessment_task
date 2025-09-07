# Sales Management System - Flutter Application

A Flutter application for managing sales operations including customer management, product inventory, invoice generation, and sales reporting. Built with clean architecture and modern UI design principles.

## ✨ Key Features

### 🏪 Dashboard & Navigation

- **Modern Material Design 3 UI** with gradient cards and smooth animations
- **Centralized Dashboard** providing quick access to all business modules
- **Responsive Layout** that adapts to different screen sizes
- **Intuitive Navigation** with clear visual hierarchy

### 👥 Customer Management System

- **Complete CRUD Operations** for customer data management
- **Customer Profile Management** with detailed information storage
  - Full name, email, phone number, and address
  - Creation and modification timestamps
- **Real-time Data Validation** with comprehensive form validation
- **Search and Filter Capabilities** for efficient customer lookup
- **Persistent Data Storage** with in-memory simulation

### 📦 Product Management

- **Product CRUD Operations** with comprehensive product details
  - Product images with upload functionality
  - Pricing, stock quantity, and category management
  - Brand information and product descriptions
- **Image Upload System** with file picker integration
- **Category and Brand Organization** for better product classification

### 🧾 Sales Invoice Generation

- **Professional Invoice Creation** with automated numbering system
- **Multi-product Selection** with quantity adjustment controls
- **Real-time Price Calculation** with automatic totals
- **Tax Management** with configurable tax rates (9% default)
- **Customer Selection Integration** with existing customer database
- **Invoice Item Management** with add, edit, and remove functionality

### 📊 Sales Reporting

- **Sales Reports** with date range filtering
- **Revenue Analytics** with key performance indicators
- **Visual Data Representation** with charts and graphs

### 🔐 Authentication

- **Login System** with credential validation
- **Session Management** with user state handling
- **Admin Access** (admin@sales.com / admin123)

## 🏗️ Technical Architecture

### Clean Architecture Implementation

This application follows **Clean Architecture** principles with clear separation of concerns:

```
lib/
├── core/                    # Core functionality
│   ├── constants/          # Application constants and configurations
│   ├── errors/            # Custom exceptions and error handling
│   └── network/           # Network layer abstraction
├── features/              # Feature-based modules
│   ├── auth/             # Authentication module
│   │   ├── data/         # Data sources, models, repositories
│   │   ├── domain/       # Entities, use cases, repository interfaces
│   │   └── presentation/ # UI, BLoC, pages, widgets
│   ├── customer/         # Customer management module
│   ├── dashboard/        # Dashboard and navigation
│   ├── product/          # Product inventory module
│   └── sales/           # Sales and reporting module
└── injection_container.dart # Dependency injection setup
```

### State Management

- **BLoC Pattern**: Implemented throughout for predictable state management
- **Event-Driven Architecture**: Clean separation between UI events and business logic
- **Reactive Programming**: Stream-based data flow for real-time updates
- **State Persistence**: Proper state management across app lifecycle

### Design Patterns Used

- **Repository Pattern**: Data access abstraction
- **Dependency Injection**: Loose coupling and testability
- **Factory Pattern**: Object creation management
- **Observer Pattern**: State change notifications
- **Command Pattern**: Action encapsulation in BLoC events

## 🚀 Getting Started

### Prerequisites

- **Flutter SDK**: Version 3.1.0 or higher
- **Dart SDK**: Version 2.17.0 or higher
- **Development Environment**: Android Studio, VS Code, or IntelliJ IDEA
- **Platform Tools**: Android SDK for Android development, Xcode for iOS
- **Device/Emulator**: Physical device or emulator for testing

### Installation & Setup

1. **Clone the Repository**

   ```bash
   git clone https://github.com/ZainAwan98/sales_management_assessment_task.git
   cd sales_management_app
   ```

2. **Install Dependencies**

   ```bash
   flutter pub get
   ```

3. **Verify Flutter Installation**

   ```bash
   flutter doctor
   ```

4. **Run the Application**

   ```bash
   # For development
   flutter run

   # For specific platform
   flutter run -d android
   flutter run -d ios
   ```

### Default Login Credentials

```
Email: admin@sales.com
Password: admin123
```

## 📱 Application Workflow

### User Journey

1. **Authentication**: Secure login with credential validation
2. **Dashboard Navigation**: Access to all business modules
3. **Customer Management**: Add/edit customer information
4. **Product Management**: Manage inventory with images and details
5. **Invoice Creation**: Generate professional invoices with multiple products
6. **Sales Analytics**: View comprehensive reports and analytics

### Business Logic Flow

```
Customer Creation → Product Management → Invoice Generation → Sales Reporting
```

## 🛠️ Dependencies & Packages

### Core Dependencies

```yaml
dependencies:
  flutter: sdk: flutter
  flutter_bloc: ^8.1.3          # State management
  equatable: ^2.0.5             # Value equality
  dartz: ^0.10.1               # Functional programming
  get_it: ^7.6.4               # Dependency injection
  dio: ^5.3.2                  # HTTP client
```

### UI & Functionality

```yaml
fl_chart: ^0.64.0 # Charts and data visualization
image_picker: ^1.0.4 # Image selection functionality
file_picker: ^6.1.1 # File selection
intl: ^0.18.1 # Date formatting and localization
```

### Development Tools

```yaml
dev_dependencies:
  flutter_test: sdk: flutter
  flutter_lints: ^2.0.0       # Code quality and linting
```

## 🎨 UI/UX Design Features

### Material Design 3

- **Modern Color Schemes** with dynamic theming
- **Gradient Cards** for visual appeal
- **Smooth Animations** and transitions
- **Responsive Layouts** for different screen sizes
- **Accessibility Support** with proper contrast and text scaling

### User Experience

- **Intuitive Navigation** with clear visual hierarchy
- **Form Validation** with real-time feedback
- **Loading States** and progress indicators
- **Error Handling** with user-friendly messages
- **Confirmation Dialogs** for destructive actions

## 📊 Data Management

### Data Storage Strategy

- **In-Memory Storage**: Simulated database with persistent data during app session
- **Static Data Models**: Structured data representation
- **CRUD Operations**: Complete Create, Read, Update, Delete functionality
- **Data Validation**: Input sanitization and business rule enforcement

### Data Models

- **Customer Model**: Complete customer information with timestamps
- **Product Model**: Product details with pricing and inventory
- **Sales Invoice Model**: Invoice structure with line items and calculations
- **Sales Report Model**: Analytics data with aggregated metrics

## 🔧 Build & Deployment

### Development Build

```bash
flutter run --debug
```

### Production Build

```bash
# Android APK
flutter build apk --release

# Android App Bundle
flutter build appbundle --release

# iOS
flutter build ios --release
```

## 📱 Supported Platforms

- ✅ **Android** (API level 21+)
- ✅ **iOS** (iOS 11.0+)
- ✅ **Web** (Chrome, Safari, Firefox)
- ✅ **Desktop** (Windows, macOS, Linux)

## 🎯 Current Implementation

### Core Features

- **Clean Architecture**: Separation of concerns with data, domain, and presentation layers
- **BLoC State Management**: Event-driven state management pattern
- **CRUD Operations**: Create, Read, Update, Delete functionality for customers, products, and sales
- **In-Memory Storage**: Simulated database for demonstration purposes
- **Form Validation**: Input validation with error messages
- **Image Upload**: File picker integration for product images
- **Invoice Generation**: Dynamic pricing and tax calculations
- **Sales Analytics**: Basic reporting with charts

## 📋 Assignment Requirements Fulfilled

### ✅ Core Requirements

- [x] **Customer Management**: Complete CRUD with form validation
- [x] **Product Management**: Inventory system with image upload
- [x] **Sales Invoice**: Professional invoice generation with calculations
- [x] **Sales Reports**: Analytics dashboard with filtering
- [x] **Authentication**: Secure login system
- [x] **Navigation**: Intuitive app navigation and routing

### ✅ Technical Requirements

- [x] **Flutter Framework**: Latest stable version implementation
- [x] **State Management**: BLoC pattern implementation
- [x] **Clean Architecture**: Proper layered architecture
- [x] **Code Quality**: Professional coding standards
- [x] **UI/UX Design**: Modern Material Design implementation
- [x] **Error Handling**: Comprehensive error management

### ✅ Additional Features

- [x] **Image Upload**: Product image management
- [x] **Data Validation**: Input sanitization and validation
- [x] **Responsive Design**: Multi-screen compatibility
- [x] **Professional UI**: Modern design with animations
- [x] **Business Logic**: Complete sales workflow implementation

## 🚀 Future Enhancements

### Potential Improvements

- [ ] **Database Integration**: Real database (SQLite, Firebase, PostgreSQL)
- [ ] **Cloud Synchronization**: Multi-device data sync
- [ ] **Advanced Analytics**: Machine learning insights
- [ ] **Multi-language Support**: Internationalization
- [ ] **Offline Functionality**: Local data caching
- [ ] **PDF Export**: Invoice and report PDF generation
- [ ] **Barcode Scanning**: Product identification
- [ ] **Push Notifications**: Real-time updates
- [ ] **Multi-user Support**: Role-based access control
- [ ] **API Integration**: Third-party service integration
- [ ] **Comprehensive testing**: Integration, widget and unit testing

## Contact & Support

### Developer Information

- **Developer**: Muhammad Zain Ul Islam
- **GitHub**: [ZainAwan98](https://github.com/ZainAwan98)
- **Repository**: [Sales Management Assessment](https://github.com/ZainAwan98/sales_management_assessment_task)

## 📄 License

This project is developed as an assignment demonstration showcasing Flutter development skills and clean architecture principles.
