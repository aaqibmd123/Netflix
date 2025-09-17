import React, { useEffect, useState } from 'react';
import MovieDetail from './MovieDetail';

function MovieList() {
  const [movies, setMovies] = useState([]);

  useEffect(() => {
    fetch('/api/movies')
      .then(res => res.json())
      .then(data => setMovies(data));
  }, []);

  return (
    <div>
      {movies.map(movie => (
        <MovieDetail key={movie.id} movie={movie} />
      ))}
    </div>
  );
}

export default MovieList;