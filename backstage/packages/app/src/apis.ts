import {
  ScmAuth,
  ScmIntegrationsApi,
  scmIntegrationsApiRef,
} from '@backstage/integration-react';
import {
  AnyApiFactory,
  configApiRef,
  createApiFactory,
} from '@backstage/core-plugin-api';
import {
  catalogApiRef,
  CatalogClient,
} from '@backstage/plugin-catalog-react';

export const apis: AnyApiFactory[] = [
  createApiFactory({
    api: scmIntegrationsApiRef,
    deps: { configApi: configApiRef },
    factory: ({ configApi }) => ScmIntegrationsApi.fromConfig(configApi),
  }),
  createApiFactory({
    api: catalogApiRef,
    deps: { configApi: configApiRef },
    factory: ({ configApi }) => new CatalogClient({ configApi }),
  }),
  ScmAuth.createDefaultApiFactory(),
];

