# Deprecation

We sometimes have to introduce breaking changes. As we have to do that we try to
be conservative and introduce backward compatible behavior for a period of time
until the next major version of a chart allows us to really withdraw the
compatibility layer.
Below is a list of deprecations in our charts which will be removed in the next major release.

| Description                                                                  | Deprecation in | Removal in |
|------------------------------------------------------------------------------|----------------|------------|
| `alfresco-activiti.activiti-5113.elasticsearch` is now just returning the value of the `ACTIVITI_ES_REST_CLIENT_ADDRESS` entry of the `environment` map.| alfresco-activiti-0.5.1 | alfresco-activiti-1.0.0 |
| `.ingress.extraAnnotations` is deprecated in favor of `.ingress.annotations` | alfresco-search-service-5.1.0, alfresco-connector-msteams-2.1.0, alfresco-connector-ms365-3.1.0 | alfresco-search-service-6.0.0, alfresco-connector-msteams-3.0.0, alfresco-connector-ms365-4.0.0 |

# Breaking changes

## activemq 5.0.0, postgres 1.0.0 and elastic 1.0.0

These charts upgrade their `alfresco-common` dependency from 5.1.0 to 6.0.0.
Review the `alfresco-common` 6.0.0 security-context changes below before upgrading:
an explicit empty `securityContext: {}` or `podSecurityContext: {}` no longer
inherits the hardened defaults. Remove the empty override or use `null` to retain
the defaults; keep `{}` only when intentionally opting out.

The application versions are unchanged. These major chart bumps account for the
incompatible library dependency, not an ActiveMQ, PostgreSQL or Elasticsearch
application upgrade.

## alfresco-common 6.0.0 (first available in 6.0.0-alpha.3)

Charts affected are those depending on `alfresco-common` 6.x: activemq,
alfresco-activiti, alfresco-activiti-admin, alfresco-adf-app,
alfresco-ai-transformer, alfresco-audit-storage, alfresco-connector-cic,
alfresco-connector-ms365, alfresco-connector-msteams, alfresco-repository,
alfresco-search-community, alfresco-search-enterprise, alfresco-search-service
(and its alfresco-insight-zeppelin subchart), alfresco-share,
alfresco-sync-service, alfresco-transform-service, elastic and postgres.

### Empty `securityContext` / `podSecurityContext` no longer apply the defaults

The security context helpers changed how they read the `securityContext` and
`podSecurityContext` values:

| Value             | `alfresco-common` 5.1.0     | `alfresco-common` 6.0.0                                |
|-------------------|-----------------------------|--------------------------------------------------------|
| unset or `null`   | hardened defaults applied   | hardened defaults applied                              |
| `{}` (empty map)  | hardened defaults applied   | **empty `securityContext: {}` rendered, no defaults**  |
| non-empty map     | rendered as given           | rendered as given                                      |

From 6.0.0 an empty map is an explicit opt-out of the defaults. To get the
defaults, the value must be unset or `null`. The charts that used `{}` as their
default (alfresco-adf-app, alfresco-audit-storage, alfresco-connector-cic,
alfresco-repository, alfresco-search-community and alfresco-search-enterprise)
now default to `null`, so default installs keep the hardened defaults.

Existing user values are affected: a `securityContext: {}` or
`podSecurityContext: {}` override, at any level of the values, used to get the
defaults under 5.1.0 and now silently renders an empty security context. To keep
the defaults, replace the empty map with `null` or remove the key:

```yaml
securityContext: null
podSecurityContext: null
```

Setting a key to `null` in your values removes it from the merged values, so the
value is unset and the hardened defaults apply. Keep `{}` only if you really
want to render no security context.

### Default pod security context now sets `fsGroup: 1000`

The default pod security context now includes `fsGroup: 1000`. Workloads that
use the default pod security context get it on upgrade: 1 workload in
alfresco-search-community and 5 in alfresco-search-enterprise with the default
values. Volumes mounted by these pods are group-owned by GID 1000. Set
`podSecurityContext` explicitly if you need a different group.

### Pods restart on upgrade

The checksums of the `secret-messagebroker` and `config-*` resources of
alfresco-transform-service change, so its pods restart during the upgrade. The
names in `imagePullSecrets` are now quoted in the rendered manifests, which has
no effect on behavior.
