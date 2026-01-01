import React from 'react';
import { makeStyles, Theme, Grid, List, Paper } from '@material-ui/core';

import { CatalogResultListItem } from '@backstage/plugin-catalog';
import {
  SearchBar,
  SearchFilter,
  SearchResult,
  SearchResultPager,
  useSearch,
} from '@backstage/plugin-search';
import { Content, Header, Page } from '@backstage/core-components';

const useStyles = makeStyles((theme: Theme) => ({
  bar: {
    padding: theme.spacing(1, 0),
  },
  filters: {
    padding: theme.spacing(2),
    marginTop: theme.spacing(2),
  },
  filter: {
    '& + &': {
      marginTop: theme.spacing(2.5),
    },
  },
}));

export const searchPage = (
  <Page themeId="home">
    <Header title="Search" />
    <Content>
      <Grid container direction="row">
        <Grid item xs={12}>
          <Paper className={useStyles().bar}>
            <SearchBar />
          </Paper>
        </Grid>
        <Grid item xs={3}>
          <Paper className={useStyles().filters}>
            <SearchFilter.Select
              className={useStyles().filter}
              name="kind"
              values={['Component', 'Template']}
            />
            <SearchFilter.Select
              className={useStyles().filter}
              name="lifecycle"
              values={['experimental', 'production']}
            />
          </Paper>
        </Grid>
        <Grid item xs={9}>
          <SearchResult>
            {({ results }) => (
              <List>
                {results.map(({ type, document, highlight, rank }) => {
                  switch (type) {
                    case 'software-catalog':
                      return (
                        <CatalogResultListItem
                          key={document.location}
                          result={document}
                          highlight={highlight}
                          rank={rank}
                        />
                      );
                    default:
                      return null;
                  }
                })}
              </List>
            )}
          </SearchResult>
          <SearchResultPager />
        </Grid>
      </Grid>
    </Content>
  </Page>
);

