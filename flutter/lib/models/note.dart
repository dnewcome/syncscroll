import 'package:flutter/material.dart';

class Note {
  final String id;
  final String title;
  final String summary;
  final String body;
  final Color color;

  const Note({
    required this.id,
    required this.title,
    required this.summary,
    required this.body,
    required this.color,
  });
}

const List<Note> mockNotes = [
  Note(
    id: 'note_1',
    title: 'Grocery List',
    summary: 'Weekly shopping essentials',
    body:
        'Milk, eggs, bread, butter, cheese, apples, bananas, chicken breast, rice, pasta, olive oil, garlic, onions, tomatoes, spinach, yogurt, orange juice, coffee beans, dark chocolate, and paper towels. Check the pantry for spices before heading out.',
    color: Colors.amber,
  ),
  Note(
    id: 'note_2',
    title: 'Meeting Notes - Q1 Review',
    summary: 'Key takeaways from the quarterly review',
    body:
        'Revenue up 12% compared to last quarter. Marketing team exceeded lead generation targets by 18%. Engineering shipped 3 major features ahead of schedule. Customer support response time improved to under 2 hours. Action items: finalize Q2 roadmap by Friday, schedule follow-up with design team, review hiring pipeline for two new backend roles.',
    color: Colors.teal,
  ),
  Note(
    id: 'note_3',
    title: 'Travel Plans - Japan',
    summary: 'Two-week itinerary for spring trip',
    body:
        'Day 1-3: Tokyo - Shibuya, Akihabara, Meiji Shrine, Tsukiji outer market. Day 4-5: Hakone - hot springs, Lake Ashi, Mt. Fuji views. Day 6-8: Kyoto - Fushimi Inari, Arashiyama bamboo grove, Kinkaku-ji. Day 9-10: Osaka - Dotonbori, street food tour, Osaka Castle. Day 11-12: Hiroshima and Miyajima Island. Day 13-14: Back to Tokyo for shopping and departure. Budget approximately 3000 USD excluding flights.',
    color: Colors.indigo,
  ),
  Note(
    id: 'note_4',
    title: 'Book Recommendations',
    summary: 'Books suggested by friends this month',
    body:
        'Fiction: "Project Hail Mary" by Andy Weir - space survival story. "Klara and the Sun" by Kazuo Ishiguro - AI perspective novel. Non-fiction: "Atomic Habits" by James Clear - habit building framework. "The Body" by Bill Bryson - human biology tour. Technical: "Designing Data-Intensive Applications" by Martin Kleppmann. Currently reading "Hail Mary" and loving it.',
    color: Colors.deepOrange,
  ),
  Note(
    id: 'note_5',
    title: 'Recipe: Pasta Carbonara',
    summary: 'Authentic Italian carbonara recipe',
    body:
        'Ingredients: 400g spaghetti, 200g guanciale (or pancetta), 4 egg yolks, 100g Pecorino Romano, black pepper. Cook pasta in salted water. Crisp guanciale in a pan. Mix yolks with grated Pecorino and pepper. Toss hot pasta with guanciale, remove from heat, add egg mixture. Toss vigorously. The residual heat cooks the eggs into a creamy sauce. Never add cream - that is not carbonara.',
    color: Colors.red,
  ),
  Note(
    id: 'note_6',
    title: 'Workout Routine',
    summary: 'Monday/Wednesday/Friday split',
    body:
        'Monday - Push: Bench press 4x8, overhead press 3x10, incline dumbbell press 3x10, lateral raises 3x15, tricep pushdowns 3x12. Wednesday - Pull: Deadlift 4x5, barbell rows 4x8, pull-ups 3xmax, face pulls 3x15, bicep curls 3x12. Friday - Legs: Squat 4x8, Romanian deadlift 3x10, leg press 3x12, walking lunges 3x10 each, calf raises 4x15. Rest 60-90 seconds between sets.',
    color: Colors.green,
  ),
  Note(
    id: 'note_7',
    title: 'Project Ideas',
    summary: 'Side projects to explore this year',
    body:
        'Build a personal knowledge base app with full-text search. Create a CLI tool for managing dotfiles across machines. Experiment with generative art using Dart and Flutter. Build a local-first budgeting app with sync. Contribute to an open source Flutter package. Write a blog post series about state management patterns. Try building a multiplayer game with WebSockets.',
    color: Colors.purple,
  ),
  Note(
    id: 'note_8',
    title: 'Home Improvement Tasks',
    summary: 'Repairs and upgrades needed around the house',
    body:
        'Fix the leaky kitchen faucet - probably needs a new cartridge. Repaint the bedroom accent wall - thinking dark navy. Install new shelving in the garage. Replace the weather stripping on the front door. Clean and reseal the deck before summer. Get quotes for replacing the upstairs carpet with hardwood. Organize the tool shed and donate unused items.',
    color: Colors.brown,
  ),
  Note(
    id: 'note_9',
    title: 'Gift Ideas for Mom',
    summary: 'Birthday coming up next month',
    body:
        'She mentioned wanting a nice scarf - check Nordstrom. Cooking class gift card from Sur La Table. New gardening gloves and a set of ceramic planters. Photo book from the family reunion last summer. Subscription to that tea-of-the-month club she saw online. Alternatively, plan a spa day together.',
    color: Colors.pink,
  ),
  Note(
    id: 'note_10',
    title: 'Learning Goals 2026',
    summary: 'Skills and topics to focus on this year',
    body:
        'Complete the advanced Flutter course and build a production app. Learn Rust fundamentals through the official book. Get better at system design - work through "DDIA" and practice on Excalidraw. Improve SQL skills with complex query challenges. Read at least one technical paper per month. Start a small open source project and maintain it consistently.',
    color: Colors.cyan,
  ),
  Note(
    id: 'note_11',
    title: 'Podcast Queue',
    summary: 'Episodes to listen to this week',
    body:
        'Lex Fridman #412 - Interview with a quantum computing researcher. The Changelog - Episode on WebAssembly outside the browser. Syntax.fm - New CSS features in 2026. Huberman Lab - Sleep optimization protocols. Planet Money - The economics of streaming services. CoRecursive - How SQLite was built.',
    color: Colors.lime,
  ),
  Note(
    id: 'note_12',
    title: 'Car Maintenance Log',
    summary: 'Service history and upcoming needs',
    body:
        'Jan 15: Oil change and tire rotation at 45,000 miles. Next oil change due at 50,000. Brake pads measured at 5mm - good for another 10k miles. Need to schedule transmission fluid change. Rear wiper blade is streaking - replace soon. Registration renewal due in March. Consider switching to synthetic oil next time.',
    color: Colors.blueGrey,
  ),
  Note(
    id: 'note_13',
    title: 'Movie Watchlist',
    summary: 'Films to watch on upcoming weekends',
    body:
        'Oppenheimer - still haven\'t seen it. Past Lives - Korean-American drama, heard great things. The Holdovers - Paul Giamatti comedy-drama. Anatomy of a Fall - French courtroom thriller. Godzilla Minus One - Japanese blockbuster with heart. Poor Things - Yorgos Lanthimos visual feast. Rewatch: Blade Runner 2049 for the cinematography.',
    color: Colors.deepPurple,
  ),
  Note(
    id: 'note_14',
    title: 'Garden Planning',
    summary: 'Spring planting schedule and layout',
    body:
        'Start tomato and pepper seedlings indoors in March. Direct sow lettuce, spinach, and peas in early April. Plant herbs (basil, cilantro, rosemary) in containers on the patio. Raised bed 1: tomatoes and basil. Raised bed 2: peppers and eggplant. Raised bed 3: squash and cucumbers. Add marigolds around the border for pest control. Set up drip irrigation before the heat hits.',
    color: Colors.lightGreen,
  ),
  Note(
    id: 'note_15',
    title: 'Budget Review - January',
    summary: 'Monthly spending breakdown and adjustments',
    body:
        'Housing: \$1,800 (on target). Groceries: \$520 (over by \$70 - too many impulse buys). Dining out: \$280 (under budget). Transport: \$150 (gas + parking). Subscriptions: \$85 (need to cancel that unused gym membership). Entertainment: \$120. Savings: \$600 deposited to emergency fund. Goal for February: bring groceries under \$450, redirect savings to vacation fund.',
    color: Colors.orange,
  ),
  Note(
    id: 'note_16',
    title: 'Interview Prep Notes',
    summary: 'Key topics for upcoming technical interview',
    body:
        'Review: binary trees (traversal, balancing), graph algorithms (BFS, DFS, Dijkstra), dynamic programming (memoization vs tabulation), system design (load balancers, caching layers, database sharding). Practice: LeetCode mediums - aim for 2 per day. Behavioral: prepare STAR stories for leadership, conflict resolution, and failure scenarios. Research the company\'s tech stack and recent blog posts.',
    color: Colors.blue,
  ),
  Note(
    id: 'note_17',
    title: 'Weekend Trip to the Coast',
    summary: 'Quick getaway plan for next Saturday',
    body:
        'Leave by 7am to avoid traffic. Stop at the bakery in Half Moon Bay for pastries. Hike the coastal trail at Point Reyes - about 4 miles round trip. Lunch at that seafood shack with the clam chowder. Afternoon: tide pools at Fitzgerald Marine Reserve (check tide charts). Drive back via Highway 1 for sunset views. Pack: layers, sunscreen, binoculars, camera, snacks, water.',
    color: Colors.lightBlue,
  ),
  Note(
    id: 'note_18',
    title: 'Music Practice Schedule',
    summary: 'Weekly guitar practice plan',
    body:
        'Monday: Scales and finger exercises (20 min). Tuesday: Chord transitions and strumming patterns (30 min). Wednesday: Learn new song - currently working on "Blackbird" by The Beatles. Thursday: Music theory - intervals and chord construction. Friday: Free play and improvisation over backing tracks. Weekend: Record a short clip for progress tracking. Long-term goal: play a full set at the open mic night.',
    color: Colors.deepOrangeAccent,
  ),
  Note(
    id: 'note_19',
    title: 'App Feature Wishlist',
    summary: 'Features users have requested',
    body:
        'Dark mode support (most requested). Offline sync with conflict resolution. Markdown formatting in note bodies. Tags and folder organization. Pin important notes to the top. Export to PDF. Collaborative editing for shared notes. Quick capture widget for the home screen. Voice-to-text note creation. Search within attachments.',
    color: Colors.tealAccent,
  ),
  Note(
    id: 'note_20',
    title: 'Philosophy Quotes Collection',
    summary: 'Quotes that resonated recently',
    body:
        '"We suffer more often in imagination than in reality." - Seneca. "The only way to do great work is to love what you do." - Steve Jobs. "He who has a why to live can bear almost any how." - Nietzsche. "The mind is everything. What you think you become." - Buddha. "It is not that we have a short time to live, but that we waste a great deal of it." - Seneca. Keep adding to this when something strikes a chord.',
    color: Colors.grey,
  ),
];
