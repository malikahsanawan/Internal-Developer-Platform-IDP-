import React from 'react';
import { makeStyles } from '@material-ui/core';

const useStyles = makeStyles({
  svg: {
    width: 'auto',
    height: 40,
  },
  path: {
    fill: '#7df3e1',
  },
});

const LogoFull = () => {
  const classes = useStyles();

  return (
    <svg
      className={classes.svg}
      xmlns="http://www.w3.org/2000/svg"
      viewBox="0 0 400 400"
    >
      <text x="50%" y="50%" textAnchor="middle" dominantBaseline="middle" fontSize="48" fill="#7df3e1" fontWeight="bold">
        IDP
      </text>
    </svg>
  );
};

export default LogoFull;

