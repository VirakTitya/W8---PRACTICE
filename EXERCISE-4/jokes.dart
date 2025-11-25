class Joke {
  final int id;
  final String title;
  final String description;

  Joke({required this.id, required this.title, required this.description});
}

// A simple database of jokes (20+ items)
final List<Joke> sampleJokes = List<Joke>.unmodifiable([
  Joke(id: 1, title: 'Why did the chicken', description: 'Why did the chicken cross the road? To get to the other side.'),
  Joke(id: 2, title: 'Broken pencil', description: 'I tried to write with a broken pencil, but it was pointless.'),
  Joke(id: 3, title: 'Time flies', description: 'Time flies like an arrow; fruit flies like a banana.'),
  Joke(id: 4, title: 'Math joke', description: 'Why was six afraid of seven? Because 7 8 (ate) 9.'),
  Joke(id: 5, title: 'Skeleton', description: 'Why don\'t skeletons fight each other? They don\'t have the guts.'),
  Joke(id: 6, title: 'Elevator joke', description: 'I know a joke about elevators, but it\'s an uplifting experience.'),
  Joke(id: 7, title: 'Coffee', description: 'Want to hear a joke about coffee? It\'s better when it\'s grounded.'),
  Joke(id: 8, title: 'Memory', description: 'I changed my iPod name to Titanic. It\'s syncing now.'),
  Joke(id: 9, title: 'Camping', description: 'I went to a restaurant that serves “breakfast at any time.” So I ordered French Toast during the Renaissance.'),
  Joke(id: 10, title: 'Bicycle', description: 'I own a bike that can\'t stand on its own. It\'s two-tired.'),
  Joke(id: 11, title: 'Bees', description: 'What do you call a bee that can\'t make up its mind? A maybe.'),
  Joke(id: 12, title: 'Ocean', description: 'I\'m reading a book about anti-gravity. It\'s impossible to put down.'),
  Joke(id: 13, title: 'Computer', description: 'Why was the computer cold? It left its Windows open.'),
  Joke(id: 14, title: 'Music', description: 'Why did the scarecrow win an award? He was outstanding in his field.'),
  Joke(id: 15, title: 'Library', description: 'I told my suitcases there would be no vacation this year. Now I\'m dealing with emotional baggage.'),
  Joke(id: 16, title: 'Shoes', description: 'I tried to catch some fog earlier. I mist.'),
  Joke(id: 17, title: 'Math', description: 'Parallel lines have so much in common. It\'s a shame they\'ll never meet.'),
  Joke(id: 18, title: 'Doctor', description: 'Did you hear about the claustrophobic astronaut? He just needed a little space.'),
  Joke(id: 19, title: 'Vegetable', description: 'Why did the tomato turn red? Because it saw the salad dressing.'),
  Joke(id: 20, title: 'Phone', description: 'Why don\'t scientists trust atoms? Because they make up everything.'),
]);
