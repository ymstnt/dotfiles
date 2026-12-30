{ ... }:

# Remove this overlay when https://github.com/zellij-org/zellij/pull/6096 is merged, and the version reaches unstable
(final: prev: {
  zellij-unwrapped = prev.zellij-unwrapped.overrideAttrs (o: {
    doCheck = false;
    patches = (o.patches or [ ]) ++ [
      (prev.fetchpatch {
        name = "fix-zellij-resurrect-session-bug.patch";
        url = "https://github.com/zellij-org/zellij/commit/b1fb17e9167261fea1e0f2227b34e0cd79a21b6a.patch?full_index=1";
        hash = "sha256-D/sdcnHQFsl33hQ1j1+02CGZRBZhuLCk/RA/DVYcfC0=";
      })
    ];
  });
})
