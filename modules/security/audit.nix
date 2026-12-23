{
  flake.modules.nixos.audit = {
    security.audit = {
      enable = true;

      rules = [
        "-a always,exit -F arch=b64 -F path=/etc/group -F perm=wa -k identity"
        "-a always,exit -F arch=b64 -F path=/etc/gshadow -F perm=wa -k identity"
        "-a always,exit -F arch=b64 -F path=/etc/passwd -F perm=wa -k identity"
        "-a always,exit -F arch=b64 -F path=/etc/shadow -F perm=wa -k identity"
        "-a always,exit -F arch=b64 -S init_module,finit_module,delete_module -k kernel-modules"
      ];
    };

    security.auditd = {
      enable = true;

      settings = {
        max_log_file = 50;
        max_log_file_action = "rotate";
        num_logs = 5;
      };
    };
  };
}
