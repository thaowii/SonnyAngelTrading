# Sonny Angel Trading App

### Student Information
Name: Katherine Jingxuan Gu, Camila Alvarez, Aaleah Sijera Mendoza, Jessica Do, Thao Nguyen

email:katgu@uw.edu, caaleq@uw.edu, aalmarie@uw.edu, jessdo@uw.edu, nthao8@uw.edu

# How to Build and Run
### For VSCode, running on macOS
1. Clone repo
2. Enter the root directory and run `flutter pub get` in terminal
3. Enter `flutter run` in terminal
4. When prompted, enter `1` in terminal to run on macOS

>Alternatively, instead of doing `flutter run` you could
>1. Open `lib/main.dart`
>2. Click the play button in the top right of the `main.dart` window ('Start Debugging' or 'Run Without Debugging')

### For VSCode, running on iOS Simulator
(Requires XCode)

1. Clone repo
2. Enter the root directory and run `flutter pub get` in terminal
3. On the bottom right of the VSCode window there should be a device listed ('macOS (darwin)', 'Chrome (web-javascript), 'No Device', etc.)
4. A prompt should appear at the top saying to select a device. Select 'Start iOS Simulator'
5. Enter `flutter run` in terminal

## Project Layout
#### lib
`addpage`: Contains `add.dart`, the view for the collection of Sonny Angels that you can 'add to your cart' to trade.

`homepage`: Dart files for the views of when you first open the app (loading_screen.dart, fade_screen.dart, home_screen.dart)

`models`: Dart files for JSON serializable objects.
- `sonny_angel.dart` -  a SonnyAngel object
- `venue.dart` - an object for a store that sells sonny angels

`popup_widgets`: Dart files for the popup dialog boxes that appear when you click a sonny angel

`providers`: Contains the Providers

`services`: Contains the Hive functions

`sonnylocationspage`: Contains `sonny_locations_page.dart`, the view for clicking on the location pin icon which pulls up a list of stores that sell sonny angels

`sonnywidget`: Contains `sonny_widget.dart`, the code for the grid view of sonny angels (used in home_screen.dart)

`trade`: Contains `trade_widget.dart`, the code for the grid view of sonny angels that can be traded and added to your cart (used in add.dart)

#### assets
`images`: Contains the png files for each Sonny Angel

`sonny_angels.json`: JSON data for each Sonny Angel (name, desc, limitedEdition, traded, image)

`stores.json`: JSON data for stores that sell Sonny Angels (name, latitude, longitude, url)

## Data Design and Flow
Data structures: 
    Hive: We used hive to secure data persistence and to save our collections of the add to car function. 

    List: We used lists to add and remove items from our cart function. By using a list, we were able to uphold the items in our cart.

    Map: We used maps to load in data from the JSON file and being able to store the data in map of strings to uphold the name, description, and other features of the item.

By using these data structures, we were able to integrate the data by referencing these files and keeping our code more clean and simple. Also, made it easier when we were switching between state and statless widgets.

Providers: 
    Shop: Shop was a provider in which was the functionality of the add and undo cart function. It was a way for to upkeep the data of the items added into the cart. 

    Position Provider: Position provider was a way for us to allow the locations of shops to rearrange depending on your location. 
    
By having these providers, we were able to call on these files to make our app more reactive and having a seamless transition when intergrating with a new ux screen. 


