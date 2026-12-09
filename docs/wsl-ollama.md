# Ollama on Windows, tools in WSL

In this setup Ollama runs as the normal Windows app (it gets direct access to the GPU
driver), VS Code runs on Windows connected to WSL Ubuntu, and Cline runs inside WSL.

```
Windows host                          WSL2 (Ubuntu 24.04)
┌──────────────────────────┐          ┌──────────────────────────┐
│ Ollama  :11434  (GPU)    │◄─────────│ Cline (VS Code server)   │
│ VS Code UI               │          │ your code, terminals     │
│ Continue (UI extension)  │          └──────────────────────────┘
└──────────────────────────┘
```

For WSL to reach Windows' `localhost:11434`, enable mirrored networking in
`%USERPROFILE%\.wslconfig`:

```ini
[wsl2]
networkingMode=mirrored
```

Then run `wsl --shutdown` from Windows and reopen the WSL terminal. Check it from WSL:

```bash
curl http://localhost:11434/api/version
```

Without mirrored mode, use the Windows host IP from WSL instead of `localhost`, and set
`OLLAMA_HOST=0.0.0.0` on Windows (this exposes Ollama to your network; firewall it).

**Where Continue reads its config.** Continue installs as a Windows-side extension, so it reads
`%USERPROFILE%\.continue\config.yaml`, not `~/.continue/config.yaml` in WSL. Keep a single
copy on Windows and link the WSL path to it:

```bash
ln -sf /mnt/c/Users/<you>/.continue/config.yaml ~/.continue/config.yaml
```

**Do not install a second Ollama inside WSL.** It would download another copy of every model
(~25 GB here) and compete with the Windows instance for the same GPU.
