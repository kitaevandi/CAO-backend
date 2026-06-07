const express = require('express');
const router = express.Router();
const pool = require('../db');
const { authMiddleware, adminMiddleware } = require('../middleware/auth');

const CategoryFilterStrategy =
  require('../strategies/CategoryFilterStrategy');

const SearchFilterStrategy =
  require('../strategies/SearchFilterStrategy');

const ApprovePlaceCommand =
    require('../commands/ApprovePlaceCommand');

const DeletePlaceCommand =
    require('../commands/DeletePlaceCommand');

async function getPlaceDetails(placeId) {
  const [categories] = await pool.query(
    `SELECT c.id, c.name, c.slug FROM categories c
     JOIN place_categories pc ON c.id = pc.categoryId
     WHERE pc.placeId = ?`, [placeId]
  );
  const [tags] = await pool.query(
    `SELECT t.id, t.name, t.slug FROM tags t
     JOIN place_tags pt ON t.id = pt.tagId
     WHERE pt.placeId = ?`, [placeId]
  );
  return { categories, tags };
}

// GET /api/places
router.get('/', async (req, res) => {
  try {
    const { category, search, page = 1, limit = 10 } = req.query;
    const offset = (parseInt(page) - 1) * parseInt(limit);
    let where = 'WHERE p.status = "approved"';
    const params = [];

    const strategies = [];

    if (category) {
      strategies.push({
        strategy: new CategoryFilterStrategy(),
        value: category
      });
    }

    if (search) {
      strategies.push({
        strategy: new SearchFilterStrategy(),
        value: search
      });
    }

    for (const item of strategies) {

      const result =
        item.strategy.apply(
          where,
          params,
          item.value
        );

      where = result.where;
    }
    const [places] = await pool.query(
      `SELECT p.*, u.name as userName FROM places p
       LEFT JOIN users u ON u.id = p.submittedBy
       ${where} ORDER BY p.createdAt DESC LIMIT ? OFFSET ?`,
      [...params, parseInt(limit), offset]
    );
    const [countRows] = await pool.query(
      `SELECT COUNT(*) as total FROM places p ${where}`, params
    );
    const result = await Promise.all(places.map(async (p) => {
      const { categories, tags } = await getPlaceDetails(p.id);
      return { ...p, categories, tags };
    }));
    res.json({ success: true, data: result, meta: { page: parseInt(page), limit: parseInt(limit), total: countRows[0].total } });
  } catch (e) {
    console.error(e);
    res.status(500).json({ success: false, message: 'Server error' });
  }
});

// GET /api/places/admin/pending
router.get('/admin/pending', authMiddleware, adminMiddleware, async (req, res) => {
  try {
    const { search } = req.query;
    let where = 'WHERE p.status = "pending"';
    const params = [];
    if (search) {
      where += ' AND (p.name LIKE ? OR p.address LIKE ?)';
      params.push(`%${search}%`, `%${search}%`);
    }
    const [places] = await pool.query(
      `SELECT p.*, u.name as userName FROM places p
       LEFT JOIN users u ON u.id = p.submittedBy
       ${where} ORDER BY p.createdAt DESC`, params
    );
    const result = await Promise.all(places.map(async (p) => {
      const { categories, tags } = await getPlaceDetails(p.id);
      return { ...p, categories, tags };
    }));
    res.json({ success: true, data: result });
  } catch (e) {
    console.error(e);
    res.status(500).json({ success: false, message: 'Server error' });
  }
});

// GET /api/places/:id
router.get('/:id', async (req, res) => {
  try {
    const [rows] = await pool.query('SELECT * FROM places WHERE id = ?', [req.params.id]);
    if (rows.length === 0) return res.status(404).json({ success: false, message: 'Not found' });
    const { categories, tags } = await getPlaceDetails(rows[0].id);
    res.json({ success: true, data: { ...rows[0], categories, tags } });
  } catch (e) {
    res.status(500).json({ success: false, message: 'Server error' });
  }
});

// POST /api/places
router.post('/', authMiddleware, async (req, res) => {
  try {
    const { name, address, description, openTime, closeTime, coverUrl, categoryIds = [], tagIds = [] } = req.body;
    if (!name || !address) return res.status(400).json({ success: false, message: 'Name and address required' });
    const [result] = await pool.query(
      `INSERT INTO places (name, address, description, openTime, closeTime, coverUrl, submittedBy, status, avgRating, totalReviews, createdAt)
       VALUES (?, ?, ?, ?, ?, ?, ?, 'pending', 0, 0, NOW())`,
      [name, address, description || null, openTime || null, closeTime || null, coverUrl || null, req.user.sub]
    );
    const placeId = result.insertId;
    for (const catId of categoryIds) {
      await pool.query('INSERT INTO place_categories (placeId, categoryId) VALUES (?, ?)', [placeId, catId]);
    }
    for (const tagId of tagIds) {
      await pool.query('INSERT INTO place_tags (placeId, tagId) VALUES (?, ?)', [placeId, tagId]);
    }
    const [place] = await pool.query('SELECT * FROM places WHERE id = ?', [placeId]);
    const { categories, tags } = await getPlaceDetails(placeId);
    res.status(201).json({ success: true, data: { ...place[0], categories, tags } });
  } catch (e) {
    console.error(e);
    res.status(500).json({ success: false, message: 'Server error' });
  }
});

// POST /api/places/:id/approve
router.post('/:id/approve', authMiddleware, adminMiddleware, async (req, res) => {
  try {
    const placeId = req.params.id;
    const approveCommand =
      new ApprovePlaceCommand(placeId);
    await approveCommand.execute();
    const [placeRows] = await pool.query('SELECT * FROM places WHERE id = ?', [placeId]);
    const place = placeRows[0];
    const [users] = await pool.query('SELECT id FROM users WHERE role = "user"');
    if (users.length > 0) {
      const notifValues = users.map(u => [
        u.id,
        'Spot Baru Ditambahkan!',
        `Admin CAO menambahkan tempat baru: ${place.name} di ${place.address}`
      ]);
      await pool.query('INSERT INTO notifications (userId, title, body) VALUES ?', [notifValues]);
    }
    res.json({ success: true, data: { message: 'Place approved' } });
  } catch (e) {
    console.error(e);
    res.status(500).json({ success: false, message: 'Server error' });
  }
});

// DELETE /api/places/:id
router.delete('/:id', authMiddleware, adminMiddleware, async (req, res) => {
  try {
    const deleteCommand =
        new DeletePlaceCommand(req.params.id);
    await deleteCommand.execute();
    res.json({ success: true, data: { message: 'Place deleted' } });
  } catch (e) {
    res.status(500).json({ success: false, message: 'Server error' });
  }
});

// GET /api/places/:id/reviews
router.get('/:id/reviews', async (req, res) => {
  try {
    const [rows] = await pool.query(
      `SELECT c.*, u.name as userName FROM comments c
       LEFT JOIN users u ON u.id = c.userId
       WHERE c.placeId = ? ORDER BY c.createdAt DESC`,
      [req.params.id]
    );
    res.json({ success: true, data: rows });
  } catch (e) {
    res.status(500).json({ success: false, message: 'Server error' });
  }
});

// POST /api/places/:id/reviews
router.post('/:id/reviews', authMiddleware, async (req, res) => {
  try {
    const { body } = req.body;
    if (!body) return res.status(400).json({ success: false, message: 'Body is required' });
    await pool.query(
      'INSERT INTO comments (placeId, userId, body) VALUES (?, ?, ?)',
      [req.params.id, req.user.sub, body]
    );
    const [countResult] = await pool.query(
    'SELECT COUNT(*) as total FROM comments WHERE placeId = ?',
    [req.params.id]
    );
    await pool.query(
    'UPDATE places SET totalReviews = ? WHERE id = ?',
    [countResult[0].total, req.params.id]
    );
    res.status(201).json({ success: true, data: { message: 'Review added' } });
  } catch (e) {
    console.error(e);
    res.status(500).json({ success: false, message: 'Server error' });
  }
});

module.exports = router;
