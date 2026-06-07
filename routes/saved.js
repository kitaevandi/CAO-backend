const express = require('express');
const router = express.Router();
const pool = require('../db');
const { authMiddleware } = require('../middleware/auth');

// GET /api/saved
router.get('/', authMiddleware, async (req, res) => {
  try {
    const [rows] = await pool.query(
      `SELECT p.* FROM places p
       JOIN saved_places sp ON sp.placeId = p.id
       WHERE sp.userId = ? ORDER BY sp.createdAt DESC`,
      [req.user.sub]
    );

    const result = await Promise.all(rows.map(async (p) => {
      const [categories] = await pool.query(
        `SELECT c.id, c.name, c.slug FROM categories c
         JOIN place_categories pc ON c.id = pc.categoryId WHERE pc.placeId = ?`, [p.id]
      );
      const [tags] = await pool.query(
        `SELECT t.id, t.name, t.slug FROM tags t
         JOIN place_tags pt ON t.id = pt.tagId WHERE pt.placeId = ?`, [p.id]
      );
      return { ...p, categories, tags };
    }));

    res.json({ success: true, data: result });
  } catch (e) {
    res.status(500).json({ success: false, message: 'Server error' });
  }
});

// POST /api/saved
router.post('/', authMiddleware, async (req, res) => {
  try {
    const { placeId } = req.body;
    if (!placeId) return res.status(400).json({ success: false, message: 'placeId required' });

    const [existing] = await pool.query(
      'SELECT * FROM saved_places WHERE userId = ? AND placeId = ?',
      [req.user.sub, placeId]
    );
    if (existing.length > 0) return res.status(200).json({ success: true, data: existing[0] });

    await pool.query('INSERT INTO saved_places (userId, placeId) VALUES (?, ?)', [req.user.sub, placeId]);
    res.status(201).json({ success: true, data: { userId: req.user.sub, placeId } });
  } catch (e) {
    res.status(500).json({ success: false, message: 'Server error' });
  }
});

// GET /api/saved/:placeId — cek apakah disave
router.get('/:placeId', authMiddleware, async (req, res) => {
  try {
    const [rows] = await pool.query(
      'SELECT * FROM saved_places WHERE userId = ? AND placeId = ?',
      [req.user.sub, req.params.placeId]
    );
    res.json({ success: true, data: { saved: rows.length > 0 } });
  } catch (e) {
    res.status(500).json({ success: false, message: 'Server error' });
  }
});

// DELETE /api/saved/:placeId
router.delete('/:placeId', authMiddleware, async (req, res) => {
  try {
    await pool.query(
      'DELETE FROM saved_places WHERE userId = ? AND placeId = ?',
      [req.user.sub, req.params.placeId]
    );
    res.status(204).send();
  } catch (e) {
    res.status(500).json({ success: false, message: 'Server error' });
  }
});

module.exports = router;