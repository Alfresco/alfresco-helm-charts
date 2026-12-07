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

## alfresco-common 6.0.0 (first available in 6.0.0-alpha.2): empty `securityContext` / `podSecurityContext` no longer apply the defaults

Up to `alfresco-common` 5.1.0, the security context helpers treated an empty map
(`{}`) like an unset value and applied the hardened defaults (non-root, no
privilege escalation, all capabilities dropped). From `alfresco-common` 6.0.0 an
empty map is applied as is, which lets users opt out of the defaults on purpose.
Charts now default these values to `null` to get the defaults.

Charts affected are those depending on `alfresco-common` 6.x that expose
`securityContext` or `podSecurityContext`: alfresco-adf-app,
alfresco-ai-transformer, alfresco-audit-storage, alfresco-connector-cic,
alfresco-connector-ms365, alfresco-connector-msteams, alfresco-repository,
alfresco-search-community, alfresco-search-enterprise, alfresco-search-service
(and its alfresco-insight-zeppelin subchart), alfresco-share,
alfresco-sync-service and alfresco-transform-service.

None of the chart defaults is an empty map, so default installs are not
affected. Existing user values are: a `securityContext: {}` or
`podSecurityContext: {}` override, at any level of the values, used to get the
defaults and now silently renders an empty security context.

To keep the defaults, replace the empty map with `null` (or remove the key):

```yaml
securityContext: null
podSecurityContext: null
```

Keep `{}` only if you really want to render no security context.
