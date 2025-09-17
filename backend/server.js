const express = require('express');
const app = express();
const movieRoutes = require('./routes/movies');

app.use(express.json());
app.use('/api/movies', movieRoutes);

const PORT = process.env.PORT || 5000;
app.listen(PORT, () => {
  console.log(`Server running on port ${PORT}`);
});