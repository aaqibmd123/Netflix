const express = require('express');
const router = express.Router();
const Movie = require('../models/movie');

const movies = [
  { id: 1, title: 'Inception', description: 'A mind-bending thriller.' },
  { id: 2, title: 'Interstellar', description: 'A space exploration epic.' },
];

router.get('/', (req, res) => {
  res.json(movies);
});

module.exports = router;
