{ unstable }: final: prev: {
  vivaldi = prev.vivaldi.override {
    proprietaryCodecs = true;
    enableWidevine = true;

    inherit (unstable) vivaldi-ffmpeg-codecs;
    inherit (final) widevine-cdm;
  };
}
