{
  flake.modules.nixos.hardening = {
    boot.kernel.sysctl = {
      "fs.protected_fifos" = 2;
      "fs.protected_hardlinks" = 1;
      "fs.protected_regular" = 2;
      "fs.protected_symlinks" = 1;
      "fs.suid_dumpable" = 0;

      "kernel.dmesg_restrict" = 1;
      "kernel.kptr_restrict" = 2;
      "kernel.perf_event_paranoid" = 2;
      "kernel.randomize_va_space" = 2;
      "kernel.unprivileged_bpf_disabled" = 2;
      "kernel.yama.ptrace_scope" = 1;
    };
  };
}
