import React from 'react';
import { makeStyles } from '@material-ui/core';

const useStyles = makeStyles({
  svg: {
    width: 'auto',
    height: 40,
  },
});

const LogoIcon = () => {
  const classes = useStyles();

  return (
    <svg
      className={classes.svg}
      xmlns="http://www.w3.org/2000/svg"
      viewBox="0 0 100 100"
    >
      <text x="50%" y="50%" textAnchor="middle" dominantBaseline="middle" fontSize="32" fill="#7df3e1" fontWeight="bold">
        IDP
      </text>
    </svg>
  );
};

export default LogoIcon;

