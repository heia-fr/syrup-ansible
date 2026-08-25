[arg('tag', long)]
[arg('host', long)]
play target tag="" host="":
    #!/usr/bin/env python
    import subprocess
    target = "{{ target }}"
    tag = "{{ tag }}"
    host = "{{ host }}"
    cmd = f"echo ansible-playbook {target}"
    if tag:
        cmd += f" --tags {tag}"
    if host:
        cmd += f" --limit {host}"
    print(f"Running: {cmd}")
    subprocess.run(cmd, shell=True, check=True)

reboot target:
    ansible :{{ target }} -m ansible.builtin.reboot -b 