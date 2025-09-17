import React from 'react';

function MovieDetail({ movie }) {
  return (
    <div>
      <h2>{movie.title}</h2>
      <p>{movie.description}</p>
    </div>
  );
}

export default MovieDetail;