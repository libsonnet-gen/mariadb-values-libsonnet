{
  auth: {
    // Use custom password files when `auth.usePasswordFiles` is set to `true`. Define path for keys `root` and `user`, also define `replicator` if `architecture` is set to `replication`, and `metrics` if `metrics.enabled` is set to `true`
    withCustomPasswordFiles(customPasswordFiles): { auth+: { customPasswordFiles: customPasswordFiles } },
    // Use custom password files when `auth.usePasswordFiles` is set to `true`. Define path for keys `root` and `user`, also define `replicator` if `architecture` is set to `replication`, and `metrics` if `metrics.enabled` is set to `true`
    //
    // **Note:** This function merges passed data with existing values
    withCustomPasswordFilesMixin(customPasswordFiles): { auth+: { customPasswordFiles+: customPasswordFiles } },
    // Name for a custom database to create
    //
    // Default: `"my_database"`
    withDatabase(database): { auth+: { database: database } },
    // Use existing secret for password details (`auth.rootPassword`, `auth.password`, `auth.replicationPassword` will be ignored and picked up from this secret). The secret has to contain the keys `mariadb-root-password`, `mariadb-replication-password` and `mariadb-password`
    //
    // Default: `""`
    withExistingSecret(existingSecret): { auth+: { existingSecret: existingSecret } },
    // Force users to specify required passwords
    //
    // Default: `false`
    withForcePassword(forcePassword): { auth+: { forcePassword: forcePassword } },
    // Password for the new user. Ignored if existing secret is provided
    //
    // Default: `""`
    withPassword(password): { auth+: { password: password } },
    // MariaDB replication user password. Ignored if existing secret is provided
    //
    // Default: `""`
    withReplicationPassword(replicationPassword): { auth+: { replicationPassword: replicationPassword } },
    // MariaDB replication user
    //
    // Default: `"replicator"`
    withReplicationUser(replicationUser): { auth+: { replicationUser: replicationUser } },
    // Password for the `root` user. Ignored if existing secret is provided.
    //
    // Default: `""`
    withRootPassword(rootPassword): { auth+: { rootPassword: rootPassword } },
    // Mount credentials as files instead of using environment variables
    //
    // Default: `true`
    withUsePasswordFiles(usePasswordFiles): { auth+: { usePasswordFiles: usePasswordFiles } },
    // Name for a custom user to create
    //
    // Default: `""`
    withUsername(username): { auth+: { username: username } },
  },
  // Values of the `common` subchart.
  common: {
    // Default: `"common-chart"`
    withExampleValue(exampleValue): { common+: { exampleValue: exampleValue } },
  },
  diagnosticMode: {
    // Transforms each element using the function f.
    mapArgs(f): { diagnosticMode+: { args: std.map(f, super.args) } },
    // Transforms each element using the function f.
    mapCommand(f): { diagnosticMode+: { command: std.map(f, super.command) } },
    // Args to override all containers in the deployment
    withArgs(args): { diagnosticMode+: { args: if std.isArray(v=args) then args else [args] } },
    // Args to override all containers in the deployment
    //
    // **Note:** This function appends passed data to existing values
    withArgsMixin(args): { diagnosticMode+: { args+: if std.isArray(v=args) then args else [args] } },
    // Command to override all containers in the deployment
    withCommand(command): { diagnosticMode+: { command: if std.isArray(v=command) then command else [command] } },
    // Command to override all containers in the deployment
    //
    // **Note:** This function appends passed data to existing values
    withCommandMixin(command): { diagnosticMode+: { command+: if std.isArray(v=command) then command else [command] } },
    // Enable diagnostic mode (all probes will be disabled and the command will be overridden)
    //
    // Default: `false`
    withEnabled(enabled): { diagnosticMode+: { enabled: enabled } },
  },
  global: {
    compatibility: {
      openshift: {
        // Adapt the securityContext sections of the deployment to make them compatible with Openshift restricted-v2 SCC: remove runAsUser, runAsGroup and fsGroup and let the platform use their allowed default IDs. Possible values: auto (apply if the detected running cluster is Openshift), force (perform the adaptation always), disabled (do not perform adaptation)
        //
        // Default: `"auto"`
        withAdaptSecurityContext(adaptSecurityContext): { global+: { compatibility+: { openshift+: { adaptSecurityContext: adaptSecurityContext } } } },
      },
      withOpenshift(openshift): { global+: { compatibility+: { openshift: openshift } } },
      // **Note:** This function merges passed data with existing values
      withOpenshiftMixin(openshift): { global+: { compatibility+: { openshift+: openshift } } },
    },
    // Transforms each element using the function f.
    mapImagePullSecrets(f): { global+: { imagePullSecrets: std.map(f, super.imagePullSecrets) } },
    security: {
      // Allows skipping image verification
      //
      // Default: `false`
      withAllowInsecureImages(allowInsecureImages): { global+: { security+: { allowInsecureImages: allowInsecureImages } } },
    },
    withCompatibility(compatibility): { global+: { compatibility: compatibility } },
    // **Note:** This function merges passed data with existing values
    withCompatibilityMixin(compatibility): { global+: { compatibility+: compatibility } },
    // Default value for the FIPS configuration (allowed values: '', restricted, relaxed, off). Can be overridden by the 'fips' object
    //
    // Default: `"restricted"`
    withDefaultFips(defaultFips): { global+: { defaultFips: defaultFips } },
    // Global default StorageClass for Persistent Volume(s)
    //
    // Default: `""`
    withDefaultStorageClass(defaultStorageClass): { global+: { defaultStorageClass: defaultStorageClass } },
    // Global Docker registry secret names as an array
    withImagePullSecrets(imagePullSecrets): { global+: { imagePullSecrets: if std.isArray(v=imagePullSecrets) then imagePullSecrets else [imagePullSecrets] } },
    // Global Docker registry secret names as an array
    //
    // **Note:** This function appends passed data to existing values
    withImagePullSecretsMixin(imagePullSecrets): { global+: { imagePullSecrets+: if std.isArray(v=imagePullSecrets) then imagePullSecrets else [imagePullSecrets] } },
    // Global Docker Image registry
    //
    // Default: `""`
    withImageRegistry(imageRegistry): { global+: { imageRegistry: imageRegistry } },
    withSecurity(security): { global+: { security: security } },
    // **Note:** This function merges passed data with existing values
    withSecurityMixin(security): { global+: { security+: security } },
  },
  image: {
    // Transforms each element using the function f.
    mapPullSecrets(f): { image+: { pullSecrets: std.map(f, super.pullSecrets) } },
    // Specify if debug logs should be enabled
    //
    // Default: `false`
    withDebug(debug): { image+: { debug: debug } },
    // MariaDB image digest in the way sha256:aa.... Please note this parameter, if set, will override the tag
    //
    // Default: `""`
    withDigest(digest): { image+: { digest: digest } },
    // MariaDB image pull policy
    //
    // Default: `"IfNotPresent"`
    withPullPolicy(pullPolicy): { image+: { pullPolicy: pullPolicy } },
    // Specify docker-registry secret names as an array
    withPullSecrets(pullSecrets): { image+: { pullSecrets: if std.isArray(v=pullSecrets) then pullSecrets else [pullSecrets] } },
    // Specify docker-registry secret names as an array
    //
    // **Note:** This function appends passed data to existing values
    withPullSecretsMixin(pullSecrets): { image+: { pullSecrets+: if std.isArray(v=pullSecrets) then pullSecrets else [pullSecrets] } },
    // [default: REGISTRY_NAME] MariaDB image registry
    //
    // Default: `"registry-1.docker.io"`
    withRegistry(registry): { image+: { registry: registry } },
    // [default: REPOSITORY_NAME/mariadb] MariaDB image repository
    //
    // Default: `"bitnami/mariadb"`
    withRepository(repository): { image+: { repository: repository } },
    // Default: `"latest"`
    withTag(tag): { image+: { tag: tag } },
  },
  // Transforms each element using the function f.
  mapExtraDeploy(f): { extraDeploy: std.map(f, super.extraDeploy) },
  metrics: {
    // [object] Annotations for the Exporter pod
    annotations: {
      // Default: `"9104"`
      withPrometheusIoPort(prometheusIoPort): { metrics+: { annotations+: { 'prometheus.io/port': prometheusIoPort } } },
      // Default: `"true"`
      withPrometheusIoScrape(prometheusIoScrape): { metrics+: { annotations+: { 'prometheus.io/scrape': prometheusIoScrape } } },
    },
    auth: {
      // Name of an existing secret containing the metrics user
      //
      // Default: `""`
      withExistingSecret(existingSecret): { metrics+: { auth+: { existingSecret: existingSecret } } },
      // MariaDB password for the metrics user. Auto-generated if empty.
      //
      // Default: `""`
      withPassword(password): { metrics+: { auth+: { password: password } } },
      // MariaDB username for the metrics exporter
      //
      // Default: `"exporter"`
      withUsername(username): { metrics+: { auth+: { username: username } } },
    },
    containerPorts: {
      // Container port for http
      //
      // Default: `9104`
      withHttp(http): { metrics+: { containerPorts+: { http: http } } },
    },
    containerSecurityContext: {
      capabilities: {
        // Transforms each element using the function f.
        mapDrop(f): { metrics+: { containerSecurityContext+: { capabilities+: { drop: std.map(f, super.drop) } } } },
        // List of capabilities to be dropped
        withDrop(drop): { metrics+: { containerSecurityContext+: { capabilities+: { drop: if std.isArray(v=drop) then drop else [drop] } } } },
        // List of capabilities to be dropped
        //
        // **Note:** This function appends passed data to existing values
        withDropMixin(drop): { metrics+: { containerSecurityContext+: { capabilities+: { drop+: if std.isArray(v=drop) then drop else [drop] } } } },
      },
      seccompProfile: {
        // Set container's Security Context seccomp profile
        //
        // Default: `"RuntimeDefault"`
        withType(type): { metrics+: { containerSecurityContext+: { seccompProfile+: { type: type } } } },
      },
      // Set metrics container's Security Context allowPrivilegeEscalation
      //
      // Default: `false`
      withAllowPrivilegeEscalation(allowPrivilegeEscalation): { metrics+: { containerSecurityContext+: { allowPrivilegeEscalation: allowPrivilegeEscalation } } },
      withCapabilities(capabilities): { metrics+: { containerSecurityContext+: { capabilities: capabilities } } },
      // **Note:** This function merges passed data with existing values
      withCapabilitiesMixin(capabilities): { metrics+: { containerSecurityContext+: { capabilities+: capabilities } } },
      // Enable security context for MariaDB metrics container
      //
      // Default: `true`
      withEnabled(enabled): { metrics+: { containerSecurityContext+: { enabled: enabled } } },
      // Set metrics container's Security Context privileged
      //
      // Default: `false`
      withPrivileged(privileged): { metrics+: { containerSecurityContext+: { privileged: privileged } } },
      // Set container's Security Context readOnlyRootFilesystem
      //
      // Default: `true`
      withReadOnlyRootFilesystem(readOnlyRootFilesystem): { metrics+: { containerSecurityContext+: { readOnlyRootFilesystem: readOnlyRootFilesystem } } },
      // Group ID for the MariaDB metrics container
      //
      // Default: `1001`
      withRunAsGroup(runAsGroup): { metrics+: { containerSecurityContext+: { runAsGroup: runAsGroup } } },
      // Set metrics container's Security Context runAsNonRoot
      //
      // Default: `true`
      withRunAsNonRoot(runAsNonRoot): { metrics+: { containerSecurityContext+: { runAsNonRoot: runAsNonRoot } } },
      // User ID for the MariaDB metrics container
      //
      // Default: `1001`
      withRunAsUser(runAsUser): { metrics+: { containerSecurityContext+: { runAsUser: runAsUser } } },
      // [object,nullable] Set SELinux options in container
      withSeLinuxOptions(seLinuxOptions): { metrics+: { containerSecurityContext+: { seLinuxOptions: seLinuxOptions } } },
      // [object,nullable] Set SELinux options in container
      //
      // **Note:** This function merges passed data with existing values
      withSeLinuxOptionsMixin(seLinuxOptions): { metrics+: { containerSecurityContext+: { seLinuxOptions+: seLinuxOptions } } },
      withSeccompProfile(seccompProfile): { metrics+: { containerSecurityContext+: { seccompProfile: seccompProfile } } },
      // **Note:** This function merges passed data with existing values
      withSeccompProfileMixin(seccompProfile): { metrics+: { containerSecurityContext+: { seccompProfile+: seccompProfile } } },
    },
    // [object] Extra args to be passed to mysqld_exporter
    extraArgs: {
      // Transforms each element using the function f.
      mapPrimary(f): { metrics+: { extraArgs+: { primary: std.map(f, super.primary) } } },
      // Transforms each element using the function f.
      mapSecondary(f): { metrics+: { extraArgs+: { secondary: std.map(f, super.secondary) } } },
      withPrimary(primary): { metrics+: { extraArgs+: { primary: if std.isArray(v=primary) then primary else [primary] } } },
      // **Note:** This function appends passed data to existing values
      withPrimaryMixin(primary): { metrics+: { extraArgs+: { primary+: if std.isArray(v=primary) then primary else [primary] } } },
      withSecondary(secondary): { metrics+: { extraArgs+: { secondary: if std.isArray(v=secondary) then secondary else [secondary] } } },
      // **Note:** This function appends passed data to existing values
      withSecondaryMixin(secondary): { metrics+: { extraArgs+: { secondary+: if std.isArray(v=secondary) then secondary else [secondary] } } },
    },
    // [object] Optionally specify extra list of additional volumeMounts for the MariaDB metrics container(s)
    extraVolumeMounts: {
      // Transforms each element using the function f.
      mapPrimary(f): { metrics+: { extraVolumeMounts+: { primary: std.map(f, super.primary) } } },
      // Transforms each element using the function f.
      mapSecondary(f): { metrics+: { extraVolumeMounts+: { secondary: std.map(f, super.secondary) } } },
      withPrimary(primary): { metrics+: { extraVolumeMounts+: { primary: if std.isArray(v=primary) then primary else [primary] } } },
      // **Note:** This function appends passed data to existing values
      withPrimaryMixin(primary): { metrics+: { extraVolumeMounts+: { primary+: if std.isArray(v=primary) then primary else [primary] } } },
      withSecondary(secondary): { metrics+: { extraVolumeMounts+: { secondary: if std.isArray(v=secondary) then secondary else [secondary] } } },
      // **Note:** This function appends passed data to existing values
      withSecondaryMixin(secondary): { metrics+: { extraVolumeMounts+: { secondary+: if std.isArray(v=secondary) then secondary else [secondary] } } },
    },
    fips: {
      // Configure Golang FIPS mode: '', 'restricted', 'relaxed', 'off'. If empty (""), 'global.defaultFips' would be used
      //
      // Default: `"relaxed"`
      withGolang(golang): { metrics+: { fips+: { golang: golang } } },
      // Configure OpenSSL FIPS mode: '', 'restricted', 'relaxed', 'off'. If empty (""), 'global.defaultFips' would be used
      //
      // Default: `""`
      withOpenssl(openssl): { metrics+: { fips+: { openssl: openssl } } },
    },
    image: {
      // Transforms each element using the function f.
      mapPullSecrets(f): { metrics+: { image+: { pullSecrets: std.map(f, super.pullSecrets) } } },
      // Exporter image digest in the way sha256:aa.... Please note this parameter, if set, will override the tag
      //
      // Default: `""`
      withDigest(digest): { metrics+: { image+: { digest: digest } } },
      // Exporter image pull policy
      //
      // Default: `"IfNotPresent"`
      withPullPolicy(pullPolicy): { metrics+: { image+: { pullPolicy: pullPolicy } } },
      // Specify docker-registry secret names as an array
      withPullSecrets(pullSecrets): { metrics+: { image+: { pullSecrets: if std.isArray(v=pullSecrets) then pullSecrets else [pullSecrets] } } },
      // Specify docker-registry secret names as an array
      //
      // **Note:** This function appends passed data to existing values
      withPullSecretsMixin(pullSecrets): { metrics+: { image+: { pullSecrets+: if std.isArray(v=pullSecrets) then pullSecrets else [pullSecrets] } } },
      // [default: REGISTRY_NAME] Exporter image registry
      //
      // Default: `"registry-1.docker.io"`
      withRegistry(registry): { metrics+: { image+: { registry: registry } } },
      // [default: REPOSITORY_NAME/mysqld-exporter] Exporter image repository
      //
      // Default: `"bitnami/mysqld-exporter"`
      withRepository(repository): { metrics+: { image+: { repository: repository } } },
      // Default: `"latest"`
      withTag(tag): { metrics+: { image+: { tag: tag } } },
    },
    livenessProbe: {
      // Enable livenessProbe
      //
      // Default: `true`
      withEnabled(enabled): { metrics+: { livenessProbe+: { enabled: enabled } } },
      // Failure threshold for livenessProbe
      //
      // Default: `3`
      withFailureThreshold(failureThreshold): { metrics+: { livenessProbe+: { failureThreshold: failureThreshold } } },
      // Initial delay seconds for livenessProbe
      //
      // Default: `120`
      withInitialDelaySeconds(initialDelaySeconds): { metrics+: { livenessProbe+: { initialDelaySeconds: initialDelaySeconds } } },
      // Period seconds for livenessProbe
      //
      // Default: `10`
      withPeriodSeconds(periodSeconds): { metrics+: { livenessProbe+: { periodSeconds: periodSeconds } } },
      // Success threshold for livenessProbe
      //
      // Default: `1`
      withSuccessThreshold(successThreshold): { metrics+: { livenessProbe+: { successThreshold: successThreshold } } },
      // Timeout seconds for livenessProbe
      //
      // Default: `1`
      withTimeoutSeconds(timeoutSeconds): { metrics+: { livenessProbe+: { timeoutSeconds: timeoutSeconds } } },
    },
    prometheusRule: {
      // Transforms each element using the function f.
      mapRules(f): { metrics+: { prometheusRule+: { rules: std.map(f, super.rules) } } },
      // Additional labels that can be used so PrometheusRule will be discovered by Prometheus
      withAdditionalLabels(additionalLabels): { metrics+: { prometheusRule+: { additionalLabels: additionalLabels } } },
      // Additional labels that can be used so PrometheusRule will be discovered by Prometheus
      //
      // **Note:** This function merges passed data with existing values
      withAdditionalLabelsMixin(additionalLabels): { metrics+: { prometheusRule+: { additionalLabels+: additionalLabels } } },
      // if `true`, creates a Prometheus Operator PrometheusRule (also requires `metrics.enabled` to be `true` and `metrics.prometheusRule.rules`)
      //
      // Default: `false`
      withEnabled(enabled): { metrics+: { prometheusRule+: { enabled: enabled } } },
      // Namespace for the PrometheusRule Resource (defaults to the Release Namespace)
      //
      // Default: `""`
      withNamespace(namespace): { metrics+: { prometheusRule+: { namespace: namespace } } },
      // Prometheus Rule definitions
      withRules(rules): { metrics+: { prometheusRule+: { rules: if std.isArray(v=rules) then rules else [rules] } } },
      // Prometheus Rule definitions
      //
      // **Note:** This function appends passed data to existing values
      withRulesMixin(rules): { metrics+: { prometheusRule+: { rules+: if std.isArray(v=rules) then rules else [rules] } } },
    },
    readinessProbe: {
      // Enable readinessProbe
      //
      // Default: `true`
      withEnabled(enabled): { metrics+: { readinessProbe+: { enabled: enabled } } },
      // Failure threshold for readinessProbe
      //
      // Default: `3`
      withFailureThreshold(failureThreshold): { metrics+: { readinessProbe+: { failureThreshold: failureThreshold } } },
      // Initial delay seconds for readinessProbe
      //
      // Default: `30`
      withInitialDelaySeconds(initialDelaySeconds): { metrics+: { readinessProbe+: { initialDelaySeconds: initialDelaySeconds } } },
      // Period seconds for readinessProbe
      //
      // Default: `10`
      withPeriodSeconds(periodSeconds): { metrics+: { readinessProbe+: { periodSeconds: periodSeconds } } },
      // Success threshold for readinessProbe
      //
      // Default: `1`
      withSuccessThreshold(successThreshold): { metrics+: { readinessProbe+: { successThreshold: successThreshold } } },
      // Timeout seconds for readinessProbe
      //
      // Default: `1`
      withTimeoutSeconds(timeoutSeconds): { metrics+: { readinessProbe+: { timeoutSeconds: timeoutSeconds } } },
    },
    serviceMonitor: {
      // Transforms each element using the function f.
      mapMetricRelabelings(f): { metrics+: { serviceMonitor+: { metricRelabelings: std.map(f, super.metricRelabelings) } } },
      // Transforms each element using the function f.
      mapRelabelings(f): { metrics+: { serviceMonitor+: { relabelings: std.map(f, super.relabelings) } } },
      // Create ServiceMonitor Resource for scraping metrics using PrometheusOperator
      //
      // Default: `false`
      withEnabled(enabled): { metrics+: { serviceMonitor+: { enabled: enabled } } },
      // honorLabels chooses the metric's labels on collisions with target labels
      //
      // Default: `false`
      withHonorLabels(honorLabels): { metrics+: { serviceMonitor+: { honorLabels: honorLabels } } },
      // Interval at which metrics should be scraped
      //
      // Default: `"30s"`
      withInterval(interval): { metrics+: { serviceMonitor+: { interval: interval } } },
      // The name of the label on the target service to use as the job name in prometheus.
      //
      // Default: `""`
      withJobLabel(jobLabel): { metrics+: { serviceMonitor+: { jobLabel: jobLabel } } },
      // Extra labels for the ServiceMonitor
      withLabels(labels): { metrics+: { serviceMonitor+: { labels: labels } } },
      // Extra labels for the ServiceMonitor
      //
      // **Note:** This function merges passed data with existing values
      withLabelsMixin(labels): { metrics+: { serviceMonitor+: { labels+: labels } } },
      // MetricRelabelConfigs to apply to samples before ingestion
      withMetricRelabelings(metricRelabelings): { metrics+: { serviceMonitor+: { metricRelabelings: if std.isArray(v=metricRelabelings) then metricRelabelings else [metricRelabelings] } } },
      // MetricRelabelConfigs to apply to samples before ingestion
      //
      // **Note:** This function appends passed data to existing values
      withMetricRelabelingsMixin(metricRelabelings): { metrics+: { serviceMonitor+: { metricRelabelings+: if std.isArray(v=metricRelabelings) then metricRelabelings else [metricRelabelings] } } },
      // Namespace which Prometheus is running in
      //
      // Default: `""`
      withNamespace(namespace): { metrics+: { serviceMonitor+: { namespace: namespace } } },
      // RelabelConfigs to apply to samples before scraping
      withRelabelings(relabelings): { metrics+: { serviceMonitor+: { relabelings: if std.isArray(v=relabelings) then relabelings else [relabelings] } } },
      // RelabelConfigs to apply to samples before scraping
      //
      // **Note:** This function appends passed data to existing values
      withRelabelingsMixin(relabelings): { metrics+: { serviceMonitor+: { relabelings+: if std.isArray(v=relabelings) then relabelings else [relabelings] } } },
      // Specify the timeout after which the scrape is ended
      //
      // Default: `""`
      withScrapeTimeout(scrapeTimeout): { metrics+: { serviceMonitor+: { scrapeTimeout: scrapeTimeout } } },
      // ServiceMonitor selector labels
      withSelector(selector): { metrics+: { serviceMonitor+: { selector: selector } } },
      // ServiceMonitor selector labels
      //
      // **Note:** This function merges passed data with existing values
      withSelectorMixin(selector): { metrics+: { serviceMonitor+: { selector+: selector } } },
    },
    // [object] Annotations for the Exporter pod
    withAnnotations(annotations): { metrics+: { annotations: annotations } },
    // [object] Annotations for the Exporter pod
    //
    // **Note:** This function merges passed data with existing values
    withAnnotationsMixin(annotations): { metrics+: { annotations+: annotations } },
    withAuth(auth): { metrics+: { auth: auth } },
    // **Note:** This function merges passed data with existing values
    withAuthMixin(auth): { metrics+: { auth+: auth } },
    withContainerPorts(containerPorts): { metrics+: { containerPorts: containerPorts } },
    // **Note:** This function merges passed data with existing values
    withContainerPortsMixin(containerPorts): { metrics+: { containerPorts+: containerPorts } },
    withContainerSecurityContext(containerSecurityContext): { metrics+: { containerSecurityContext: containerSecurityContext } },
    // **Note:** This function merges passed data with existing values
    withContainerSecurityContextMixin(containerSecurityContext): { metrics+: { containerSecurityContext+: containerSecurityContext } },
    // Start a side-car prometheus exporter
    //
    // Default: `false`
    withEnabled(enabled): { metrics+: { enabled: enabled } },
    // [object] Extra args to be passed to mysqld_exporter
    withExtraArgs(extraArgs): { metrics+: { extraArgs: extraArgs } },
    // [object] Extra args to be passed to mysqld_exporter
    //
    // **Note:** This function merges passed data with existing values
    withExtraArgsMixin(extraArgs): { metrics+: { extraArgs+: extraArgs } },
    // [object] Optionally specify extra list of additional volumeMounts for the MariaDB metrics container(s)
    withExtraVolumeMounts(extraVolumeMounts): { metrics+: { extraVolumeMounts: extraVolumeMounts } },
    // [object] Optionally specify extra list of additional volumeMounts for the MariaDB metrics container(s)
    //
    // **Note:** This function merges passed data with existing values
    withExtraVolumeMountsMixin(extraVolumeMounts): { metrics+: { extraVolumeMounts+: extraVolumeMounts } },
    withFips(fips): { metrics+: { fips: fips } },
    // **Note:** This function merges passed data with existing values
    withFipsMixin(fips): { metrics+: { fips+: fips } },
    withImage(image): { metrics+: { image: image } },
    // **Note:** This function merges passed data with existing values
    withImageMixin(image): { metrics+: { image+: image } },
    withLivenessProbe(livenessProbe): { metrics+: { livenessProbe: livenessProbe } },
    // **Note:** This function merges passed data with existing values
    withLivenessProbeMixin(livenessProbe): { metrics+: { livenessProbe+: livenessProbe } },
    withPrometheusRule(prometheusRule): { metrics+: { prometheusRule: prometheusRule } },
    // **Note:** This function merges passed data with existing values
    withPrometheusRuleMixin(prometheusRule): { metrics+: { prometheusRule+: prometheusRule } },
    withReadinessProbe(readinessProbe): { metrics+: { readinessProbe: readinessProbe } },
    // **Note:** This function merges passed data with existing values
    withReadinessProbeMixin(readinessProbe): { metrics+: { readinessProbe+: readinessProbe } },
    // Set container requests and limits for different resources like CPU or memory (essential for production workloads)
    withResources(resources): { metrics+: { resources: resources } },
    // Set container requests and limits for different resources like CPU or memory (essential for production workloads)
    //
    // **Note:** This function merges passed data with existing values
    withResourcesMixin(resources): { metrics+: { resources+: resources } },
    // Set container resources according to one common preset (allowed values: none, nano, micro, small, medium, large, xlarge, 2xlarge). This is ignored if metrics.resources is set (metrics.resources is recommended for production).
    //
    // Default: `"nano"`
    withResourcesPreset(resourcesPreset): { metrics+: { resourcesPreset: resourcesPreset } },
    withServiceMonitor(serviceMonitor): { metrics+: { serviceMonitor: serviceMonitor } },
    // **Note:** This function merges passed data with existing values
    withServiceMonitorMixin(serviceMonitor): { metrics+: { serviceMonitor+: serviceMonitor } },
  },
  networkPolicy: {
    // Transforms each element using the function f.
    mapExtraEgress(f): { networkPolicy+: { extraEgress: std.map(f, super.extraEgress) } },
    // Transforms each element using the function f.
    mapExtraIngress(f): { networkPolicy+: { extraIngress: std.map(f, super.extraIngress) } },
    // Allow access from pods with client label set to "true". Ignored if `networkPolicy.allowExternal` is true.
    //
    // Default: `true`
    withAddExternalClientAccess(addExternalClientAccess): { networkPolicy+: { addExternalClientAccess: addExternalClientAccess } },
    // The Policy model to apply
    //
    // Default: `true`
    withAllowExternal(allowExternal): { networkPolicy+: { allowExternal: allowExternal } },
    // Allow the pod to access any range of port and all destinations.
    //
    // Default: `true`
    withAllowExternalEgress(allowExternalEgress): { networkPolicy+: { allowExternalEgress: allowExternalEgress } },
    // Enable creation of NetworkPolicy resources
    //
    // Default: `true`
    withEnabled(enabled): { networkPolicy+: { enabled: enabled } },
    // [array] Add extra egress rules to the NetworkPolicy
    withExtraEgress(extraEgress): { networkPolicy+: { extraEgress: if std.isArray(v=extraEgress) then extraEgress else [extraEgress] } },
    // [array] Add extra egress rules to the NetworkPolicy
    //
    // **Note:** This function appends passed data to existing values
    withExtraEgressMixin(extraEgress): { networkPolicy+: { extraEgress+: if std.isArray(v=extraEgress) then extraEgress else [extraEgress] } },
    // [array] Add extra ingress rules to the NetworkPolicy
    withExtraIngress(extraIngress): { networkPolicy+: { extraIngress: if std.isArray(v=extraIngress) then extraIngress else [extraIngress] } },
    // [array] Add extra ingress rules to the NetworkPolicy
    //
    // **Note:** This function appends passed data to existing values
    withExtraIngressMixin(extraIngress): { networkPolicy+: { extraIngress+: if std.isArray(v=extraIngress) then extraIngress else [extraIngress] } },
    // [object] Labels to match to allow traffic from other namespaces
    withIngressNSMatchLabels(ingressNSMatchLabels): { networkPolicy+: { ingressNSMatchLabels: ingressNSMatchLabels } },
    // [object] Labels to match to allow traffic from other namespaces
    //
    // **Note:** This function merges passed data with existing values
    withIngressNSMatchLabelsMixin(ingressNSMatchLabels): { networkPolicy+: { ingressNSMatchLabels+: ingressNSMatchLabels } },
    // [object] Pod labels to match to allow traffic from other namespaces
    withIngressNSPodMatchLabels(ingressNSPodMatchLabels): { networkPolicy+: { ingressNSPodMatchLabels: ingressNSPodMatchLabels } },
    // [object] Pod labels to match to allow traffic from other namespaces
    //
    // **Note:** This function merges passed data with existing values
    withIngressNSPodMatchLabelsMixin(ingressNSPodMatchLabels): { networkPolicy+: { ingressNSPodMatchLabels+: ingressNSPodMatchLabels } },
    // [object] Labels to match pods in the same release to allow traffic from. Ignored if `networkPolicy.allowExternal` is true.
    withIngressReleaseMatchLabels(ingressReleaseMatchLabels): { networkPolicy+: { ingressReleaseMatchLabels: ingressReleaseMatchLabels } },
    // [object] Labels to match pods in the same release to allow traffic from. Ignored if `networkPolicy.allowExternal` is true.
    //
    // **Note:** This function merges passed data with existing values
    withIngressReleaseMatchLabelsMixin(ingressReleaseMatchLabels): { networkPolicy+: { ingressReleaseMatchLabels+: ingressReleaseMatchLabels } },
  },
  passwordUpdateJob: {
    containerSecurityContext: {
      capabilities: {
        // Transforms each element using the function f.
        mapDrop(f): { passwordUpdateJob+: { containerSecurityContext+: { capabilities+: { drop: std.map(f, super.drop) } } } },
        // List of capabilities to be dropped
        withDrop(drop): { passwordUpdateJob+: { containerSecurityContext+: { capabilities+: { drop: if std.isArray(v=drop) then drop else [drop] } } } },
        // List of capabilities to be dropped
        //
        // **Note:** This function appends passed data to existing values
        withDropMixin(drop): { passwordUpdateJob+: { containerSecurityContext+: { capabilities+: { drop+: if std.isArray(v=drop) then drop else [drop] } } } },
      },
      seccompProfile: {
        // Set container's Security Context seccomp profile
        //
        // Default: `"RuntimeDefault"`
        withType(type): { passwordUpdateJob+: { containerSecurityContext+: { seccompProfile+: { type: type } } } },
      },
      // Set container's Security Context allowPrivilegeEscalation
      //
      // Default: `false`
      withAllowPrivilegeEscalation(allowPrivilegeEscalation): { passwordUpdateJob+: { containerSecurityContext+: { allowPrivilegeEscalation: allowPrivilegeEscalation } } },
      withCapabilities(capabilities): { passwordUpdateJob+: { containerSecurityContext+: { capabilities: capabilities } } },
      // **Note:** This function merges passed data with existing values
      withCapabilitiesMixin(capabilities): { passwordUpdateJob+: { containerSecurityContext+: { capabilities+: capabilities } } },
      // Enabled containers' Security Context
      //
      // Default: `true`
      withEnabled(enabled): { passwordUpdateJob+: { containerSecurityContext+: { enabled: enabled } } },
      // Set container's Security Context privileged
      //
      // Default: `false`
      withPrivileged(privileged): { passwordUpdateJob+: { containerSecurityContext+: { privileged: privileged } } },
      // Set container's Security Context readOnlyRootFilesystem
      //
      // Default: `true`
      withReadOnlyRootFilesystem(readOnlyRootFilesystem): { passwordUpdateJob+: { containerSecurityContext+: { readOnlyRootFilesystem: readOnlyRootFilesystem } } },
      // Set containers' Security Context runAsGroup
      //
      // Default: `1001`
      withRunAsGroup(runAsGroup): { passwordUpdateJob+: { containerSecurityContext+: { runAsGroup: runAsGroup } } },
      // Set container's Security Context runAsNonRoot
      //
      // Default: `true`
      withRunAsNonRoot(runAsNonRoot): { passwordUpdateJob+: { containerSecurityContext+: { runAsNonRoot: runAsNonRoot } } },
      // Set containers' Security Context runAsUser
      //
      // Default: `1001`
      withRunAsUser(runAsUser): { passwordUpdateJob+: { containerSecurityContext+: { runAsUser: runAsUser } } },
      // [object,nullable] Set SELinux options in container
      withSeLinuxOptions(seLinuxOptions): { passwordUpdateJob+: { containerSecurityContext+: { seLinuxOptions: seLinuxOptions } } },
      // [object,nullable] Set SELinux options in container
      //
      // **Note:** This function merges passed data with existing values
      withSeLinuxOptionsMixin(seLinuxOptions): { passwordUpdateJob+: { containerSecurityContext+: { seLinuxOptions+: seLinuxOptions } } },
      withSeccompProfile(seccompProfile): { passwordUpdateJob+: { containerSecurityContext+: { seccompProfile: seccompProfile } } },
      // **Note:** This function merges passed data with existing values
      withSeccompProfileMixin(seccompProfile): { passwordUpdateJob+: { containerSecurityContext+: { seccompProfile+: seccompProfile } } },
    },
    fips: {
      // Configure OpenSSL FIPS mode: '', 'restricted', 'relaxed', 'off'. If empty (""), 'global.defaultFips' would be used
      //
      // Default: `""`
      withOpenssl(openssl): { passwordUpdateJob+: { fips+: { openssl: openssl } } },
    },
    // Transforms each element using the function f.
    mapArgs(f): { passwordUpdateJob+: { args: std.map(f, super.args) } },
    // Transforms each element using the function f.
    mapCommand(f): { passwordUpdateJob+: { command: std.map(f, super.command) } },
    // Transforms each element using the function f.
    mapExtraEnvVars(f): { passwordUpdateJob+: { extraEnvVars: std.map(f, super.extraEnvVars) } },
    // Transforms each element using the function f.
    mapExtraVolumeMounts(f): { passwordUpdateJob+: { extraVolumeMounts: std.map(f, super.extraVolumeMounts) } },
    // Transforms each element using the function f.
    mapExtraVolumes(f): { passwordUpdateJob+: { extraVolumes: std.map(f, super.extraVolumes) } },
    // Transforms each element using the function f.
    mapHostAliases(f): { passwordUpdateJob+: { hostAliases: std.map(f, super.hostAliases) } },
    // Transforms each element using the function f.
    mapInitContainers(f): { passwordUpdateJob+: { initContainers: std.map(f, super.initContainers) } },
    podSecurityContext: {
      // Transforms each element using the function f.
      mapSupplementalGroups(f): { passwordUpdateJob+: { podSecurityContext+: { supplementalGroups: std.map(f, super.supplementalGroups) } } },
      // Transforms each element using the function f.
      mapSysctls(f): { passwordUpdateJob+: { podSecurityContext+: { sysctls: std.map(f, super.sysctls) } } },
      // Enabled credential init job pods' Security Context
      //
      // Default: `true`
      withEnabled(enabled): { passwordUpdateJob+: { podSecurityContext+: { enabled: enabled } } },
      // Set credential init job pod's Security Context fsGroup
      //
      // Default: `1001`
      withFsGroup(fsGroup): { passwordUpdateJob+: { podSecurityContext+: { fsGroup: fsGroup } } },
      // Set filesystem group change policy
      //
      // Default: `"Always"`
      withFsGroupChangePolicy(fsGroupChangePolicy): { passwordUpdateJob+: { podSecurityContext+: { fsGroupChangePolicy: fsGroupChangePolicy } } },
      // Set filesystem extra groups
      withSupplementalGroups(supplementalGroups): { passwordUpdateJob+: { podSecurityContext+: { supplementalGroups: if std.isArray(v=supplementalGroups) then supplementalGroups else [supplementalGroups] } } },
      // Set filesystem extra groups
      //
      // **Note:** This function appends passed data to existing values
      withSupplementalGroupsMixin(supplementalGroups): { passwordUpdateJob+: { podSecurityContext+: { supplementalGroups+: if std.isArray(v=supplementalGroups) then supplementalGroups else [supplementalGroups] } } },
      // Set kernel settings using the sysctl interface
      withSysctls(sysctls): { passwordUpdateJob+: { podSecurityContext+: { sysctls: if std.isArray(v=sysctls) then sysctls else [sysctls] } } },
      // Set kernel settings using the sysctl interface
      //
      // **Note:** This function appends passed data to existing values
      withSysctlsMixin(sysctls): { passwordUpdateJob+: { podSecurityContext+: { sysctls+: if std.isArray(v=sysctls) then sysctls else [sysctls] } } },
    },
    previousPasswords: {
      // Name of a secret containing the previous passwords (set if the password secret was already changed)
      //
      // Default: `""`
      withExistingSecret(existingSecret): { passwordUpdateJob+: { previousPasswords+: { existingSecret: existingSecret } } },
      // Previous password (set if the password secret was already changed)
      //
      // Default: `""`
      withPassword(password): { passwordUpdateJob+: { previousPasswords+: { password: password } } },
      // Previous replication password (set if the password secret was already changed)
      //
      // Default: `""`
      withReplicationPassword(replicationPassword): { passwordUpdateJob+: { previousPasswords+: { replicationPassword: replicationPassword } } },
      // Previous root password (set if the password secret was already changed)
      //
      // Default: `""`
      withRootPassword(rootPassword): { passwordUpdateJob+: { previousPasswords+: { rootPassword: rootPassword } } },
    },
    // [object] Add annotations to the job
    withAnnotations(annotations): { passwordUpdateJob+: { annotations: annotations } },
    // [object] Add annotations to the job
    //
    // **Note:** This function merges passed data with existing values
    withAnnotationsMixin(annotations): { passwordUpdateJob+: { annotations+: annotations } },
    // Override default container args on MariaDB Primary container(s) (useful when using custom images)
    withArgs(args): { passwordUpdateJob+: { args: if std.isArray(v=args) then args else [args] } },
    // Override default container args on MariaDB Primary container(s) (useful when using custom images)
    //
    // **Note:** This function appends passed data to existing values
    withArgsMixin(args): { passwordUpdateJob+: { args+: if std.isArray(v=args) then args else [args] } },
    // Mount Service Account token in pod
    //
    // Default: `false`
    withAutomountServiceAccountToken(automountServiceAccountToken): { passwordUpdateJob+: { automountServiceAccountToken: automountServiceAccountToken } },
    // set backoff limit of the job
    //
    // Default: `10`
    withBackoffLimit(backoffLimit): { passwordUpdateJob+: { backoffLimit: backoffLimit } },
    // Override default container command on MariaDB Primary container(s) (useful when using custom images)
    withCommand(command): { passwordUpdateJob+: { command: if std.isArray(v=command) then command else [command] } },
    // Override default container command on MariaDB Primary container(s) (useful when using custom images)
    //
    // **Note:** This function appends passed data to existing values
    withCommandMixin(command): { passwordUpdateJob+: { command+: if std.isArray(v=command) then command else [command] } },
    withContainerSecurityContext(containerSecurityContext): { passwordUpdateJob+: { containerSecurityContext: containerSecurityContext } },
    // **Note:** This function merges passed data with existing values
    withContainerSecurityContextMixin(containerSecurityContext): { passwordUpdateJob+: { containerSecurityContext+: containerSecurityContext } },
    // Custom livenessProbe that overrides the default one
    withCustomLivenessProbe(customLivenessProbe): { passwordUpdateJob+: { customLivenessProbe: customLivenessProbe } },
    // Custom livenessProbe that overrides the default one
    //
    // **Note:** This function merges passed data with existing values
    withCustomLivenessProbeMixin(customLivenessProbe): { passwordUpdateJob+: { customLivenessProbe+: customLivenessProbe } },
    // Custom readinessProbe that overrides the default one
    withCustomReadinessProbe(customReadinessProbe): { passwordUpdateJob+: { customReadinessProbe: customReadinessProbe } },
    // Custom readinessProbe that overrides the default one
    //
    // **Note:** This function merges passed data with existing values
    withCustomReadinessProbeMixin(customReadinessProbe): { passwordUpdateJob+: { customReadinessProbe+: customReadinessProbe } },
    // Custom startupProbe that overrides the default one
    withCustomStartupProbe(customStartupProbe): { passwordUpdateJob+: { customStartupProbe: customStartupProbe } },
    // Custom startupProbe that overrides the default one
    //
    // **Note:** This function merges passed data with existing values
    withCustomStartupProbeMixin(customStartupProbe): { passwordUpdateJob+: { customStartupProbe+: customStartupProbe } },
    // Enable password update job
    //
    // Default: `false`
    withEnabled(enabled): { passwordUpdateJob+: { enabled: enabled } },
    // Extra commands to pass to the generation job
    //
    // Default: `""`
    withExtraCommands(extraCommands): { passwordUpdateJob+: { extraCommands: extraCommands } },
    // Array containing extra env vars to configure the credential init job
    withExtraEnvVars(extraEnvVars): { passwordUpdateJob+: { extraEnvVars: if std.isArray(v=extraEnvVars) then extraEnvVars else [extraEnvVars] } },
    // ConfigMap containing extra env vars to configure the credential init job
    //
    // Default: `""`
    withExtraEnvVarsCM(extraEnvVarsCM): { passwordUpdateJob+: { extraEnvVarsCM: extraEnvVarsCM } },
    // Array containing extra env vars to configure the credential init job
    //
    // **Note:** This function appends passed data to existing values
    withExtraEnvVarsMixin(extraEnvVars): { passwordUpdateJob+: { extraEnvVars+: if std.isArray(v=extraEnvVars) then extraEnvVars else [extraEnvVars] } },
    // Secret containing extra env vars to configure the credential init job (in case of sensitive data)
    //
    // Default: `""`
    withExtraEnvVarsSecret(extraEnvVarsSecret): { passwordUpdateJob+: { extraEnvVarsSecret: extraEnvVarsSecret } },
    // Array of extra volume mounts to be added to the jwt Container (evaluated as template). Normally used with `extraVolumes`.
    withExtraVolumeMounts(extraVolumeMounts): { passwordUpdateJob+: { extraVolumeMounts: if std.isArray(v=extraVolumeMounts) then extraVolumeMounts else [extraVolumeMounts] } },
    // Array of extra volume mounts to be added to the jwt Container (evaluated as template). Normally used with `extraVolumes`.
    //
    // **Note:** This function appends passed data to existing values
    withExtraVolumeMountsMixin(extraVolumeMounts): { passwordUpdateJob+: { extraVolumeMounts+: if std.isArray(v=extraVolumeMounts) then extraVolumeMounts else [extraVolumeMounts] } },
    // Optionally specify extra list of additional volumes for the credential init job
    withExtraVolumes(extraVolumes): { passwordUpdateJob+: { extraVolumes: if std.isArray(v=extraVolumes) then extraVolumes else [extraVolumes] } },
    // Optionally specify extra list of additional volumes for the credential init job
    //
    // **Note:** This function appends passed data to existing values
    withExtraVolumesMixin(extraVolumes): { passwordUpdateJob+: { extraVolumes+: if std.isArray(v=extraVolumes) then extraVolumes else [extraVolumes] } },
    withFips(fips): { passwordUpdateJob+: { fips: fips } },
    // **Note:** This function merges passed data with existing values
    withFipsMixin(fips): { passwordUpdateJob+: { fips+: fips } },
    // Add deployment host aliases
    withHostAliases(hostAliases): { passwordUpdateJob+: { hostAliases: if std.isArray(v=hostAliases) then hostAliases else [hostAliases] } },
    // Add deployment host aliases
    //
    // **Note:** This function appends passed data to existing values
    withHostAliasesMixin(hostAliases): { passwordUpdateJob+: { hostAliases+: if std.isArray(v=hostAliases) then hostAliases else [hostAliases] } },
    // Add additional init containers for the MariaDB Primary pod(s)
    withInitContainers(initContainers): { passwordUpdateJob+: { initContainers: if std.isArray(v=initContainers) then initContainers else [initContainers] } },
    // Add additional init containers for the MariaDB Primary pod(s)
    //
    // **Note:** This function appends passed data to existing values
    withInitContainersMixin(initContainers): { passwordUpdateJob+: { initContainers+: if std.isArray(v=initContainers) then initContainers else [initContainers] } },
    // Additional pod annotations
    withPodAnnotations(podAnnotations): { passwordUpdateJob+: { podAnnotations: podAnnotations } },
    // Additional pod annotations
    //
    // **Note:** This function merges passed data with existing values
    withPodAnnotationsMixin(podAnnotations): { passwordUpdateJob+: { podAnnotations+: podAnnotations } },
    // Additional pod labels
    withPodLabels(podLabels): { passwordUpdateJob+: { podLabels: podLabels } },
    // Additional pod labels
    //
    // **Note:** This function merges passed data with existing values
    withPodLabelsMixin(podLabels): { passwordUpdateJob+: { podLabels+: podLabels } },
    withPodSecurityContext(podSecurityContext): { passwordUpdateJob+: { podSecurityContext: podSecurityContext } },
    // **Note:** This function merges passed data with existing values
    withPodSecurityContextMixin(podSecurityContext): { passwordUpdateJob+: { podSecurityContext+: podSecurityContext } },
    withPreviousPasswords(previousPasswords): { passwordUpdateJob+: { previousPasswords: previousPasswords } },
    // **Note:** This function merges passed data with existing values
    withPreviousPasswordsMixin(previousPasswords): { passwordUpdateJob+: { previousPasswords+: previousPasswords } },
    // Set container requests and limits for different resources like CPU or memory (essential for production workloads)
    withResources(resources): { passwordUpdateJob+: { resources: resources } },
    // Set container requests and limits for different resources like CPU or memory (essential for production workloads)
    //
    // **Note:** This function merges passed data with existing values
    withResourcesMixin(resources): { passwordUpdateJob+: { resources+: resources } },
    // Set container resources according to one common preset (allowed values: none, nano, micro, small, medium, large, xlarge, 2xlarge). This is ignored if passwordUpdateJob.resources is set (passwordUpdateJob.resources is recommended for production).
    //
    // Default: `"micro"`
    withResourcesPreset(resourcesPreset): { passwordUpdateJob+: { resourcesPreset: resourcesPreset } },
  },
  primary: {
    containerPorts: {
      // Container port for mysql
      //
      // Default: `3306`
      withMysql(mysql): { primary+: { containerPorts+: { mysql: mysql } } },
    },
    containerSecurityContext: {
      capabilities: {
        // Transforms each element using the function f.
        mapDrop(f): { primary+: { containerSecurityContext+: { capabilities+: { drop: std.map(f, super.drop) } } } },
        // List of capabilities to be dropped
        withDrop(drop): { primary+: { containerSecurityContext+: { capabilities+: { drop: if std.isArray(v=drop) then drop else [drop] } } } },
        // List of capabilities to be dropped
        //
        // **Note:** This function appends passed data to existing values
        withDropMixin(drop): { primary+: { containerSecurityContext+: { capabilities+: { drop+: if std.isArray(v=drop) then drop else [drop] } } } },
      },
      seccompProfile: {
        // Set container's Security Context seccomp profile
        //
        // Default: `"RuntimeDefault"`
        withType(type): { primary+: { containerSecurityContext+: { seccompProfile+: { type: type } } } },
      },
      // Set primary container's Security Context allowPrivilegeEscalation
      //
      // Default: `false`
      withAllowPrivilegeEscalation(allowPrivilegeEscalation): { primary+: { containerSecurityContext+: { allowPrivilegeEscalation: allowPrivilegeEscalation } } },
      withCapabilities(capabilities): { primary+: { containerSecurityContext+: { capabilities: capabilities } } },
      // **Note:** This function merges passed data with existing values
      withCapabilitiesMixin(capabilities): { primary+: { containerSecurityContext+: { capabilities+: capabilities } } },
      // MariaDB primary container securityContext
      //
      // Default: `true`
      withEnabled(enabled): { primary+: { containerSecurityContext+: { enabled: enabled } } },
      // Set primary container's Security Context privileged
      //
      // Default: `false`
      withPrivileged(privileged): { primary+: { containerSecurityContext+: { privileged: privileged } } },
      // Set container's Security Context readOnlyRootFilesystem
      //
      // Default: `true`
      withReadOnlyRootFilesystem(readOnlyRootFilesystem): { primary+: { containerSecurityContext+: { readOnlyRootFilesystem: readOnlyRootFilesystem } } },
      // Group ID for the MariaDB primary container
      //
      // Default: `1001`
      withRunAsGroup(runAsGroup): { primary+: { containerSecurityContext+: { runAsGroup: runAsGroup } } },
      // Set primary container's Security Context runAsNonRoot
      //
      // Default: `true`
      withRunAsNonRoot(runAsNonRoot): { primary+: { containerSecurityContext+: { runAsNonRoot: runAsNonRoot } } },
      // User ID for the MariaDB primary container
      //
      // Default: `1001`
      withRunAsUser(runAsUser): { primary+: { containerSecurityContext+: { runAsUser: runAsUser } } },
      // [object,nullable] Set SELinux options in container
      withSeLinuxOptions(seLinuxOptions): { primary+: { containerSecurityContext+: { seLinuxOptions: seLinuxOptions } } },
      // [object,nullable] Set SELinux options in container
      //
      // **Note:** This function merges passed data with existing values
      withSeLinuxOptionsMixin(seLinuxOptions): { primary+: { containerSecurityContext+: { seLinuxOptions+: seLinuxOptions } } },
      withSeccompProfile(seccompProfile): { primary+: { containerSecurityContext+: { seccompProfile: seccompProfile } } },
      // **Note:** This function merges passed data with existing values
      withSeccompProfileMixin(seccompProfile): { primary+: { containerSecurityContext+: { seccompProfile+: seccompProfile } } },
    },
    fips: {
      // Configure OpenSSL FIPS mode: '', 'restricted', 'relaxed', 'off'. If empty (""), 'global.defaultFips' would be used
      //
      // Default: `""`
      withOpenssl(openssl): { primary+: { fips+: { openssl: openssl } } },
    },
    livenessProbe: {
      // Enable livenessProbe
      //
      // Default: `true`
      withEnabled(enabled): { primary+: { livenessProbe+: { enabled: enabled } } },
      // Failure threshold for livenessProbe
      //
      // Default: `3`
      withFailureThreshold(failureThreshold): { primary+: { livenessProbe+: { failureThreshold: failureThreshold } } },
      // Initial delay seconds for livenessProbe
      //
      // Default: `120`
      withInitialDelaySeconds(initialDelaySeconds): { primary+: { livenessProbe+: { initialDelaySeconds: initialDelaySeconds } } },
      // Period seconds for livenessProbe
      //
      // Default: `10`
      withPeriodSeconds(periodSeconds): { primary+: { livenessProbe+: { periodSeconds: periodSeconds } } },
      // Success threshold for livenessProbe
      //
      // Default: `1`
      withSuccessThreshold(successThreshold): { primary+: { livenessProbe+: { successThreshold: successThreshold } } },
      // Timeout seconds for livenessProbe
      //
      // Default: `1`
      withTimeoutSeconds(timeoutSeconds): { primary+: { livenessProbe+: { timeoutSeconds: timeoutSeconds } } },
    },
    // Transforms each element using the function f.
    mapArgs(f): { primary+: { args: std.map(f, super.args) } },
    // Transforms each element using the function f.
    mapCommand(f): { primary+: { command: std.map(f, super.command) } },
    // Transforms each element using the function f.
    mapExtraEnvVars(f): { primary+: { extraEnvVars: std.map(f, super.extraEnvVars) } },
    // Transforms each element using the function f.
    mapExtraVolumeMounts(f): { primary+: { extraVolumeMounts: std.map(f, super.extraVolumeMounts) } },
    // Transforms each element using the function f.
    mapExtraVolumes(f): { primary+: { extraVolumes: std.map(f, super.extraVolumes) } },
    // Transforms each element using the function f.
    mapHostAliases(f): { primary+: { hostAliases: std.map(f, super.hostAliases) } },
    // Transforms each element using the function f.
    mapInitContainers(f): { primary+: { initContainers: std.map(f, super.initContainers) } },
    // Transforms each element using the function f.
    mapSidecars(f): { primary+: { sidecars: std.map(f, super.sidecars) } },
    // Transforms each element using the function f.
    mapTolerations(f): { primary+: { tolerations: std.map(f, super.tolerations) } },
    // Transforms each element using the function f.
    mapTopologySpreadConstraints(f): { primary+: { topologySpreadConstraints: std.map(f, super.topologySpreadConstraints) } },
    nodeAffinityPreset: {
      // Transforms each element using the function f.
      mapValues(f): { primary+: { nodeAffinityPreset+: { values: std.map(f, super.values) } } },
      // MariaDB primary node label key to match Ignored if `primary.affinity` is set.
      //
      // Default: `""`
      withKey(key): { primary+: { nodeAffinityPreset+: { key: key } } },
      // MariaDB primary node affinity preset type. Ignored if `primary.affinity` is set. Allowed values: `soft` or `hard`
      //
      // Default: `""`
      withType(type): { primary+: { nodeAffinityPreset+: { type: type } } },
      // MariaDB primary node label values to match. Ignored if `primary.affinity` is set.
      withValues(values): { primary+: { nodeAffinityPreset+: { values: if std.isArray(v=values) then values else [values] } } },
      // MariaDB primary node label values to match. Ignored if `primary.affinity` is set.
      //
      // **Note:** This function appends passed data to existing values
      withValuesMixin(values): { primary+: { nodeAffinityPreset+: { values+: if std.isArray(v=values) then values else [values] } } },
    },
    pdb: {
      // Enable/disable a Pod Disruption Budget creation for MariaDB primary pods
      //
      // Default: `true`
      withCreate(create): { primary+: { pdb+: { create: create } } },
      // Maximum number/percentage of MariaDB primary pods that can be unavailable after the eviction. Defaults to `1` if both `primary.pdb.minAvailable` and `primary.pdb.maxUnavailable` are empty.
      //
      // Default: `""`
      withMaxUnavailable(maxUnavailable): { primary+: { pdb+: { maxUnavailable: maxUnavailable } } },
      // Minimum number/percentage of MariaDB primary pods that must still be available after the eviction
      //
      // Default: `""`
      withMinAvailable(minAvailable): { primary+: { pdb+: { minAvailable: minAvailable } } },
    },
    persistence: {
      // Transforms each element using the function f.
      mapAccessModes(f): { primary+: { persistence+: { accessModes: std.map(f, super.accessModes) } } },
      // MariaDB primary persistent volume access Modes
      withAccessModes(accessModes): { primary+: { persistence+: { accessModes: if std.isArray(v=accessModes) then accessModes else [accessModes] } } },
      // MariaDB primary persistent volume access Modes
      //
      // **Note:** This function appends passed data to existing values
      withAccessModesMixin(accessModes): { primary+: { persistence+: { accessModes+: if std.isArray(v=accessModes) then accessModes else [accessModes] } } },
      // MariaDB primary persistent volume claim annotations
      withAnnotations(annotations): { primary+: { persistence+: { annotations: annotations } } },
      // MariaDB primary persistent volume claim annotations
      //
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { primary+: { persistence+: { annotations+: annotations } } },
      // Enable persistence on MariaDB primary replicas using a `PersistentVolumeClaim`. If false, use emptyDir
      //
      // Default: `true`
      withEnabled(enabled): { primary+: { persistence+: { enabled: enabled } } },
      // Name of an existing `PersistentVolumeClaim` for MariaDB primary replicas
      //
      // Default: `""`
      withExistingClaim(existingClaim): { primary+: { persistence+: { existingClaim: existingClaim } } },
      // Labels for the PVC
      withLabels(labels): { primary+: { persistence+: { labels: labels } } },
      // Labels for the PVC
      //
      // **Note:** This function merges passed data with existing values
      withLabelsMixin(labels): { primary+: { persistence+: { labels+: labels } } },
      // Selector to match an existing Persistent Volume
      withSelector(selector): { primary+: { persistence+: { selector: selector } } },
      // Selector to match an existing Persistent Volume
      //
      // **Note:** This function merges passed data with existing values
      withSelectorMixin(selector): { primary+: { persistence+: { selector+: selector } } },
      // MariaDB primary persistent volume size
      //
      // Default: `"8Gi"`
      withSize(size): { primary+: { persistence+: { size: size } } },
      // MariaDB primary persistent volume storage Class
      //
      // Default: `""`
      withStorageClass(storageClass): { primary+: { persistence+: { storageClass: storageClass } } },
      // Subdirectory of the volume to mount at
      //
      // Default: `""`
      withSubPath(subPath): { primary+: { persistence+: { subPath: subPath } } },
    },
    podSecurityContext: {
      // Transforms each element using the function f.
      mapSupplementalGroups(f): { primary+: { podSecurityContext+: { supplementalGroups: std.map(f, super.supplementalGroups) } } },
      // Transforms each element using the function f.
      mapSysctls(f): { primary+: { podSecurityContext+: { sysctls: std.map(f, super.sysctls) } } },
      // Enable security context for MariaDB primary pods
      //
      // Default: `true`
      withEnabled(enabled): { primary+: { podSecurityContext+: { enabled: enabled } } },
      // Group ID for the mounted volumes' filesystem
      //
      // Default: `1001`
      withFsGroup(fsGroup): { primary+: { podSecurityContext+: { fsGroup: fsGroup } } },
      // Set filesystem group change policy
      //
      // Default: `"Always"`
      withFsGroupChangePolicy(fsGroupChangePolicy): { primary+: { podSecurityContext+: { fsGroupChangePolicy: fsGroupChangePolicy } } },
      // Set filesystem extra groups
      withSupplementalGroups(supplementalGroups): { primary+: { podSecurityContext+: { supplementalGroups: if std.isArray(v=supplementalGroups) then supplementalGroups else [supplementalGroups] } } },
      // Set filesystem extra groups
      //
      // **Note:** This function appends passed data to existing values
      withSupplementalGroupsMixin(supplementalGroups): { primary+: { podSecurityContext+: { supplementalGroups+: if std.isArray(v=supplementalGroups) then supplementalGroups else [supplementalGroups] } } },
      // Set kernel settings using the sysctl interface
      withSysctls(sysctls): { primary+: { podSecurityContext+: { sysctls: if std.isArray(v=sysctls) then sysctls else [sysctls] } } },
      // Set kernel settings using the sysctl interface
      //
      // **Note:** This function appends passed data to existing values
      withSysctlsMixin(sysctls): { primary+: { podSecurityContext+: { sysctls+: if std.isArray(v=sysctls) then sysctls else [sysctls] } } },
    },
    readinessProbe: {
      // Enable readinessProbe
      //
      // Default: `true`
      withEnabled(enabled): { primary+: { readinessProbe+: { enabled: enabled } } },
      // Failure threshold for readinessProbe
      //
      // Default: `3`
      withFailureThreshold(failureThreshold): { primary+: { readinessProbe+: { failureThreshold: failureThreshold } } },
      // Initial delay seconds for readinessProbe
      //
      // Default: `30`
      withInitialDelaySeconds(initialDelaySeconds): { primary+: { readinessProbe+: { initialDelaySeconds: initialDelaySeconds } } },
      // Period seconds for readinessProbe
      //
      // Default: `10`
      withPeriodSeconds(periodSeconds): { primary+: { readinessProbe+: { periodSeconds: periodSeconds } } },
      // Success threshold for readinessProbe
      //
      // Default: `1`
      withSuccessThreshold(successThreshold): { primary+: { readinessProbe+: { successThreshold: successThreshold } } },
      // Timeout seconds for readinessProbe
      //
      // Default: `1`
      withTimeoutSeconds(timeoutSeconds): { primary+: { readinessProbe+: { timeoutSeconds: timeoutSeconds } } },
    },
    service: {
      headless: {
        // Annotations of the headless service
        withAnnotations(annotations): { primary+: { service+: { headless+: { annotations: annotations } } } },
        // Annotations of the headless service
        //
        // **Note:** This function merges passed data with existing values
        withAnnotationsMixin(annotations): { primary+: { service+: { headless+: { annotations+: annotations } } } },
      },
      // Transforms each element using the function f.
      mapExtraPorts(f): { primary+: { service+: { extraPorts: std.map(f, super.extraPorts) } } },
      // Transforms each element using the function f.
      mapLoadBalancerSourceRanges(f): { primary+: { service+: { loadBalancerSourceRanges: std.map(f, super.loadBalancerSourceRanges) } } },
      nodePorts: {
        // MariaDB Primary Kubernetes service node port
        //
        // Default: `""`
        withMysql(mysql): { primary+: { service+: { nodePorts+: { mysql: mysql } } } },
      },
      ports: {
        // MariaDB Primary Kubernetes service port for metrics
        //
        // Default: `9104`
        withMetrics(metrics): { primary+: { service+: { ports+: { metrics: metrics } } } },
        // MariaDB Primary Kubernetes service port for MariaDB
        //
        // Default: `3306`
        withMysql(mysql): { primary+: { service+: { ports+: { mysql: mysql } } } },
      },
      // Provide any additional annotations which may be required
      withAnnotations(annotations): { primary+: { service+: { annotations: annotations } } },
      // Provide any additional annotations which may be required
      //
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { primary+: { service+: { annotations+: annotations } } },
      // MariaDB Primary Kubernetes service clusterIP IP
      //
      // Default: `""`
      withClusterIP(clusterIP): { primary+: { service+: { clusterIP: clusterIP } } },
      // Enable client source IP preservation
      //
      // Default: `"Cluster"`
      withExternalTrafficPolicy(externalTrafficPolicy): { primary+: { service+: { externalTrafficPolicy: externalTrafficPolicy } } },
      // Extra ports to expose (normally used with the `sidecar` value)
      withExtraPorts(extraPorts): { primary+: { service+: { extraPorts: if std.isArray(v=extraPorts) then extraPorts else [extraPorts] } } },
      // Extra ports to expose (normally used with the `sidecar` value)
      //
      // **Note:** This function appends passed data to existing values
      withExtraPortsMixin(extraPorts): { primary+: { service+: { extraPorts+: if std.isArray(v=extraPorts) then extraPorts else [extraPorts] } } },
      withHeadless(headless): { primary+: { service+: { headless: headless } } },
      // **Note:** This function merges passed data with existing values
      withHeadlessMixin(headless): { primary+: { service+: { headless+: headless } } },
      // MariaDB Primary loadBalancerIP if service type is `LoadBalancer`
      //
      // Default: `""`
      withLoadBalancerIP(loadBalancerIP): { primary+: { service+: { loadBalancerIP: loadBalancerIP } } },
      // Address that are allowed when MariaDB Primary service is LoadBalancer
      withLoadBalancerSourceRanges(loadBalancerSourceRanges): { primary+: { service+: { loadBalancerSourceRanges: if std.isArray(v=loadBalancerSourceRanges) then loadBalancerSourceRanges else [loadBalancerSourceRanges] } } },
      // Address that are allowed when MariaDB Primary service is LoadBalancer
      //
      // **Note:** This function appends passed data to existing values
      withLoadBalancerSourceRangesMixin(loadBalancerSourceRanges): { primary+: { service+: { loadBalancerSourceRanges+: if std.isArray(v=loadBalancerSourceRanges) then loadBalancerSourceRanges else [loadBalancerSourceRanges] } } },
      withNodePorts(nodePorts): { primary+: { service+: { nodePorts: nodePorts } } },
      // **Note:** This function merges passed data with existing values
      withNodePortsMixin(nodePorts): { primary+: { service+: { nodePorts+: nodePorts } } },
      withPorts(ports): { primary+: { service+: { ports: ports } } },
      // **Note:** This function merges passed data with existing values
      withPortsMixin(ports): { primary+: { service+: { ports+: ports } } },
      // Session Affinity for Kubernetes service, can be "None" or "ClientIP"
      //
      // Default: `"None"`
      withSessionAffinity(sessionAffinity): { primary+: { service+: { sessionAffinity: sessionAffinity } } },
      // Additional settings for the sessionAffinity. Ignored if `primary.service.sessionAffinity` is `None`
      withSessionAffinityConfig(sessionAffinityConfig): { primary+: { service+: { sessionAffinityConfig: sessionAffinityConfig } } },
      // Additional settings for the sessionAffinity. Ignored if `primary.service.sessionAffinity` is `None`
      //
      // **Note:** This function merges passed data with existing values
      withSessionAffinityConfigMixin(sessionAffinityConfig): { primary+: { service+: { sessionAffinityConfig+: sessionAffinityConfig } } },
      // MariaDB Primary Kubernetes service type
      //
      // Default: `"ClusterIP"`
      withType(type): { primary+: { service+: { type: type } } },
    },
    startupProbe: {
      // Enable startupProbe
      //
      // Default: `false`
      withEnabled(enabled): { primary+: { startupProbe+: { enabled: enabled } } },
      // Failure threshold for startupProbe
      //
      // Default: `10`
      withFailureThreshold(failureThreshold): { primary+: { startupProbe+: { failureThreshold: failureThreshold } } },
      // Initial delay seconds for startupProbe
      //
      // Default: `120`
      withInitialDelaySeconds(initialDelaySeconds): { primary+: { startupProbe+: { initialDelaySeconds: initialDelaySeconds } } },
      // Period seconds for startupProbe
      //
      // Default: `15`
      withPeriodSeconds(periodSeconds): { primary+: { startupProbe+: { periodSeconds: periodSeconds } } },
      // Success threshold for startupProbe
      //
      // Default: `1`
      withSuccessThreshold(successThreshold): { primary+: { startupProbe+: { successThreshold: successThreshold } } },
      // Timeout seconds for startupProbe
      //
      // Default: `5`
      withTimeoutSeconds(timeoutSeconds): { primary+: { startupProbe+: { timeoutSeconds: timeoutSeconds } } },
    },
    updateStrategy: {
      // MariaDB primary statefulset strategy type
      //
      // Default: `"RollingUpdate"`
      withType(type): { primary+: { updateStrategy+: { type: type } } },
    },
    // Affinity for MariaDB primary pods assignment
    withAffinity(affinity): { primary+: { affinity: affinity } },
    // Affinity for MariaDB primary pods assignment
    //
    // **Note:** This function merges passed data with existing values
    withAffinityMixin(affinity): { primary+: { affinity+: affinity } },
    // Override default container args on MariaDB Primary container(s) (useful when using custom images)
    withArgs(args): { primary+: { args: if std.isArray(v=args) then args else [args] } },
    // Override default container args on MariaDB Primary container(s) (useful when using custom images)
    //
    // **Note:** This function appends passed data to existing values
    withArgsMixin(args): { primary+: { args+: if std.isArray(v=args) then args else [args] } },
    // Mount Service Account token in pod
    //
    // Default: `false`
    withAutomountServiceAccountToken(automountServiceAccountToken): { primary+: { automountServiceAccountToken: automountServiceAccountToken } },
    // Override default container command on MariaDB Primary container(s) (useful when using custom images)
    withCommand(command): { primary+: { command: if std.isArray(v=command) then command else [command] } },
    // Override default container command on MariaDB Primary container(s) (useful when using custom images)
    //
    // **Note:** This function appends passed data to existing values
    withCommandMixin(command): { primary+: { command+: if std.isArray(v=command) then command else [command] } },
    // [string] MariaDB Primary configuration to be injected as ConfigMap
    //
    // Default: `"[mysqld]\nskip-name-resolve\nexplicit_defaults_for_timestamp\nbasedir=/opt/bitnami/mariadb\ndatadir=/bitnami/mariadb/da...`
    withConfiguration(configuration): { primary+: { configuration: configuration } },
    withContainerPorts(containerPorts): { primary+: { containerPorts: containerPorts } },
    // **Note:** This function merges passed data with existing values
    withContainerPortsMixin(containerPorts): { primary+: { containerPorts+: containerPorts } },
    withContainerSecurityContext(containerSecurityContext): { primary+: { containerSecurityContext: containerSecurityContext } },
    // **Note:** This function merges passed data with existing values
    withContainerSecurityContextMixin(containerSecurityContext): { primary+: { containerSecurityContext+: containerSecurityContext } },
    // Override default liveness probe for MariaDB primary containers
    withCustomLivenessProbe(customLivenessProbe): { primary+: { customLivenessProbe: customLivenessProbe } },
    // Override default liveness probe for MariaDB primary containers
    //
    // **Note:** This function merges passed data with existing values
    withCustomLivenessProbeMixin(customLivenessProbe): { primary+: { customLivenessProbe+: customLivenessProbe } },
    // Override default readiness probe for MariaDB primary containers
    withCustomReadinessProbe(customReadinessProbe): { primary+: { customReadinessProbe: customReadinessProbe } },
    // Override default readiness probe for MariaDB primary containers
    //
    // **Note:** This function merges passed data with existing values
    withCustomReadinessProbeMixin(customReadinessProbe): { primary+: { customReadinessProbe+: customReadinessProbe } },
    // Override default startup probe for MariaDB primary containers
    withCustomStartupProbe(customStartupProbe): { primary+: { customStartupProbe: customStartupProbe } },
    // Override default startup probe for MariaDB primary containers
    //
    // **Note:** This function merges passed data with existing values
    withCustomStartupProbeMixin(customStartupProbe): { primary+: { customStartupProbe+: customStartupProbe } },
    // Whether information about services should be injected into pod's environment variable
    //
    // Default: `true`
    withEnableServiceLinks(enableServiceLinks): { primary+: { enableServiceLinks: enableServiceLinks } },
    // Name of existing ConfigMap with MariaDB Primary configuration.
    //
    // Default: `""`
    withExistingConfigmap(existingConfigmap): { primary+: { existingConfigmap: existingConfigmap } },
    // Extra environment variables to be set on MariaDB primary containers
    withExtraEnvVars(extraEnvVars): { primary+: { extraEnvVars: if std.isArray(v=extraEnvVars) then extraEnvVars else [extraEnvVars] } },
    // Name of existing ConfigMap containing extra env vars for MariaDB primary containers
    //
    // Default: `""`
    withExtraEnvVarsCM(extraEnvVarsCM): { primary+: { extraEnvVarsCM: extraEnvVarsCM } },
    // Extra environment variables to be set on MariaDB primary containers
    //
    // **Note:** This function appends passed data to existing values
    withExtraEnvVarsMixin(extraEnvVars): { primary+: { extraEnvVars+: if std.isArray(v=extraEnvVars) then extraEnvVars else [extraEnvVars] } },
    // Name of existing Secret containing extra env vars for MariaDB primary containers
    //
    // Default: `""`
    withExtraEnvVarsSecret(extraEnvVarsSecret): { primary+: { extraEnvVarsSecret: extraEnvVarsSecret } },
    // MariaDB primary additional command line flags
    //
    // Default: `""`
    withExtraFlags(extraFlags): { primary+: { extraFlags: extraFlags } },
    // Optionally specify extra list of additional volumeMounts for the MariaDB Primary container(s)
    withExtraVolumeMounts(extraVolumeMounts): { primary+: { extraVolumeMounts: if std.isArray(v=extraVolumeMounts) then extraVolumeMounts else [extraVolumeMounts] } },
    // Optionally specify extra list of additional volumeMounts for the MariaDB Primary container(s)
    //
    // **Note:** This function appends passed data to existing values
    withExtraVolumeMountsMixin(extraVolumeMounts): { primary+: { extraVolumeMounts+: if std.isArray(v=extraVolumeMounts) then extraVolumeMounts else [extraVolumeMounts] } },
    // Optionally specify extra list of additional volumes to the MariaDB Primary pod(s)
    withExtraVolumes(extraVolumes): { primary+: { extraVolumes: if std.isArray(v=extraVolumes) then extraVolumes else [extraVolumes] } },
    // Optionally specify extra list of additional volumes to the MariaDB Primary pod(s)
    //
    // **Note:** This function appends passed data to existing values
    withExtraVolumesMixin(extraVolumes): { primary+: { extraVolumes+: if std.isArray(v=extraVolumes) then extraVolumes else [extraVolumes] } },
    withFips(fips): { primary+: { fips: fips } },
    // **Note:** This function merges passed data with existing values
    withFipsMixin(fips): { primary+: { fips+: fips } },
    // Add deployment host aliases
    withHostAliases(hostAliases): { primary+: { hostAliases: if std.isArray(v=hostAliases) then hostAliases else [hostAliases] } },
    // Add deployment host aliases
    //
    // **Note:** This function appends passed data to existing values
    withHostAliasesMixin(hostAliases): { primary+: { hostAliases+: if std.isArray(v=hostAliases) then hostAliases else [hostAliases] } },
    // Add additional init containers for the MariaDB Primary pod(s)
    withInitContainers(initContainers): { primary+: { initContainers: if std.isArray(v=initContainers) then initContainers else [initContainers] } },
    // Add additional init containers for the MariaDB Primary pod(s)
    //
    // **Note:** This function appends passed data to existing values
    withInitContainersMixin(initContainers): { primary+: { initContainers+: if std.isArray(v=initContainers) then initContainers else [initContainers] } },
    // for the MariaDB Primary container(s) to automate configuration before or after startup
    withLifecycleHooks(lifecycleHooks): { primary+: { lifecycleHooks: lifecycleHooks } },
    // for the MariaDB Primary container(s) to automate configuration before or after startup
    //
    // **Note:** This function merges passed data with existing values
    withLifecycleHooksMixin(lifecycleHooks): { primary+: { lifecycleHooks+: lifecycleHooks } },
    withLivenessProbe(livenessProbe): { primary+: { livenessProbe: livenessProbe } },
    // **Note:** This function merges passed data with existing values
    withLivenessProbeMixin(livenessProbe): { primary+: { livenessProbe+: livenessProbe } },
    // Name of the primary database (eg primary, master, leader, ...)
    //
    // Default: `"primary"`
    withName(name): { primary+: { name: name } },
    withNodeAffinityPreset(nodeAffinityPreset): { primary+: { nodeAffinityPreset: nodeAffinityPreset } },
    // **Note:** This function merges passed data with existing values
    withNodeAffinityPresetMixin(nodeAffinityPreset): { primary+: { nodeAffinityPreset+: nodeAffinityPreset } },
    // Node labels for MariaDB primary pods assignment
    withNodeSelector(nodeSelector): { primary+: { nodeSelector: nodeSelector } },
    // Node labels for MariaDB primary pods assignment
    //
    // **Note:** This function merges passed data with existing values
    withNodeSelectorMixin(nodeSelector): { primary+: { nodeSelector+: nodeSelector } },
    withPdb(pdb): { primary+: { pdb: pdb } },
    // **Note:** This function merges passed data with existing values
    withPdbMixin(pdb): { primary+: { pdb+: pdb } },
    withPersistence(persistence): { primary+: { persistence: persistence } },
    // **Note:** This function merges passed data with existing values
    withPersistenceMixin(persistence): { primary+: { persistence+: persistence } },
    // MariaDB primary pod affinity preset. Ignored if `primary.affinity` is set. Allowed values: `soft` or `hard`
    //
    // Default: `""`
    withPodAffinityPreset(podAffinityPreset): { primary+: { podAffinityPreset: podAffinityPreset } },
    // Additional pod annotations for MariaDB primary pods
    withPodAnnotations(podAnnotations): { primary+: { podAnnotations: podAnnotations } },
    // Additional pod annotations for MariaDB primary pods
    //
    // **Note:** This function merges passed data with existing values
    withPodAnnotationsMixin(podAnnotations): { primary+: { podAnnotations+: podAnnotations } },
    // MariaDB primary pod anti-affinity preset. Ignored if `primary.affinity` is set. Allowed values: `soft` or `hard`
    //
    // Default: `"soft"`
    withPodAntiAffinityPreset(podAntiAffinityPreset): { primary+: { podAntiAffinityPreset: podAntiAffinityPreset } },
    // Extra labels for MariaDB primary pods
    withPodLabels(podLabels): { primary+: { podLabels: podLabels } },
    // Extra labels for MariaDB primary pods
    //
    // **Note:** This function merges passed data with existing values
    withPodLabelsMixin(podLabels): { primary+: { podLabels+: podLabels } },
    // podManagementPolicy to manage scaling operation of MariaDB primary pods
    //
    // Default: `""`
    withPodManagementPolicy(podManagementPolicy): { primary+: { podManagementPolicy: podManagementPolicy } },
    withPodSecurityContext(podSecurityContext): { primary+: { podSecurityContext: podSecurityContext } },
    // **Note:** This function merges passed data with existing values
    withPodSecurityContextMixin(podSecurityContext): { primary+: { podSecurityContext+: podSecurityContext } },
    // Priority class for MariaDB primary pods assignment
    //
    // Default: `""`
    withPriorityClassName(priorityClassName): { primary+: { priorityClassName: priorityClassName } },
    withReadinessProbe(readinessProbe): { primary+: { readinessProbe: readinessProbe } },
    // **Note:** This function merges passed data with existing values
    withReadinessProbeMixin(readinessProbe): { primary+: { readinessProbe+: readinessProbe } },
    // Set container requests and limits for different resources like CPU or memory (essential for production workloads)
    withResources(resources): { primary+: { resources: resources } },
    // Set container requests and limits for different resources like CPU or memory (essential for production workloads)
    //
    // **Note:** This function merges passed data with existing values
    withResourcesMixin(resources): { primary+: { resources+: resources } },
    // Set container resources according to one common preset (allowed values: none, nano, micro, small, medium, large, xlarge, 2xlarge). This is ignored if primary.resources is set (primary.resources is recommended for production).
    //
    // Default: `"small"`
    withResourcesPreset(resourcesPreset): { primary+: { resourcesPreset: resourcesPreset } },
    // Maximum number of revisions that will be maintained in the StatefulSet
    //
    // Default: `10`
    withRevisionHistoryLimit(revisionHistoryLimit): { primary+: { revisionHistoryLimit: revisionHistoryLimit } },
    // Runtime Class for MariaDB primary pods
    //
    // Default: `""`
    withRuntimeClassName(runtimeClassName): { primary+: { runtimeClassName: runtimeClassName } },
    // Name of the k8s scheduler (other than default)
    //
    // Default: `""`
    withSchedulerName(schedulerName): { primary+: { schedulerName: schedulerName } },
    withService(service): { primary+: { service: service } },
    // **Note:** This function merges passed data with existing values
    withServiceMixin(service): { primary+: { service+: service } },
    // Add additional sidecar containers for the MariaDB Primary pod(s)
    withSidecars(sidecars): { primary+: { sidecars: if std.isArray(v=sidecars) then sidecars else [sidecars] } },
    // Add additional sidecar containers for the MariaDB Primary pod(s)
    //
    // **Note:** This function appends passed data to existing values
    withSidecarsMixin(sidecars): { primary+: { sidecars+: if std.isArray(v=sidecars) then sidecars else [sidecars] } },
    withStartupProbe(startupProbe): { primary+: { startupProbe: startupProbe } },
    // **Note:** This function merges passed data with existing values
    withStartupProbeMixin(startupProbe): { primary+: { startupProbe+: startupProbe } },
    // Override default builtin startup wait check options for MariaDB primary containers
    withStartupWaitOptions(startupWaitOptions): { primary+: { startupWaitOptions: startupWaitOptions } },
    // Override default builtin startup wait check options for MariaDB primary containers
    //
    // **Note:** This function merges passed data with existing values
    withStartupWaitOptionsMixin(startupWaitOptions): { primary+: { startupWaitOptions+: startupWaitOptions } },
    // In seconds, time the given to the MySQL primary pod needs to terminate gracefully
    //
    // Default: `""`
    withTerminationGracePeriodSeconds(terminationGracePeriodSeconds): { primary+: { terminationGracePeriodSeconds: terminationGracePeriodSeconds } },
    // Tolerations for MariaDB primary pods assignment
    withTolerations(tolerations): { primary+: { tolerations: if std.isArray(v=tolerations) then tolerations else [tolerations] } },
    // Tolerations for MariaDB primary pods assignment
    //
    // **Note:** This function appends passed data to existing values
    withTolerationsMixin(tolerations): { primary+: { tolerations+: if std.isArray(v=tolerations) then tolerations else [tolerations] } },
    // Topology Spread Constraints for MariaDB primary pods assignment
    withTopologySpreadConstraints(topologySpreadConstraints): { primary+: { topologySpreadConstraints: if std.isArray(v=topologySpreadConstraints) then topologySpreadConstraints else [topologySpreadConstraints] } },
    // Topology Spread Constraints for MariaDB primary pods assignment
    //
    // **Note:** This function appends passed data to existing values
    withTopologySpreadConstraintsMixin(topologySpreadConstraints): { primary+: { topologySpreadConstraints+: if std.isArray(v=topologySpreadConstraints) then topologySpreadConstraints else [topologySpreadConstraints] } },
    withUpdateStrategy(updateStrategy): { primary+: { updateStrategy: updateStrategy } },
    // **Note:** This function merges passed data with existing values
    withUpdateStrategyMixin(updateStrategy): { primary+: { updateStrategy+: updateStrategy } },
  },
  rbac: {
    // Whether to create and use RBAC resources or not
    //
    // Default: `false`
    withCreate(create): { rbac+: { create: create } },
  },
  secondary: {
    containerPorts: {
      // Container port for mysql
      //
      // Default: `3306`
      withMysql(mysql): { secondary+: { containerPorts+: { mysql: mysql } } },
    },
    containerSecurityContext: {
      capabilities: {
        // Transforms each element using the function f.
        mapDrop(f): { secondary+: { containerSecurityContext+: { capabilities+: { drop: std.map(f, super.drop) } } } },
        // List of capabilities to be dropped
        withDrop(drop): { secondary+: { containerSecurityContext+: { capabilities+: { drop: if std.isArray(v=drop) then drop else [drop] } } } },
        // List of capabilities to be dropped
        //
        // **Note:** This function appends passed data to existing values
        withDropMixin(drop): { secondary+: { containerSecurityContext+: { capabilities+: { drop+: if std.isArray(v=drop) then drop else [drop] } } } },
      },
      seccompProfile: {
        // Set container's Security Context seccomp profile
        //
        // Default: `"RuntimeDefault"`
        withType(type): { secondary+: { containerSecurityContext+: { seccompProfile+: { type: type } } } },
      },
      // Set secondary container's Security Context allowPrivilegeEscalation
      //
      // Default: `false`
      withAllowPrivilegeEscalation(allowPrivilegeEscalation): { secondary+: { containerSecurityContext+: { allowPrivilegeEscalation: allowPrivilegeEscalation } } },
      withCapabilities(capabilities): { secondary+: { containerSecurityContext+: { capabilities: capabilities } } },
      // **Note:** This function merges passed data with existing values
      withCapabilitiesMixin(capabilities): { secondary+: { containerSecurityContext+: { capabilities+: capabilities } } },
      // MariaDB secondary container securityContext
      //
      // Default: `true`
      withEnabled(enabled): { secondary+: { containerSecurityContext+: { enabled: enabled } } },
      // Set secondary container's Security Context privileged
      //
      // Default: `false`
      withPrivileged(privileged): { secondary+: { containerSecurityContext+: { privileged: privileged } } },
      // Set container's Security Context readOnlyRootFilesystem
      //
      // Default: `true`
      withReadOnlyRootFilesystem(readOnlyRootFilesystem): { secondary+: { containerSecurityContext+: { readOnlyRootFilesystem: readOnlyRootFilesystem } } },
      // Group ID for the MariaDB secondary container
      //
      // Default: `1001`
      withRunAsGroup(runAsGroup): { secondary+: { containerSecurityContext+: { runAsGroup: runAsGroup } } },
      // Set secondary container's Security Context runAsNonRoot
      //
      // Default: `true`
      withRunAsNonRoot(runAsNonRoot): { secondary+: { containerSecurityContext+: { runAsNonRoot: runAsNonRoot } } },
      // User ID for the MariaDB secondary container
      //
      // Default: `1001`
      withRunAsUser(runAsUser): { secondary+: { containerSecurityContext+: { runAsUser: runAsUser } } },
      // [object,nullable] Set SELinux options in container
      withSeLinuxOptions(seLinuxOptions): { secondary+: { containerSecurityContext+: { seLinuxOptions: seLinuxOptions } } },
      // [object,nullable] Set SELinux options in container
      //
      // **Note:** This function merges passed data with existing values
      withSeLinuxOptionsMixin(seLinuxOptions): { secondary+: { containerSecurityContext+: { seLinuxOptions+: seLinuxOptions } } },
      withSeccompProfile(seccompProfile): { secondary+: { containerSecurityContext+: { seccompProfile: seccompProfile } } },
      // **Note:** This function merges passed data with existing values
      withSeccompProfileMixin(seccompProfile): { secondary+: { containerSecurityContext+: { seccompProfile+: seccompProfile } } },
    },
    fips: {
      // Configure OpenSSL FIPS mode: '', 'restricted', 'relaxed', 'off'. If empty (""), 'global.defaultFips' would be used
      //
      // Default: `""`
      withOpenssl(openssl): { secondary+: { fips+: { openssl: openssl } } },
    },
    livenessProbe: {
      // Enable livenessProbe
      //
      // Default: `true`
      withEnabled(enabled): { secondary+: { livenessProbe+: { enabled: enabled } } },
      // Failure threshold for livenessProbe
      //
      // Default: `3`
      withFailureThreshold(failureThreshold): { secondary+: { livenessProbe+: { failureThreshold: failureThreshold } } },
      // Initial delay seconds for livenessProbe
      //
      // Default: `120`
      withInitialDelaySeconds(initialDelaySeconds): { secondary+: { livenessProbe+: { initialDelaySeconds: initialDelaySeconds } } },
      // Period seconds for livenessProbe
      //
      // Default: `10`
      withPeriodSeconds(periodSeconds): { secondary+: { livenessProbe+: { periodSeconds: periodSeconds } } },
      // Success threshold for livenessProbe
      //
      // Default: `1`
      withSuccessThreshold(successThreshold): { secondary+: { livenessProbe+: { successThreshold: successThreshold } } },
      // Timeout seconds for livenessProbe
      //
      // Default: `1`
      withTimeoutSeconds(timeoutSeconds): { secondary+: { livenessProbe+: { timeoutSeconds: timeoutSeconds } } },
    },
    // Transforms each element using the function f.
    mapArgs(f): { secondary+: { args: std.map(f, super.args) } },
    // Transforms each element using the function f.
    mapCommand(f): { secondary+: { command: std.map(f, super.command) } },
    // Transforms each element using the function f.
    mapExtraEnvVars(f): { secondary+: { extraEnvVars: std.map(f, super.extraEnvVars) } },
    // Transforms each element using the function f.
    mapExtraVolumeMounts(f): { secondary+: { extraVolumeMounts: std.map(f, super.extraVolumeMounts) } },
    // Transforms each element using the function f.
    mapExtraVolumes(f): { secondary+: { extraVolumes: std.map(f, super.extraVolumes) } },
    // Transforms each element using the function f.
    mapHostAliases(f): { secondary+: { hostAliases: std.map(f, super.hostAliases) } },
    // Transforms each element using the function f.
    mapInitContainers(f): { secondary+: { initContainers: std.map(f, super.initContainers) } },
    // Transforms each element using the function f.
    mapSidecars(f): { secondary+: { sidecars: std.map(f, super.sidecars) } },
    // Transforms each element using the function f.
    mapTolerations(f): { secondary+: { tolerations: std.map(f, super.tolerations) } },
    // Transforms each element using the function f.
    mapTopologySpreadConstraints(f): { secondary+: { topologySpreadConstraints: std.map(f, super.topologySpreadConstraints) } },
    nodeAffinityPreset: {
      // Transforms each element using the function f.
      mapValues(f): { secondary+: { nodeAffinityPreset+: { values: std.map(f, super.values) } } },
      // MariaDB secondary node label key to match Ignored if `secondary.affinity` is set.
      //
      // Default: `""`
      withKey(key): { secondary+: { nodeAffinityPreset+: { key: key } } },
      // MariaDB secondary node affinity preset type. Ignored if `secondary.affinity` is set. Allowed values: `soft` or `hard`
      //
      // Default: `""`
      withType(type): { secondary+: { nodeAffinityPreset+: { type: type } } },
      // MariaDB secondary node label values to match. Ignored if `secondary.affinity` is set.
      withValues(values): { secondary+: { nodeAffinityPreset+: { values: if std.isArray(v=values) then values else [values] } } },
      // MariaDB secondary node label values to match. Ignored if `secondary.affinity` is set.
      //
      // **Note:** This function appends passed data to existing values
      withValuesMixin(values): { secondary+: { nodeAffinityPreset+: { values+: if std.isArray(v=values) then values else [values] } } },
    },
    pdb: {
      // Enable/disable a Pod Disruption Budget creation for MariaDB secondary pods
      //
      // Default: `true`
      withCreate(create): { secondary+: { pdb+: { create: create } } },
      // Maximum number/percentage of MariaDB secondary pods that may be made unavailable. Defaults to `1` if both `secondary.pdb.minAvailable` and `secondary.pdb.maxUnavailable` are empty.
      //
      // Default: `""`
      withMaxUnavailable(maxUnavailable): { secondary+: { pdb+: { maxUnavailable: maxUnavailable } } },
      // Minimum number/percentage of MariaDB secondary pods that should remain scheduled
      //
      // Default: `""`
      withMinAvailable(minAvailable): { secondary+: { pdb+: { minAvailable: minAvailable } } },
    },
    persistence: {
      // Transforms each element using the function f.
      mapAccessModes(f): { secondary+: { persistence+: { accessModes: std.map(f, super.accessModes) } } },
      // MariaDB secondary persistent volume access Modes
      withAccessModes(accessModes): { secondary+: { persistence+: { accessModes: if std.isArray(v=accessModes) then accessModes else [accessModes] } } },
      // MariaDB secondary persistent volume access Modes
      //
      // **Note:** This function appends passed data to existing values
      withAccessModesMixin(accessModes): { secondary+: { persistence+: { accessModes+: if std.isArray(v=accessModes) then accessModes else [accessModes] } } },
      // MariaDB secondary persistent volume claim annotations
      withAnnotations(annotations): { secondary+: { persistence+: { annotations: annotations } } },
      // MariaDB secondary persistent volume claim annotations
      //
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { secondary+: { persistence+: { annotations+: annotations } } },
      // Enable persistence on MariaDB secondary replicas using a `PersistentVolumeClaim`
      //
      // Default: `true`
      withEnabled(enabled): { secondary+: { persistence+: { enabled: enabled } } },
      // Labels for the PVC
      withLabels(labels): { secondary+: { persistence+: { labels: labels } } },
      // Labels for the PVC
      //
      // **Note:** This function merges passed data with existing values
      withLabelsMixin(labels): { secondary+: { persistence+: { labels+: labels } } },
      // Selector to match an existing Persistent Volume
      withSelector(selector): { secondary+: { persistence+: { selector: selector } } },
      // Selector to match an existing Persistent Volume
      //
      // **Note:** This function merges passed data with existing values
      withSelectorMixin(selector): { secondary+: { persistence+: { selector+: selector } } },
      // MariaDB secondary persistent volume size
      //
      // Default: `"8Gi"`
      withSize(size): { secondary+: { persistence+: { size: size } } },
      // MariaDB secondary persistent volume storage Class
      //
      // Default: `""`
      withStorageClass(storageClass): { secondary+: { persistence+: { storageClass: storageClass } } },
      // Subdirectory of the volume to mount at
      //
      // Default: `""`
      withSubPath(subPath): { secondary+: { persistence+: { subPath: subPath } } },
    },
    podSecurityContext: {
      // Transforms each element using the function f.
      mapSupplementalGroups(f): { secondary+: { podSecurityContext+: { supplementalGroups: std.map(f, super.supplementalGroups) } } },
      // Transforms each element using the function f.
      mapSysctls(f): { secondary+: { podSecurityContext+: { sysctls: std.map(f, super.sysctls) } } },
      // Enable security context for MariaDB secondary pods
      //
      // Default: `true`
      withEnabled(enabled): { secondary+: { podSecurityContext+: { enabled: enabled } } },
      // Group ID for the mounted volumes' filesystem
      //
      // Default: `1001`
      withFsGroup(fsGroup): { secondary+: { podSecurityContext+: { fsGroup: fsGroup } } },
      // Set filesystem group change policy
      //
      // Default: `"Always"`
      withFsGroupChangePolicy(fsGroupChangePolicy): { secondary+: { podSecurityContext+: { fsGroupChangePolicy: fsGroupChangePolicy } } },
      // Set filesystem extra groups
      withSupplementalGroups(supplementalGroups): { secondary+: { podSecurityContext+: { supplementalGroups: if std.isArray(v=supplementalGroups) then supplementalGroups else [supplementalGroups] } } },
      // Set filesystem extra groups
      //
      // **Note:** This function appends passed data to existing values
      withSupplementalGroupsMixin(supplementalGroups): { secondary+: { podSecurityContext+: { supplementalGroups+: if std.isArray(v=supplementalGroups) then supplementalGroups else [supplementalGroups] } } },
      // Set kernel settings using the sysctl interface
      withSysctls(sysctls): { secondary+: { podSecurityContext+: { sysctls: if std.isArray(v=sysctls) then sysctls else [sysctls] } } },
      // Set kernel settings using the sysctl interface
      //
      // **Note:** This function appends passed data to existing values
      withSysctlsMixin(sysctls): { secondary+: { podSecurityContext+: { sysctls+: if std.isArray(v=sysctls) then sysctls else [sysctls] } } },
    },
    readinessProbe: {
      // Enable readinessProbe
      //
      // Default: `true`
      withEnabled(enabled): { secondary+: { readinessProbe+: { enabled: enabled } } },
      // Failure threshold for readinessProbe
      //
      // Default: `3`
      withFailureThreshold(failureThreshold): { secondary+: { readinessProbe+: { failureThreshold: failureThreshold } } },
      // Initial delay seconds for readinessProbe
      //
      // Default: `30`
      withInitialDelaySeconds(initialDelaySeconds): { secondary+: { readinessProbe+: { initialDelaySeconds: initialDelaySeconds } } },
      // Period seconds for readinessProbe
      //
      // Default: `10`
      withPeriodSeconds(periodSeconds): { secondary+: { readinessProbe+: { periodSeconds: periodSeconds } } },
      // Success threshold for readinessProbe
      //
      // Default: `1`
      withSuccessThreshold(successThreshold): { secondary+: { readinessProbe+: { successThreshold: successThreshold } } },
      // Timeout seconds for readinessProbe
      //
      // Default: `1`
      withTimeoutSeconds(timeoutSeconds): { secondary+: { readinessProbe+: { timeoutSeconds: timeoutSeconds } } },
    },
    service: {
      // Transforms each element using the function f.
      mapExtraPorts(f): { secondary+: { service+: { extraPorts: std.map(f, super.extraPorts) } } },
      // Transforms each element using the function f.
      mapLoadBalancerSourceRanges(f): { secondary+: { service+: { loadBalancerSourceRanges: std.map(f, super.loadBalancerSourceRanges) } } },
      nodePorts: {
        // MariaDB secondary Kubernetes service node port
        //
        // Default: `""`
        withMysql(mysql): { secondary+: { service+: { nodePorts+: { mysql: mysql } } } },
      },
      ports: {
        // MariaDB secondary Kubernetes service port for metrics
        //
        // Default: `9104`
        withMetrics(metrics): { secondary+: { service+: { ports+: { metrics: metrics } } } },
        // MariaDB secondary Kubernetes service port for MariaDB
        //
        // Default: `3306`
        withMysql(mysql): { secondary+: { service+: { ports+: { mysql: mysql } } } },
      },
      // Provide any additional annotations which may be required
      withAnnotations(annotations): { secondary+: { service+: { annotations: annotations } } },
      // Provide any additional annotations which may be required
      //
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { secondary+: { service+: { annotations+: annotations } } },
      // MariaDB secondary Kubernetes service clusterIP IP
      //
      // Default: `""`
      withClusterIP(clusterIP): { secondary+: { service+: { clusterIP: clusterIP } } },
      // Enable client source IP preservation
      //
      // Default: `"Cluster"`
      withExternalTrafficPolicy(externalTrafficPolicy): { secondary+: { service+: { externalTrafficPolicy: externalTrafficPolicy } } },
      // Extra ports to expose (normally used with the `sidecar` value)
      withExtraPorts(extraPorts): { secondary+: { service+: { extraPorts: if std.isArray(v=extraPorts) then extraPorts else [extraPorts] } } },
      // Extra ports to expose (normally used with the `sidecar` value)
      //
      // **Note:** This function appends passed data to existing values
      withExtraPortsMixin(extraPorts): { secondary+: { service+: { extraPorts+: if std.isArray(v=extraPorts) then extraPorts else [extraPorts] } } },
      // MariaDB secondary loadBalancerIP if service type is `LoadBalancer`
      //
      // Default: `""`
      withLoadBalancerIP(loadBalancerIP): { secondary+: { service+: { loadBalancerIP: loadBalancerIP } } },
      // Address that are allowed when MariaDB secondary service is LoadBalancer
      withLoadBalancerSourceRanges(loadBalancerSourceRanges): { secondary+: { service+: { loadBalancerSourceRanges: if std.isArray(v=loadBalancerSourceRanges) then loadBalancerSourceRanges else [loadBalancerSourceRanges] } } },
      // Address that are allowed when MariaDB secondary service is LoadBalancer
      //
      // **Note:** This function appends passed data to existing values
      withLoadBalancerSourceRangesMixin(loadBalancerSourceRanges): { secondary+: { service+: { loadBalancerSourceRanges+: if std.isArray(v=loadBalancerSourceRanges) then loadBalancerSourceRanges else [loadBalancerSourceRanges] } } },
      withNodePorts(nodePorts): { secondary+: { service+: { nodePorts: nodePorts } } },
      // **Note:** This function merges passed data with existing values
      withNodePortsMixin(nodePorts): { secondary+: { service+: { nodePorts+: nodePorts } } },
      withPorts(ports): { secondary+: { service+: { ports: ports } } },
      // **Note:** This function merges passed data with existing values
      withPortsMixin(ports): { secondary+: { service+: { ports+: ports } } },
      // Session Affinity for Kubernetes service, can be "None" or "ClientIP"
      //
      // Default: `"None"`
      withSessionAffinity(sessionAffinity): { secondary+: { service+: { sessionAffinity: sessionAffinity } } },
      // Additional settings for the sessionAffinity. Ignored if `secondary.service.sessionAffinity` is `None`
      withSessionAffinityConfig(sessionAffinityConfig): { secondary+: { service+: { sessionAffinityConfig: sessionAffinityConfig } } },
      // Additional settings for the sessionAffinity. Ignored if `secondary.service.sessionAffinity` is `None`
      //
      // **Note:** This function merges passed data with existing values
      withSessionAffinityConfigMixin(sessionAffinityConfig): { secondary+: { service+: { sessionAffinityConfig+: sessionAffinityConfig } } },
      // MariaDB secondary Kubernetes service type
      //
      // Default: `"ClusterIP"`
      withType(type): { secondary+: { service+: { type: type } } },
    },
    startupProbe: {
      // Enable startupProbe
      //
      // Default: `false`
      withEnabled(enabled): { secondary+: { startupProbe+: { enabled: enabled } } },
      // Failure threshold for startupProbe
      //
      // Default: `10`
      withFailureThreshold(failureThreshold): { secondary+: { startupProbe+: { failureThreshold: failureThreshold } } },
      // Initial delay seconds for startupProbe
      //
      // Default: `120`
      withInitialDelaySeconds(initialDelaySeconds): { secondary+: { startupProbe+: { initialDelaySeconds: initialDelaySeconds } } },
      // Period seconds for startupProbe
      //
      // Default: `15`
      withPeriodSeconds(periodSeconds): { secondary+: { startupProbe+: { periodSeconds: periodSeconds } } },
      // Success threshold for startupProbe
      //
      // Default: `1`
      withSuccessThreshold(successThreshold): { secondary+: { startupProbe+: { successThreshold: successThreshold } } },
      // Timeout seconds for startupProbe
      //
      // Default: `5`
      withTimeoutSeconds(timeoutSeconds): { secondary+: { startupProbe+: { timeoutSeconds: timeoutSeconds } } },
    },
    updateStrategy: {
      // MariaDB secondary statefulset strategy type
      //
      // Default: `"RollingUpdate"`
      withType(type): { secondary+: { updateStrategy+: { type: type } } },
    },
    // Affinity for MariaDB secondary pods assignment
    withAffinity(affinity): { secondary+: { affinity: affinity } },
    // Affinity for MariaDB secondary pods assignment
    //
    // **Note:** This function merges passed data with existing values
    withAffinityMixin(affinity): { secondary+: { affinity+: affinity } },
    // Override default container args on MariaDB Secondary container(s) (useful when using custom images)
    withArgs(args): { secondary+: { args: if std.isArray(v=args) then args else [args] } },
    // Override default container args on MariaDB Secondary container(s) (useful when using custom images)
    //
    // **Note:** This function appends passed data to existing values
    withArgsMixin(args): { secondary+: { args+: if std.isArray(v=args) then args else [args] } },
    // Mount Service Account token in pod
    //
    // Default: `false`
    withAutomountServiceAccountToken(automountServiceAccountToken): { secondary+: { automountServiceAccountToken: automountServiceAccountToken } },
    // Override default container command on MariaDB Secondary container(s) (useful when using custom images)
    withCommand(command): { secondary+: { command: if std.isArray(v=command) then command else [command] } },
    // Override default container command on MariaDB Secondary container(s) (useful when using custom images)
    //
    // **Note:** This function appends passed data to existing values
    withCommandMixin(command): { secondary+: { command+: if std.isArray(v=command) then command else [command] } },
    // [string] MariaDB Secondary configuration to be injected as ConfigMap
    //
    // Default: `"[mysqld]\nskip-name-resolve\nexplicit_defaults_for_timestamp\nbasedir=/opt/bitnami/mariadb\ndatadir=/bitnami/mariadb/da...`
    withConfiguration(configuration): { secondary+: { configuration: configuration } },
    withContainerPorts(containerPorts): { secondary+: { containerPorts: containerPorts } },
    // **Note:** This function merges passed data with existing values
    withContainerPortsMixin(containerPorts): { secondary+: { containerPorts+: containerPorts } },
    withContainerSecurityContext(containerSecurityContext): { secondary+: { containerSecurityContext: containerSecurityContext } },
    // **Note:** This function merges passed data with existing values
    withContainerSecurityContextMixin(containerSecurityContext): { secondary+: { containerSecurityContext+: containerSecurityContext } },
    // Override default liveness probe for MariaDB secondary containers
    withCustomLivenessProbe(customLivenessProbe): { secondary+: { customLivenessProbe: customLivenessProbe } },
    // Override default liveness probe for MariaDB secondary containers
    //
    // **Note:** This function merges passed data with existing values
    withCustomLivenessProbeMixin(customLivenessProbe): { secondary+: { customLivenessProbe+: customLivenessProbe } },
    // Override default readiness probe for MariaDB secondary containers
    withCustomReadinessProbe(customReadinessProbe): { secondary+: { customReadinessProbe: customReadinessProbe } },
    // Override default readiness probe for MariaDB secondary containers
    //
    // **Note:** This function merges passed data with existing values
    withCustomReadinessProbeMixin(customReadinessProbe): { secondary+: { customReadinessProbe+: customReadinessProbe } },
    // Override default startup probe for MariaDB secondary containers
    withCustomStartupProbe(customStartupProbe): { secondary+: { customStartupProbe: customStartupProbe } },
    // Override default startup probe for MariaDB secondary containers
    //
    // **Note:** This function merges passed data with existing values
    withCustomStartupProbeMixin(customStartupProbe): { secondary+: { customStartupProbe+: customStartupProbe } },
    // Whether information about services should be injected into pod's environment variable
    //
    // Default: `true`
    withEnableServiceLinks(enableServiceLinks): { secondary+: { enableServiceLinks: enableServiceLinks } },
    // Name of existing ConfigMap with MariaDB Secondary configuration.
    //
    // Default: `""`
    withExistingConfigmap(existingConfigmap): { secondary+: { existingConfigmap: existingConfigmap } },
    // Extra environment variables to be set on MariaDB secondary containers
    withExtraEnvVars(extraEnvVars): { secondary+: { extraEnvVars: if std.isArray(v=extraEnvVars) then extraEnvVars else [extraEnvVars] } },
    // Name of existing ConfigMap containing extra env vars for MariaDB secondary containers
    //
    // Default: `""`
    withExtraEnvVarsCM(extraEnvVarsCM): { secondary+: { extraEnvVarsCM: extraEnvVarsCM } },
    // Extra environment variables to be set on MariaDB secondary containers
    //
    // **Note:** This function appends passed data to existing values
    withExtraEnvVarsMixin(extraEnvVars): { secondary+: { extraEnvVars+: if std.isArray(v=extraEnvVars) then extraEnvVars else [extraEnvVars] } },
    // Name of existing Secret containing extra env vars for MariaDB secondary containers
    //
    // Default: `""`
    withExtraEnvVarsSecret(extraEnvVarsSecret): { secondary+: { extraEnvVarsSecret: extraEnvVarsSecret } },
    // MariaDB secondary additional command line flags
    //
    // Default: `""`
    withExtraFlags(extraFlags): { secondary+: { extraFlags: extraFlags } },
    // Optionally specify extra list of additional volumeMounts for the MariaDB secondary container(s)
    withExtraVolumeMounts(extraVolumeMounts): { secondary+: { extraVolumeMounts: if std.isArray(v=extraVolumeMounts) then extraVolumeMounts else [extraVolumeMounts] } },
    // Optionally specify extra list of additional volumeMounts for the MariaDB secondary container(s)
    //
    // **Note:** This function appends passed data to existing values
    withExtraVolumeMountsMixin(extraVolumeMounts): { secondary+: { extraVolumeMounts+: if std.isArray(v=extraVolumeMounts) then extraVolumeMounts else [extraVolumeMounts] } },
    // Optionally specify extra list of additional volumes to the MariaDB secondary pod(s)
    withExtraVolumes(extraVolumes): { secondary+: { extraVolumes: if std.isArray(v=extraVolumes) then extraVolumes else [extraVolumes] } },
    // Optionally specify extra list of additional volumes to the MariaDB secondary pod(s)
    //
    // **Note:** This function appends passed data to existing values
    withExtraVolumesMixin(extraVolumes): { secondary+: { extraVolumes+: if std.isArray(v=extraVolumes) then extraVolumes else [extraVolumes] } },
    withFips(fips): { secondary+: { fips: fips } },
    // **Note:** This function merges passed data with existing values
    withFipsMixin(fips): { secondary+: { fips+: fips } },
    // Add deployment host aliases
    withHostAliases(hostAliases): { secondary+: { hostAliases: if std.isArray(v=hostAliases) then hostAliases else [hostAliases] } },
    // Add deployment host aliases
    //
    // **Note:** This function appends passed data to existing values
    withHostAliasesMixin(hostAliases): { secondary+: { hostAliases+: if std.isArray(v=hostAliases) then hostAliases else [hostAliases] } },
    // Add additional init containers for the MariaDB secondary pod(s)
    withInitContainers(initContainers): { secondary+: { initContainers: if std.isArray(v=initContainers) then initContainers else [initContainers] } },
    // Add additional init containers for the MariaDB secondary pod(s)
    //
    // **Note:** This function appends passed data to existing values
    withInitContainersMixin(initContainers): { secondary+: { initContainers+: if std.isArray(v=initContainers) then initContainers else [initContainers] } },
    // for the MariaDB Secondary container(s) to automate configuration before or after startup
    withLifecycleHooks(lifecycleHooks): { secondary+: { lifecycleHooks: lifecycleHooks } },
    // for the MariaDB Secondary container(s) to automate configuration before or after startup
    //
    // **Note:** This function merges passed data with existing values
    withLifecycleHooksMixin(lifecycleHooks): { secondary+: { lifecycleHooks+: lifecycleHooks } },
    withLivenessProbe(livenessProbe): { secondary+: { livenessProbe: livenessProbe } },
    // **Note:** This function merges passed data with existing values
    withLivenessProbeMixin(livenessProbe): { secondary+: { livenessProbe+: livenessProbe } },
    // Name of the secondary database (eg secondary, slave, ...)
    //
    // Default: `"secondary"`
    withName(name): { secondary+: { name: name } },
    withNodeAffinityPreset(nodeAffinityPreset): { secondary+: { nodeAffinityPreset: nodeAffinityPreset } },
    // **Note:** This function merges passed data with existing values
    withNodeAffinityPresetMixin(nodeAffinityPreset): { secondary+: { nodeAffinityPreset+: nodeAffinityPreset } },
    // Node labels for MariaDB secondary pods assignment
    withNodeSelector(nodeSelector): { secondary+: { nodeSelector: nodeSelector } },
    // Node labels for MariaDB secondary pods assignment
    //
    // **Note:** This function merges passed data with existing values
    withNodeSelectorMixin(nodeSelector): { secondary+: { nodeSelector+: nodeSelector } },
    withPdb(pdb): { secondary+: { pdb: pdb } },
    // **Note:** This function merges passed data with existing values
    withPdbMixin(pdb): { secondary+: { pdb+: pdb } },
    withPersistence(persistence): { secondary+: { persistence: persistence } },
    // **Note:** This function merges passed data with existing values
    withPersistenceMixin(persistence): { secondary+: { persistence+: persistence } },
    // MariaDB secondary pod affinity preset. Ignored if `secondary.affinity` is set. Allowed values: `soft` or `hard`
    //
    // Default: `""`
    withPodAffinityPreset(podAffinityPreset): { secondary+: { podAffinityPreset: podAffinityPreset } },
    // Additional pod annotations for MariaDB secondary pods
    withPodAnnotations(podAnnotations): { secondary+: { podAnnotations: podAnnotations } },
    // Additional pod annotations for MariaDB secondary pods
    //
    // **Note:** This function merges passed data with existing values
    withPodAnnotationsMixin(podAnnotations): { secondary+: { podAnnotations+: podAnnotations } },
    // MariaDB secondary pod anti-affinity preset. Ignored if `secondary.affinity` is set. Allowed values: `soft` or `hard`
    //
    // Default: `"soft"`
    withPodAntiAffinityPreset(podAntiAffinityPreset): { secondary+: { podAntiAffinityPreset: podAntiAffinityPreset } },
    // Extra labels for MariaDB secondary pods
    withPodLabels(podLabels): { secondary+: { podLabels: podLabels } },
    // Extra labels for MariaDB secondary pods
    //
    // **Note:** This function merges passed data with existing values
    withPodLabelsMixin(podLabels): { secondary+: { podLabels+: podLabels } },
    // podManagementPolicy to manage scaling operation of MariaDB secondary pods
    //
    // Default: `""`
    withPodManagementPolicy(podManagementPolicy): { secondary+: { podManagementPolicy: podManagementPolicy } },
    withPodSecurityContext(podSecurityContext): { secondary+: { podSecurityContext: podSecurityContext } },
    // **Note:** This function merges passed data with existing values
    withPodSecurityContextMixin(podSecurityContext): { secondary+: { podSecurityContext+: podSecurityContext } },
    // Priority class for MariaDB secondary pods assignment
    //
    // Default: `""`
    withPriorityClassName(priorityClassName): { secondary+: { priorityClassName: priorityClassName } },
    withReadinessProbe(readinessProbe): { secondary+: { readinessProbe: readinessProbe } },
    // **Note:** This function merges passed data with existing values
    withReadinessProbeMixin(readinessProbe): { secondary+: { readinessProbe+: readinessProbe } },
    // Number of MariaDB secondary replicas
    //
    // Default: `1`
    withReplicaCount(replicaCount): { secondary+: { replicaCount: replicaCount } },
    // Set container requests and limits for different resources like CPU or memory (essential for production workloads)
    withResources(resources): { secondary+: { resources: resources } },
    // Set container requests and limits for different resources like CPU or memory (essential for production workloads)
    //
    // **Note:** This function merges passed data with existing values
    withResourcesMixin(resources): { secondary+: { resources+: resources } },
    // Set container resources according to one common preset (allowed values: none, nano, micro, small, medium, large, xlarge, 2xlarge). This is ignored if secondary.resources is set (secondary.resources is recommended for production).
    //
    // Default: `"small"`
    withResourcesPreset(resourcesPreset): { secondary+: { resourcesPreset: resourcesPreset } },
    // Maximum number of revisions that will be maintained in the StatefulSet
    //
    // Default: `10`
    withRevisionHistoryLimit(revisionHistoryLimit): { secondary+: { revisionHistoryLimit: revisionHistoryLimit } },
    // Runtime Class for MariaDB secondary pods
    //
    // Default: `""`
    withRuntimeClassName(runtimeClassName): { secondary+: { runtimeClassName: runtimeClassName } },
    // Name of the k8s scheduler (other than default)
    //
    // Default: `""`
    withSchedulerName(schedulerName): { secondary+: { schedulerName: schedulerName } },
    withService(service): { secondary+: { service: service } },
    // **Note:** This function merges passed data with existing values
    withServiceMixin(service): { secondary+: { service+: service } },
    // Add additional sidecar containers for the MariaDB secondary pod(s)
    withSidecars(sidecars): { secondary+: { sidecars: if std.isArray(v=sidecars) then sidecars else [sidecars] } },
    // Add additional sidecar containers for the MariaDB secondary pod(s)
    //
    // **Note:** This function appends passed data to existing values
    withSidecarsMixin(sidecars): { secondary+: { sidecars+: if std.isArray(v=sidecars) then sidecars else [sidecars] } },
    withStartupProbe(startupProbe): { secondary+: { startupProbe: startupProbe } },
    // **Note:** This function merges passed data with existing values
    withStartupProbeMixin(startupProbe): { secondary+: { startupProbe+: startupProbe } },
    // Override default builtin startup wait check options for MariaDB secondary containers
    withStartupWaitOptions(startupWaitOptions): { secondary+: { startupWaitOptions: startupWaitOptions } },
    // Override default builtin startup wait check options for MariaDB secondary containers
    //
    // **Note:** This function merges passed data with existing values
    withStartupWaitOptionsMixin(startupWaitOptions): { secondary+: { startupWaitOptions+: startupWaitOptions } },
    // In seconds, time the given to the MySQL secondary pod needs to terminate gracefully
    //
    // Default: `""`
    withTerminationGracePeriodSeconds(terminationGracePeriodSeconds): { secondary+: { terminationGracePeriodSeconds: terminationGracePeriodSeconds } },
    // Tolerations for MariaDB secondary pods assignment
    withTolerations(tolerations): { secondary+: { tolerations: if std.isArray(v=tolerations) then tolerations else [tolerations] } },
    // Tolerations for MariaDB secondary pods assignment
    //
    // **Note:** This function appends passed data to existing values
    withTolerationsMixin(tolerations): { secondary+: { tolerations+: if std.isArray(v=tolerations) then tolerations else [tolerations] } },
    // Topology Spread Constraints for MariaDB secondary pods assignment
    withTopologySpreadConstraints(topologySpreadConstraints): { secondary+: { topologySpreadConstraints: if std.isArray(v=topologySpreadConstraints) then topologySpreadConstraints else [topologySpreadConstraints] } },
    // Topology Spread Constraints for MariaDB secondary pods assignment
    //
    // **Note:** This function appends passed data to existing values
    withTopologySpreadConstraintsMixin(topologySpreadConstraints): { secondary+: { topologySpreadConstraints+: if std.isArray(v=topologySpreadConstraints) then topologySpreadConstraints else [topologySpreadConstraints] } },
    withUpdateStrategy(updateStrategy): { secondary+: { updateStrategy: updateStrategy } },
    // **Note:** This function merges passed data with existing values
    withUpdateStrategyMixin(updateStrategy): { secondary+: { updateStrategy+: updateStrategy } },
  },
  serviceAccount: {
    // Annotations for MariaDB Service Account
    withAnnotations(annotations): { serviceAccount+: { annotations: annotations } },
    // Annotations for MariaDB Service Account
    //
    // **Note:** This function merges passed data with existing values
    withAnnotationsMixin(annotations): { serviceAccount+: { annotations+: annotations } },
    // Automount service account token for the server service account
    //
    // Default: `false`
    withAutomountServiceAccountToken(automountServiceAccountToken): { serviceAccount+: { automountServiceAccountToken: automountServiceAccountToken } },
    // Enable the creation of a ServiceAccount for MariaDB pods
    //
    // Default: `true`
    withCreate(create): { serviceAccount+: { create: create } },
    // Name of the created ServiceAccount
    //
    // Default: `""`
    withName(name): { serviceAccount+: { name: name } },
  },
  serviceBindings: {
    // Create secret for service binding (Experimental)
    //
    // Default: `false`
    withEnabled(enabled): { serviceBindings+: { enabled: enabled } },
  },
  tde: {
    secretsStoreProvider: {
      vault: {
        // The URL of the HashiCorp Vault server (only for `vault` provider)
        //
        // Default: `""`
        withAddress(address): { tde+: { secretsStoreProvider+: { vault+: { address: address } } } },
        // The HashiCorp Vault auth mount path (only for `vault` provider)
        //
        // Default: `""`
        withAuthMountPath(authMountPath): { tde+: { secretsStoreProvider+: { vault+: { authMountPath: authMountPath } } } },
        // The HashiCorp Vault secret key for the 'encrypted keyfile' (only for `vault` provider)
        //
        // Default: `""`
        withEncryptedKeySecretKey(encryptedKeySecretKey): { tde+: { secretsStoreProvider+: { vault+: { encryptedKeySecretKey: encryptedKeySecretKey } } } },
        // The HashiCorp Vault secret path for the 'encrypted keyfile' (only for `vault` provider)
        //
        // Default: `""`
        withEncryptedKeySecretPath(encryptedKeySecretPath): { tde+: { secretsStoreProvider+: { vault+: { encryptedKeySecretPath: encryptedKeySecretPath } } } },
        // The HashiCorp Vault secret key for the 'random keyfile' (only for `vault` provider)
        //
        // Default: `""`
        withRandomKeySecretKey(randomKeySecretKey): { tde+: { secretsStoreProvider+: { vault+: { randomKeySecretKey: randomKeySecretKey } } } },
        // The HashiCorp Vault secret path for the 'random keyfile' (only for `vault` provider)
        //
        // Default: `""`
        withRandomKeySecretPath(randomKeySecretPath): { tde+: { secretsStoreProvider+: { vault+: { randomKeySecretPath: randomKeySecretPath } } } },
        // The name of the HashiCorp Vault role used for accessing the key files (only for `vault` provider)
        //
        // Default: `""`
        withRoleName(roleName): { tde+: { secretsStoreProvider+: { vault+: { roleName: roleName } } } },
      },
      // Enable use of secrets store provider for Transparent Data Encryption key files
      //
      // Default: `false`
      withEnabled(enabled): { tde+: { secretsStoreProvider+: { enabled: enabled } } },
      // Type of provider used in secrets store provider class (allowed values: vault)
      //
      // Default: `"vault"`
      withProvider(provider): { tde+: { secretsStoreProvider+: { provider: provider } } },
      withVault(vault): { tde+: { secretsStoreProvider+: { vault: vault } } },
      // **Note:** This function merges passed data with existing values
      withVaultMixin(vault): { tde+: { secretsStoreProvider+: { vault+: vault } } },
    },
    // Enables automatic encryption of all Aria tablespaces (allowed values: ON, OFF | default: ON)
    //
    // Default: `"ON"`
    withAriaEncryptTables(ariaEncryptTables): { tde+: { ariaEncryptTables: ariaEncryptTables } },
    // Enable Transparent Data Encryption using the File Key Management Encryption Plugin for MariaDB
    //
    // Default: `false`
    withEnabled(enabled): { tde+: { enabled: enabled } },
    // Enables encrypting binary logs including relay logs (allowed values: ON, OFF | default: ON)
    //
    // Default: `"ON"`
    withEncryptBINLOG(encryptBINLOG): { tde+: { encryptBINLOG: encryptBINLOG } },
    // Enables automatic encryption of all internal on-disk temporary tables that are created during query execution (allowed values: ON, OFF | default: ON)
    //
    // Default: `"ON"`
    withEncryptTmpDiskTables(encryptTmpDiskTables): { tde+: { encryptTmpDiskTables: encryptTmpDiskTables } },
    // Enables automatic encryption of temporary files, such as those created for filesort operations, binary log file caches, etc. (allowed values: ON, OFF | default: ON)
    //
    // Default: `"ON"`
    withEncryptTmpTiles(encryptTmpTiles): { tde+: { encryptTmpTiles: encryptTmpTiles } },
    // File name of the 'encrypted keyfile' when it is different from the default (keyfile.enc), is also used for key name in the existingSecret
    //
    // Default: `"keyfile.enc"`
    withEncryptedKeyFilename(encryptedKeyFilename): { tde+: { encryptedKeyFilename: encryptedKeyFilename } },
    // Existing secret that contains Transparent Data Encryption key files used when secretsStoreProvider is not enabled
    //
    // Default: `""`
    withExistingSecret(existingSecret): { tde+: { existingSecret: existingSecret } },
    // Encryption algorithm used for encrypting data (allowed values: AES_CTR, AES_CBC | default: AES_CTR)
    //
    // Default: `"AES_CTR"`
    withFileKeyManagementEncryptionAlgorithm(fileKeyManagementEncryptionAlgorithm): { tde+: { fileKeyManagementEncryptionAlgorithm: fileKeyManagementEncryptionAlgorithm } },
    // Enables encryption of the InnoDB redo log (allowed values: ON, OFF | default: ON)
    //
    // Default: `"ON"`
    withInnodbEncryptLog(innodbEncryptLog): { tde+: { innodbEncryptLog: innodbEncryptLog } },
    // Enables automatic encryption of all InnoDB tablespaces (allowed values: FORCE, ON, OFF | default: FORCE)
    //
    // Default: `"FORCE"`
    withInnodbEncryptTables(innodbEncryptTables): { tde+: { innodbEncryptTables: innodbEncryptTables } },
    // Enables automatic encryption of the InnoDB temporary tablespace (allowed values: ON, OFF | default: ON)
    //
    // Default: `"ON"`
    withInnodbEncryptTemporaryTables(innodbEncryptTemporaryTables): { tde+: { innodbEncryptTemporaryTables: innodbEncryptTemporaryTables } },
    // Number of threads to use for encryption (default: 4)
    //
    // Default: `4`
    withInnodbEncryptionThreads(innodbEncryptionThreads): { tde+: { innodbEncryptionThreads: innodbEncryptionThreads } },
    // File name of the 'random keyfile' when it is different from the default (keyfile.key), is also used for key name in the existingSecret
    //
    // Default: `"keyfile.key"`
    withRandomKeyFilename(randomKeyFilename): { tde+: { randomKeyFilename: randomKeyFilename } },
    withSecretsStoreProvider(secretsStoreProvider): { tde+: { secretsStoreProvider: secretsStoreProvider } },
    // **Note:** This function merges passed data with existing values
    withSecretsStoreProviderMixin(secretsStoreProvider): { tde+: { secretsStoreProvider+: secretsStoreProvider } },
  },
  tls: {
    autoGenerated: {
      certManager: {
        // Duration for the certificates (only for `cert-manager` engine)
        //
        // Default: `"2160h"`
        withDuration(duration): { tls+: { autoGenerated+: { certManager+: { duration: duration } } } },
        // The name of an existing Issuer to use for generating the certificates (only for `cert-manager` engine)
        //
        // Default: `""`
        withExistingIssuer(existingIssuer): { tls+: { autoGenerated+: { certManager+: { existingIssuer: existingIssuer } } } },
        // Existing Issuer kind, defaults to Issuer (only for `cert-manager` engine)
        //
        // Default: `""`
        withExistingIssuerKind(existingIssuerKind): { tls+: { autoGenerated+: { certManager+: { existingIssuerKind: existingIssuerKind } } } },
        // Key algorithm for the certificates (only for `cert-manager` engine)
        //
        // Default: `"RSA"`
        withKeyAlgorithm(keyAlgorithm): { tls+: { autoGenerated+: { certManager+: { keyAlgorithm: keyAlgorithm } } } },
        // Key size for the certificates (only for `cert-manager` engine)
        //
        // Default: `2048`
        withKeySize(keySize): { tls+: { autoGenerated+: { certManager+: { keySize: keySize } } } },
        // Renewal period for the certificates (only for `cert-manager` engine)
        //
        // Default: `"360h"`
        withRenewBefore(renewBefore): { tls+: { autoGenerated+: { certManager+: { renewBefore: renewBefore } } } },
      },
      // Transforms each element using the function f.
      mapExtraSANs(f): { tls+: { autoGenerated+: { extraSANs: std.map(f, super.extraSANs) } } },
      withCertManager(certManager): { tls+: { autoGenerated+: { certManager: certManager } } },
      // **Note:** This function merges passed data with existing values
      withCertManagerMixin(certManager): { tls+: { autoGenerated+: { certManager+: certManager } } },
      // Enable automatic generation of TLS certificates
      //
      // Default: `true`
      withEnabled(enabled): { tls+: { autoGenerated+: { enabled: enabled } } },
      // Mechanism to generate the certificates (allowed values: helm, cert-manager)
      //
      // Default: `"helm"`
      withEngine(engine): { tls+: { autoGenerated+: { engine: engine } } },
      // Extra Subject Alternative Names (SANs) for generated certificates
      withExtraSANs(extraSANs): { tls+: { autoGenerated+: { extraSANs: if std.isArray(v=extraSANs) then extraSANs else [extraSANs] } } },
      // Extra Subject Alternative Names (SANs) for generated certificates
      //
      // **Note:** This function appends passed data to existing values
      withExtraSANsMixin(extraSANs): { tls+: { autoGenerated+: { extraSANs+: if std.isArray(v=extraSANs) then extraSANs else [extraSANs] } } },
      // Add loopback SANs (localhost and 127.0.0.1) to generated certificates
      //
      // Default: `false`
      withLoopback(loopback): { tls+: { autoGenerated+: { loopback: loopback } } },
    },
    withAutoGenerated(autoGenerated): { tls+: { autoGenerated: autoGenerated } },
    // **Note:** This function merges passed data with existing values
    withAutoGeneratedMixin(autoGenerated): { tls+: { autoGenerated+: autoGenerated } },
    // CA certificate for TLS. Ignored if `tls.existingSecret` is set
    //
    // Default: `""`
    withCa(ca): { tls+: { ca: ca } },
    // TLS certificate for MariaDB. Ignored if `tls.existingSecret` is set
    //
    // Default: `""`
    withCert(cert): { tls+: { cert: cert } },
    // The secret key from the existingSecret if 'ca' key different from the default (tls.crt)
    //
    // Default: `""`
    withCertCAFilename(certCAFilename): { tls+: { certCAFilename: certCAFilename } },
    // The secret key from the existingSecret if 'cert' key different from the default (tls.crt)
    //
    // Default: `"tls.crt"`
    withCertFilename(certFilename): { tls+: { certFilename: certFilename } },
    // The secret key from the existingSecret if 'key' key different from the default (tls.key)
    //
    // Default: `"tls.key"`
    withCertKeyFilename(certKeyFilename): { tls+: { certKeyFilename: certKeyFilename } },
    // Enable TLS in MariaDB
    //
    // Default: `false`
    withEnabled(enabled): { tls+: { enabled: enabled } },
    // Existing secret that contains TLS certificates
    //
    // Default: `""`
    withExistingSecret(existingSecret): { tls+: { existingSecret: existingSecret } },
    // TLS key for MariaDB. Ignored if `tls.existingSecret` is set
    //
    // Default: `""`
    withKey(key): { tls+: { key: key } },
  },
  volumePermissions: {
    fips: {
      // Configure OpenSSL FIPS mode: '', 'restricted', 'relaxed', 'off'. If empty (""), 'global.defaultFips' would be used
      //
      // Default: `""`
      withOpenssl(openssl): { volumePermissions+: { fips+: { openssl: openssl } } },
    },
    image: {
      // Transforms each element using the function f.
      mapPullSecrets(f): { volumePermissions+: { image+: { pullSecrets: std.map(f, super.pullSecrets) } } },
      // Init container volume-permissions image digest in the way sha256:aa.... Please note this parameter, if set, will override the tag
      //
      // Default: `""`
      withDigest(digest): { volumePermissions+: { image+: { digest: digest } } },
      // Init container volume-permissions image pull policy
      //
      // Default: `"IfNotPresent"`
      withPullPolicy(pullPolicy): { volumePermissions+: { image+: { pullPolicy: pullPolicy } } },
      // Specify docker-registry secret names as an array
      withPullSecrets(pullSecrets): { volumePermissions+: { image+: { pullSecrets: if std.isArray(v=pullSecrets) then pullSecrets else [pullSecrets] } } },
      // Specify docker-registry secret names as an array
      //
      // **Note:** This function appends passed data to existing values
      withPullSecretsMixin(pullSecrets): { volumePermissions+: { image+: { pullSecrets+: if std.isArray(v=pullSecrets) then pullSecrets else [pullSecrets] } } },
      // [default: REGISTRY_NAME] Init container volume-permissions image registry
      //
      // Default: `"registry-1.docker.io"`
      withRegistry(registry): { volumePermissions+: { image+: { registry: registry } } },
      // [default: REPOSITORY_NAME/os-shell] Init container volume-permissions image repository
      //
      // Default: `"bitnami/os-shell"`
      withRepository(repository): { volumePermissions+: { image+: { repository: repository } } },
      // Default: `"latest"`
      withTag(tag): { volumePermissions+: { image+: { tag: tag } } },
    },
    // Enable init container that changes the owner and group of the persistent volume(s) mountpoint to `runAsUser:fsGroup`
    //
    // Default: `false`
    withEnabled(enabled): { volumePermissions+: { enabled: enabled } },
    withFips(fips): { volumePermissions+: { fips: fips } },
    // **Note:** This function merges passed data with existing values
    withFipsMixin(fips): { volumePermissions+: { fips+: fips } },
    withImage(image): { volumePermissions+: { image: image } },
    // **Note:** This function merges passed data with existing values
    withImageMixin(image): { volumePermissions+: { image+: image } },
    // Set container requests and limits for different resources like CPU or memory (essential for production workloads)
    withResources(resources): { volumePermissions+: { resources: resources } },
    // Set container requests and limits for different resources like CPU or memory (essential for production workloads)
    //
    // **Note:** This function merges passed data with existing values
    withResourcesMixin(resources): { volumePermissions+: { resources+: resources } },
    // Set container resources according to one common preset (allowed values: none, nano, micro, small, medium, large, xlarge, 2xlarge). This is ignored if volumePermissions.resources is set (volumePermissions.resources is recommended for production).
    //
    // Default: `"nano"`
    withResourcesPreset(resourcesPreset): { volumePermissions+: { resourcesPreset: resourcesPreset } },
  },
  // MariaDB architecture (`standalone` or `replication`)
  //
  // Default: `"standalone"`
  withArchitecture(architecture): { architecture: architecture },
  withAuth(auth): { auth: auth },
  // **Note:** This function merges passed data with existing values
  withAuthMixin(auth): { auth+: auth },
  // Default Kubernetes cluster domain
  //
  // Default: `"cluster.local"`
  withClusterDomain(clusterDomain): { clusterDomain: clusterDomain },
  // Values of the `common` subchart.
  withCommon(common): { common: common },
  // Common annotations to add to all MariaDB resources (sub-charts are not considered)
  withCommonAnnotations(commonAnnotations): { commonAnnotations: commonAnnotations },
  // Common annotations to add to all MariaDB resources (sub-charts are not considered)
  //
  // **Note:** This function merges passed data with existing values
  withCommonAnnotationsMixin(commonAnnotations): { commonAnnotations+: commonAnnotations },
  // Common labels to add to all MariaDB resources (sub-charts are not considered)
  withCommonLabels(commonLabels): { commonLabels: commonLabels },
  // Common labels to add to all MariaDB resources (sub-charts are not considered)
  //
  // **Note:** This function merges passed data with existing values
  withCommonLabelsMixin(commonLabels): { commonLabels+: commonLabels },
  // Values of the `common` subchart.
  //
  // **Note:** This function merges passed data with existing values
  withCommonMixin(common): { common+: common },
  withDiagnosticMode(diagnosticMode): { diagnosticMode: diagnosticMode },
  // **Note:** This function merges passed data with existing values
  withDiagnosticModeMixin(diagnosticMode): { diagnosticMode+: diagnosticMode },
  // Array of extra objects to deploy with the release (evaluated as a template)
  withExtraDeploy(extraDeploy): { extraDeploy: if std.isArray(v=extraDeploy) then extraDeploy else [extraDeploy] },
  // Array of extra objects to deploy with the release (evaluated as a template)
  //
  // **Note:** This function appends passed data to existing values
  withExtraDeployMixin(extraDeploy): { extraDeploy+: if std.isArray(v=extraDeploy) then extraDeploy else [extraDeploy] },
  // String to fully override mariadb.fullname
  //
  // Default: `""`
  withFullnameOverride(fullnameOverride): { fullnameOverride: fullnameOverride },
  withGlobal(global): { global: global },
  // **Note:** This function merges passed data with existing values
  withGlobalMixin(global): { global+: global },
  withImage(image): { image: image },
  // **Note:** This function merges passed data with existing values
  withImageMixin(image): { image+: image },
  // Dictionary of initdb scripts
  withInitdbScripts(initdbScripts): { initdbScripts: initdbScripts },
  // ConfigMap with the initdb scripts (Note: Overrides `initdbScripts`)
  //
  // Default: `""`
  withInitdbScriptsConfigMap(initdbScriptsConfigMap): { initdbScriptsConfigMap: initdbScriptsConfigMap },
  // Dictionary of initdb scripts
  //
  // **Note:** This function merges passed data with existing values
  withInitdbScriptsMixin(initdbScripts): { initdbScripts+: initdbScripts },
  // Force target Kubernetes version (using Helm capabilities if not set)
  //
  // Default: `""`
  withKubeVersion(kubeVersion): { kubeVersion: kubeVersion },
  withMetrics(metrics): { metrics: metrics },
  // **Note:** This function merges passed data with existing values
  withMetricsMixin(metrics): { metrics+: metrics },
  // String to partially override mariadb.fullname
  //
  // Default: `""`
  withNameOverride(nameOverride): { nameOverride: nameOverride },
  withNetworkPolicy(networkPolicy): { networkPolicy: networkPolicy },
  // **Note:** This function merges passed data with existing values
  withNetworkPolicyMixin(networkPolicy): { networkPolicy+: networkPolicy },
  withPasswordUpdateJob(passwordUpdateJob): { passwordUpdateJob: passwordUpdateJob },
  // **Note:** This function merges passed data with existing values
  withPasswordUpdateJobMixin(passwordUpdateJob): { passwordUpdateJob+: passwordUpdateJob },
  withPrimary(primary): { primary: primary },
  // **Note:** This function merges passed data with existing values
  withPrimaryMixin(primary): { primary+: primary },
  withRbac(rbac): { rbac: rbac },
  // **Note:** This function merges passed data with existing values
  withRbacMixin(rbac): { rbac+: rbac },
  // Name of the Runtime Class for all MariaDB pods
  //
  // Default: `""`
  withRuntimeClassName(runtimeClassName): { runtimeClassName: runtimeClassName },
  // Name of the scheduler (other than default) to dispatch pods
  //
  // Default: `""`
  withSchedulerName(schedulerName): { schedulerName: schedulerName },
  withSecondary(secondary): { secondary: secondary },
  // **Note:** This function merges passed data with existing values
  withSecondaryMixin(secondary): { secondary+: secondary },
  withServiceAccount(serviceAccount): { serviceAccount: serviceAccount },
  // **Note:** This function merges passed data with existing values
  withServiceAccountMixin(serviceAccount): { serviceAccount+: serviceAccount },
  withServiceBindings(serviceBindings): { serviceBindings: serviceBindings },
  // **Note:** This function merges passed data with existing values
  withServiceBindingsMixin(serviceBindings): { serviceBindings+: serviceBindings },
  withTde(tde): { tde: tde },
  // **Note:** This function merges passed data with existing values
  withTdeMixin(tde): { tde+: tde },
  withTls(tls): { tls: tls },
  // **Note:** This function merges passed data with existing values
  withTlsMixin(tls): { tls+: tls },
  withVolumePermissions(volumePermissions): { volumePermissions: volumePermissions },
  // **Note:** This function merges passed data with existing values
  withVolumePermissionsMixin(volumePermissions): { volumePermissions+: volumePermissions },
}
