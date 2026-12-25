_: {
  services.resolved = {
    enable = true;
    settings.Resolve = {
      DNSOverTLS = "true";
      Domains = [ "~." ];
    };
  };
}
