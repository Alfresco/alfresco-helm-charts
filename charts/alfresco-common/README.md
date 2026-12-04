---
title: alfresco-common
parent: Charts Reference
---

# alfresco-common

![Version: 6.0.0-alpha.3](https://img.shields.io/badge/Version-6.0.0--alpha.3-informational?style=flat-square) ![Type: library](https://img.shields.io/badge/Type-library-informational?style=flat-square)

A helper subchart to avoid duplication in alfresco charts and set common
external dependencies

Please refer to the [documentation](https://github.com/Alfresco/acs-deployment/blob/master/docs/helm/README.md) for information on the Helm charts and deployment instructions.

## Security context helpers

`alfresco-common.component-pod-security-context` and
`alfresco-common.component-security-context` render the `podSecurityContext`
and `securityContext` values of a component:

| Value                  | Result                                              |
|------------------------|-----------------------------------------------------|
| unset or `null`        | the library defaults are applied                    |
| a non-empty map        | the map is used instead of the defaults             |
| `{}` (empty map)       | no security context at all, this opts out of the defaults |

Charts using these helpers must therefore default the values to `null` (not
`{}`) in their `values.yaml`, otherwise the defaults would never apply.

