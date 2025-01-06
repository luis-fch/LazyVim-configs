# LazyVim Plugins Configuration

<!--toc:start-->
- [LazyVim Plugins Configuration](#lazyvim-plugins-configuration)
  - [LazyVim File Structure](#lazyvim-file-structure)
  - [config](#config)
  - [plugins](#plugins)
<!--toc:end-->

A repository to maintain and store all the custom configuration I made to my LazyVim.

## LazyVim File Structure

The files in this repo correspond to the ones you will find in the `config`
and `plugins` folders of you usual LazyVim installation.

```md
~/.config/nvim
├── lua
│   ├── config
│   │   ├── autocmds.lua
│   │   ├── keymaps.lua
│   │   ├── lazy.lua
│   │   └── options.lua
│   └── plugins
│       ├── spec1.lua
│       ├── **
│       └── spec2.lua
└── init.lua
```

## config

The changes made can be found in the `config` folder.

## plugins

Custom changes to specific LazyVim plugins and the manually installed ones
can be found in the `plugins` folder.
