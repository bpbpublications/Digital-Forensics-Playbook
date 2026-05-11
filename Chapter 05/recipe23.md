# recipe23.md

## Syslog Configuration File


```
########################
# Sources
########################
# This is the default behavior of sysklogd package
# Logs may come from unix stream, but not from another machine.
#
source s_src {
       system();
       internal();
};

source s_external {
        udp(ip(0.0.0.0) port(514));
};

destination d_external {
        file ("/var/log/remote.log");
};

log {
        source(s_external);
        destination(d_external);
};
```

