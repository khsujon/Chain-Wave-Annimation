# Chain Design - Flutter Project

This Flutter project demonstrates a custom designed card layout for chain contributed posts with horizontal scrolling and chain connections between cards.

## Project Structure

### Models
- `lib/models/chain_post.dart` - Contains the ChainPost model class that defines the structure of post data including id, title, content, author, creation date, likes, tags, and optional image URL.

### Pages
- `lib/pages/chain_posts_page.dart` - The main page widget that provides the scaffold, app bar, and layout for the chain posts display. Features a dark theme with gradient backgrounds.

### Widgets
- `lib/widgets/chain_post_card.dart` - Individual post card widget with beautiful gradient backgrounds, displaying post information, tags, author details, and like counts. Each card is designed with rounded corners and shadow effects.
- `lib/widgets/chain_posts_list.dart` - Horizontal scrollable list of chain post cards with sample data. Manages the horizontal ListView and integrates the chain connectors between cards.
- `lib/widgets/chain_connector.dart` - Visual connector element that appears between cards to create the "chain" effect. Features a gradient line with circular chain links.

### Main Entry Point
- `lib/main.dart` - Clean entry point that initializes the app and sets up the Material theme.

## Features

- **Horizontal Scrolling**: Cards are displayed in a horizontal scrollable list
- **Chain Connections**: Visual connectors between cards create a chain-like appearance
- **Beautiful Design**: Gradient backgrounds, rounded corners, and shadow effects
- **Post Information**: Each card displays title, content preview, author, timestamp, tags, and likes
- **Responsive Layout**: Cards maintain consistent sizing and spacing
- **Dark Theme**: Modern dark color scheme with purple/blue gradients

## Sample Data

The project includes sample posts covering various topics like AI, sustainability, Flutter development, digital art, and space exploration to demonstrate the design.

## Running the Project

```bash
flutter run
```

This will launch the app showing the chain posts interface with the horizontally scrollable cards connected by chain elements.
