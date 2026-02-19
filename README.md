# Final Project Report – Mobile Application Programming by Bartlomiej Gorczyca

Project Description

The project presents a mobile application created using the Flutter technology, whose main goal is to enable users to log in, register, and browse a list of tasks. The application uses the Dart programming language version 3.9.2 and key external packages, including shared_preferences for storing simple local data and very_good_analysis for code quality control.

The project architecture is based on dividing the code into folders. The models folder contains data model definitions, the pages folder groups all application screens and reusable components, and the utils folder stores helper files containing color definitions, paths to graphic resources, and text constants. The application entry point is located in the main.dart file, which is responsible for initialization and conditional redirection of the user to the appropriate screen based on the saved login state.

The application starts by checking the isLoggedIn value in SharedPreferences, which determines whether the user was previously logged in. Based on this value, the application displays the main screen HomeView for a logged-in user or the login screen LoginView otherwise. The login screen contains a form with email format validation and a data verification mechanism that first checks the saved user data and then compares it with default test credentials. After successful verification, the application saves the isLoggedIn flag and redirects to the main screen.


<img width="641" height="1352" alt="image" src="https://github.com/user-attachments/assets/022d74c7-7610-4b6b-85d8-46f4a6697553" />


Login Screen


<img width="641" height="1352" alt="image" src="https://github.com/user-attachments/assets/fea77c4d-ca44-4e04-97f9-ce69b3c2b7c0" />


After entering incorrect login credentials


The registration screen allows new users to create an account via a form with fields for first name, email, password, and password confirmation. The implementation includes validation checking the correctness of the email format, a minimum password length of six characters, and password consistency. After successful validation, the data is saved to SharedPreferences, and the application automatically logs in the user and redirects to the main screen.


<img width="402" height="832" alt="image" src="https://github.com/user-attachments/assets/87b794e0-9bc9-4468-936f-991381129723" />


Registration Screen

The main screen HomeView displays a list of tasks in the form of scrollable cards. In the current implementation, the screen operates on fifteen static tasks hard-coded in the source code. Each task contains a title, description, and modification date. The interface includes a logout button that resets the isLoggedIn flag and redirects to the login screen.


<img width="625" height="1383" alt="image" src="https://github.com/user-attachments/assets/c4a75c39-a648-41ea-86b8-c163a832ce34" />


Home Screen


The TaskModel model represents a single task and contains the properties id, title, description, and modifiedAt. The BasicTextFormField component is a reusable widget that supports icons, validation, hiding text for passwords, and a consistent visual style.

CONCLUSIONS

The implementation includes a user authentication system, screen navigation, data validation, and application state persistence. The project correctly uses state management mechanisms with StatefulWidget and setState, the Navigator navigation system, and asynchronous programming with async and await. Separation of responsibilities between application layers, creation of reusable components, and centralization of constants in the utils folder reduce code duplication and facilitate application maintenance. The authentication system with validation and session persistence eliminates the need to log in again on each application launch.

Security is an area that requires attention, as passwords are stored in SharedPreferences in plain text without encryption. Authentication based solely on local data prevents synchronization between devices. Data validation relies on a simple check for the presence of the “@” symbol and a dot in the email, which does not guarantee full correctness of the address. Further development should focus on implementing full CRUD functionality with an SQLite database and securing data through password hashing. Expanding the interface with categories, filters, and a search function, as well as migrating to advanced state management, would increase the usability and scalability of the application.

In summary, the project constitutes a solid demonstration of Flutter’s basic capabilities and can serve as a foundation for building a fully functional production application. The implemented functionalities cover key aspects of a simple mobile application, and the identified limitations indicate a clear path for further improvement.
