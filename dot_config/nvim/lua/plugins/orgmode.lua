return {
  {
    "folke/snacks.nvim",
    keys = {
      { "<leader>n", false },
      {
        "<leader>on",
        function()
          if Snacks.config.picker and Snacks.config.picker.enabled then
            Snacks.picker.notifications()
          else
            Snacks.notifier.show_history()
          end
        end,
        desc = "Notification History",
      },
    },
  },

  {
    "nvim-orgmode/orgmode",
    event = "VeryLazy",
    dependencies = {
      "nvim-orgmode/org-bullets.nvim",
      "danilshvalov/org-modern.nvim",
    },
    keys = {
      {
        "<leader>no",
        function()
          Snacks.picker.files({ cwd = "~/org" })
        end,
        desc = "Org files",
      },
      {
        "<leader>nt",
        function()
          require("orgmode.api.agenda").todos({ org_agenda_files = { "~/org/todo.org" } })
        end,
        desc = "Personal TODOs",
      },
      {
        "<leader>nw",
        function()
          require("orgmode.api.agenda").todos({ org_agenda_files = { "~/org/work.org" } })
        end,
        desc = "Work TODOs",
      },
      {
        "<leader>nn",
        function()
          require("orgmode").action("capture.open_template_by_shortcut", "n")
        end,
        desc = "New note",
      },
      {
        "<leader>nf",
        function()
          require("org-roam").api.find_node()
        end,
        desc = "Find note",
      },
      {
        "<leader>ni",
        function()
          require("org-roam").api.insert_node()
        end,
        desc = "Insert node",
      },
    },
    config = function(_, opts)
      require("orgmode").setup(opts)
      require("org-bullets").setup()
    end,
    opts = {
      org_agenda_files = { "~/org/**/*" },
      org_default_notes_file = "~/org/notes.org",
      org_hide_emphasis_markers = true,
      org_todo_keywords = {
        { "TODO(t)", "PROJ(p)", "LOOP(r)", "STRT(s)", "WAIT(w)", "HOLD(h)", "IDEA(i)", "|", "DONE(d)", "KILL(k)" },
      },
      org_log_done = "time",
      org_tags_exclude_from_inheritance = { "crypt" },
      org_capture_templates = {
        t = { description = "Personal todo", template = "* TODO %?\n%a", target = "~/org/todo.org" },
        n = { description = "Personal notes", template = "* %u %?\n%a", target = "~/org/notes.org" },
        w = { description = "Work todo", template = "* TODO %?\n%a", target = "~/org/work.org" },
      },
      ui = {
        menu = {
          handler = function(data)
            require("org-modern.menu"):new({
              window = {
                margin = { 1, 0, 1, 0 },
                padding = { 0, 1, 0, 1 },
                title_pos = "center",
                border = "single",
                zindex = 1000,
              },
              icons = {
                separator = "➜",
              },
            }):open(data)
          end,
        },
      },
      mappings = {
        prefix = "<Leader>n",
        org = {
          org_set_tags_command = "<prefix>T",
          org_open_at_point = "<prefix>O",
        },
      },
    },
  },

  {
    "chipsenkbeil/org-roam.nvim",
    dependencies = { "nvim-orgmode/orgmode" },
    event = "VeryLazy",
    config = function()
      require("org-roam").setup({
        directory = "~/org/roam",
        bindings = false,
      })
    end,
  },

  {
    "folke/which-key.nvim",
    opts = {
      spec = {
        { "<leader>n", group = "Notes" },
      },
    },
  },
}
