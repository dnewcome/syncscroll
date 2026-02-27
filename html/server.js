const express = require('express');
const path = require('path');
const { pool, initDb } = require('./db');

const app = express();
const PORT = 3000;

app.use(express.json());
app.use(express.static(path.join(__dirname, 'public')));

// Get all items
app.get('/api/items', async (req, res) => {
  try {
    const { rows } = await pool.query('SELECT * FROM items ORDER BY sort_order');
    res.json(rows);
  } catch (err) {
    console.error(err);
    res.status(500).json({ error: 'Failed to fetch items' });
  }
});

// Create a new item
app.post('/api/items', async (req, res) => {
  const { title, content } = req.body;

  try {
    const { rows: maxRows } = await pool.query('SELECT COALESCE(MAX(sort_order), 0) AS max_order FROM items');
    const nextOrder = maxRows[0].max_order + 1;

    const { rows } = await pool.query(
      'INSERT INTO items (title, content, sort_order) VALUES ($1, $2, $3) RETURNING *',
      [title || 'New Note', content || '', nextOrder]
    );
    res.status(201).json(rows[0]);
  } catch (err) {
    console.error(err);
    res.status(500).json({ error: 'Failed to create item' });
  }
});

// Update an item
app.put('/api/items/:id', async (req, res) => {
  const { id } = req.params;
  const { title, content } = req.body;

  try {
    const { rows } = await pool.query(
      'UPDATE items SET title = COALESCE($1, title), content = COALESCE($2, content) WHERE id = $3 RETURNING *',
      [title, content, id]
    );
    if (rows.length === 0) {
      return res.status(404).json({ error: 'Item not found' });
    }
    res.json(rows[0]);
  } catch (err) {
    console.error(err);
    res.status(500).json({ error: 'Failed to update item' });
  }
});

initDb()
  .then(() => {
    app.listen(PORT, () => {
      console.log(`Server running at http://localhost:${PORT}`);
    });
  })
  .catch((err) => {
    console.error('Failed to initialize database:', err);
    process.exit(1);
  });
