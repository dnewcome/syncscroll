const { Pool } = require('pg');

const pool = new Pool({
  user: 'dualscroll',
  password: 'dualscroll',
  host: 'localhost',
  port: 5432,
  database: 'dualscroll',
});

async function initDb() {
  // Drop old tables from previous schema
  await pool.query(`
    DROP TABLE IF EXISTS left_items;
    DROP TABLE IF EXISTS right_items;
  `);

  await pool.query(`
    CREATE TABLE IF NOT EXISTS items (
      id SERIAL PRIMARY KEY,
      title TEXT NOT NULL,
      content TEXT NOT NULL,
      sort_order INTEGER NOT NULL
    );
  `);

  // Seed data if table is empty
  const { rows } = await pool.query('SELECT COUNT(*) FROM items');
  if (parseInt(rows[0].count) === 0) {
    const items = [
      { title: 'Getting Started', content: 'This application demonstrates synchronized scrolling between two columns. The left column shows a synopsis of each item, while the right column displays the full content. You can edit any item by clicking on it in the right column.' },
      { title: 'Scroll Synchronization', content: 'The synchronization works by calculating the scroll percentage of one column and applying the same percentage to the other. This ensures that when one column reaches 100%, so does the other. Both columns can control the scroll.' },
      { title: 'Inline Editing', content: 'You can have much longer paragraphs here. Click on any item in the right column to edit its title and content. Changes are saved automatically when you click away, or you can press Ctrl+Enter to save. Press Escape to cancel your changes.' },
      { title: 'Data Persistence', content: 'The content is stored in a PostgreSQL database. When you edit an item, the changes are saved via a REST API and persisted to the database. Refreshing the page will show your updated content.' },
      { title: 'Proportional Scrolling', content: 'Both columns maintain their own scrollbars, and scrolling either one controls both proportionally. The math ensures perfect alignment at the start and end points regardless of content height differences.' },
      { title: 'Use Cases', content: 'This pattern is useful for side-by-side comparisons or master-detail views where the content lengths differ significantly. The left column acts as a table of contents with synopses.' },
      { title: 'Architecture', content: 'The application uses Node.js with Express for the backend, PostgreSQL for data storage, and vanilla JavaScript for the frontend. The right column can extend beyond the visible area based on its content length. It will scroll along with the left column regardless of how much content it contains.' },
      { title: 'Code Editors', content: 'This pattern is commonly used in applications like code editors, documentation viewers, and comparison tools. Each side can have different amounts of content while staying synchronized.' },
      { title: 'No Dependencies', content: 'The frontend implementation is clean and doesn\'t require any external libraries. Just pure JavaScript calculating scroll percentages and applying them proportionally between the two columns.' },
      { title: 'Responsive Design', content: 'Notice how this column has extra content compared to the left. The proportional scrolling handles any difference in content height gracefully, keeping both sides in sync.' },
      { title: 'Extensibility', content: 'More features could be added such as drag-and-drop reordering, adding new items, or deleting existing ones. The database schema supports ordering via the sort_order field.' },
      { title: 'Performance', content: 'The scroll synchronization uses requestAnimationFrame for smooth performance. The source-tracking guard prevents infinite feedback loops between the two scroll event listeners.' },
      { title: 'API Design', content: 'The REST API provides GET and PUT endpoints for the items. The GET endpoint returns all items ordered by sort_order, and the PUT endpoint updates a single item\'s title and content.' },
      { title: 'Database Schema', content: 'Each item has an id, title, content, and sort_order. The sort_order field determines the display order in both columns. The title is shown in both columns while the full content only appears on the right.' },
      { title: 'Final Notes', content: 'You\'ve reached the end! This demo shows how synchronized scrolling with database-backed editable content can create a smooth, interactive experience. Try editing some items to see the persistence in action.' },
    ];
    for (let i = 0; i < items.length; i++) {
      await pool.query(
        'INSERT INTO items (title, content, sort_order) VALUES ($1, $2, $3)',
        [items[i].title, items[i].content, i + 1]
      );
    }
  }

  console.log('Database initialized');
}

module.exports = { pool, initDb };
