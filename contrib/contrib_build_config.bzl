# See bazel/README.md for details on how this system works.
CONTRIB_EXTENSIONS = {
    #
    # Compression
    #


    #
    # HTTP filters
    #

    #
    # Network filters
    #

    "envoy.filters.network.kafka_broker":                       "//contrib/kafka/filters/network/source/broker:config_lib",
    "envoy.filters.network.kafka_mesh":                         "//contrib/kafka/filters/network/source/mesh:config_lib",

    #
    # Transport sockets
    #


    #
    # Upstreams
    #


    #
    # Listener filters
    #


    #
    # Sip proxy
    #


    #
    # Stat sinks
    #

    "envoy.stat_sinks.kafka":                            "//contrib/kafka/stat_sinks/source:config_lib",

    #
    # Tap sinks
    #

    "envoy.tap_sinks.udp_sink":                          "//contrib/tap_sinks/udp_sink/source:config",

    #
    # Private key providers
    #


    #
    # Socket interface extensions
    #


    #
    # Input matchers
    #


    #
    # Regex engines
    #


    #
    # Extensions for generic proxy
    #
    "envoy.generic_proxy.codecs.kafka":                         "//contrib/generic_proxy/filters/network/source/codecs/kafka:config",

    #
    # Load balancing policies
    #

    #
    # xDS delegates
    #


    #
    # cluster specifier plugin
    #


    #
    # http tcp bridge plugin
    #


    #
    # Reverse tunnel reporters
    #

}
