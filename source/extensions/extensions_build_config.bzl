# See bazel/README.md for details on how this system works.
EXTENSIONS = {
    #
    # Access loggers
    #

    "envoy.access_loggers.file":                        "//source/extensions/access_loggers/file:config",
    "envoy.access_loggers.stdout":                      "//source/extensions/access_loggers/stream:config",
    "envoy.access_loggers.stderr":                      "//source/extensions/access_loggers/stream:config",

    #
    # Clusters
    #

    "envoy.clusters.static":                            "//source/extensions/clusters/static:static_cluster_lib",
    "envoy.clusters.dns":                               "//source/extensions/clusters/dns:dns_cluster_lib",
    "envoy.clusters.strict_dns":                        "//source/extensions/clusters/strict_dns:strict_dns_cluster_lib",

    #
    # Compression
    #


    #
    # Config validators
    #


    #
    # gRPC Credentials Plugins
    #


    #
    # WASM
    #


    #
    # Reverse Connection
    #


    #
    # Health checkers
    #


    #
    # Health check event sinks
    #


    #
    # Input Matchers
    #


    #
    # Network Matchers
    #

    # Ideally these would be split up. We'll do so if anyone cares.

    #
    # Generic Inputs
    #


    #
    # CEL Matching Input
    #

    #
    # Dynamic Metadata Matching Input
    #

    #
    # Transport Socket Matching Inputs
    #

    #
    # Matching actions
    #


    #
    # StringMatchers
    #

    #
    # HTTP filters
    #

    # Disabled by default. kill_request is not built into most prebuilt images.
    # For instructions for building with disabled-by-default filters enabled, see
    # https://github.com/envoyproxy/envoy/blob/main/bazel/README.md#enabling-and-disabling-extensions

    #
    # Listener filters
    #

    # NOTE: The original_dst filter is implicitly loaded if original_dst functionality is
    #       configured on the listener. Do not remove it in that case or configs will fail to load.
    # NOTE: The proxy_protocol filter is implicitly loaded if proxy_protocol functionality is
    #       configured on the listener. Do not remove it in that case or configs will fail to load.

    #
    # Network filters
    #

    "envoy.filters.network.tcp_proxy":                            "//source/extensions/filters/network/tcp_proxy:config",

    #
    # UDP filters
    #


    #
    # UDP Session filters
    #


    #
    # Resource monitors
    #


    #
    # Stat sinks
    #


    #
    # Thrift filters
    #


    #
    # Tracers
    #


    #
    # OpenTelemetry Resource Detectors
    #


    #
    # OpenTelemetry tracer samplers
    #


    #
    # Transport sockets
    #

    "envoy.transport_sockets.raw_buffer":               "//source/extensions/transport_sockets/raw_buffer:config",

    #
    # Retry host predicates
    #


    #
    # Retry priorities
    #


    #
    # CacheFilter plugins
    #

    #
    # Internal redirect predicates
    #


    #
    # Http Upstreams (excepting envoy.upstreams.http.generic which is hard-coded into the build so not registered here)
    #


    #
    # Watchdog actions
    #


    #
    # WebAssembly runtimes
    #


    #
    # Rate limit descriptors
    #


    #
    # Rate limit response consumers
    #


    #
    # IO socket
    #


    #
    # TLS peer certification validators
    #


    #
    # TLS handshakers
    #


    #
    # HTTP header formatters
    #


    #
    # Original IP detection
    #


    #
    # Stateful session
    #


    #
    # Custom response policies
    #


    #
    # External Processing Request Modifiers
    #

    #
    # External Processing Response Processors
    #

    #
    # AI filters
    #

    #
    # AI Protocol Manager External Buffer
    #

    #
    # Injected credentials
    #


    #
    # QUIC extensions
    #


    #
    # UDP packet writers
    #

    #
    # Formatter
    #


    #
    # Key value store
    #


    #
    # RBAC matchers
    #


    #
    # RBAC principals
    #

    "envoy.rbac.principals.mtls_authenticated":        "//source/extensions/filters/common/rbac/principals/mtls_authenticated:config",

    #
    # DNS Resolver
    #

    # c-ares DNS resolver extension is recommended to be enabled to maintain the legacy DNS resolving behavior.
    # apple DNS resolver extension is only needed in MacOS build plus one want to use apple library for DNS resolving.
    "envoy.network.dns_resolver.apple":                "//source/extensions/network/dns_resolver/apple:config",
    # getaddrinfo DNS resolver extension can be used when the system resolver is desired (e.g., Android)
    # Hickory DNS resolver extension uses a Rust-based DNS library with support for DoT, DoH, and `DNSSEC`.

    #
    # Socket interfaces
    #


    #
    # Address Resolvers
    #


    #
    # Custom matchers
    #


    #
    # Header Validators
    #


    #
    # Path Pattern Match and Path Pattern Rewrite
    #
    #
    # Early Data option
    #


    #
    # Load balancing policies for upstream
    #
    "envoy.load_balancing_policies.round_robin":       "//source/extensions/load_balancing_policies/round_robin:config",

    #
    # HTTP Early Header Mutation
    #

    #
    # Config Subscription
    #

    #
    # Content Parsers
    #

    #
    # Geolocation Provider
    #

    #
    # Cluster specifier plugin
    #

    #
    # Route specifier
    #

    #
    # Extensions for generic proxy
    #
    "envoy.filters.generic.router":                             "//source/extensions/filters/network/generic_proxy/router:config",

    # Dynamic modules

    # Certificate selectors

    # Certificate mappers

    # Local address selectors

    #
    # Queue policy
    #
}

# These can be changed to ["//visibility:public"], for  downstream builds which
# need to directly reference Envoy extensions.
EXTENSION_CONFIG_VISIBILITY = ["@envoy//:extension_config", "@envoy//:contrib_library", "@envoy//:mobile_library"]
EXTENSION_PACKAGE_VISIBILITY = ["@envoy//:extension_library", "@envoy//:contrib_library", "@envoy//:mobile_library"]
CONTRIB_EXTENSION_PACKAGE_VISIBILITY = ["@envoy//:contrib_library"]
MOBILE_PACKAGE_VISIBILITY = ["@envoy//:mobile_library"]

# Set this variable to true to disable alwayslink for envoy_cc_library.
# TODO(alyssawilk) audit uses of this in source/ and migrate all libraries to extensions.
LEGACY_ALWAYSLINK = 1
