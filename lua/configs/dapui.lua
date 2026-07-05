require("dapui").setup {
  icons = { expanded = "", collapsed = "", current_frame = "" },
  mappings = {
    expand = { "<CR>", "<2-LeftMouse>" },
    open = "o",
    remove = "d",
    edit = "e",
    repl = "r",
    toggle = "t",
  },
  layouts = {
    {
      elements = {
        { id = "scopes",      size = 0.40 },
        { id = "breakpoints", size = 0.15 },
        { id = "stacks",      size = 0.30 },
        { id = "watches",     size = 0.15 },
      },
      size = 50,
      position = "left",
    },
    {
      elements = {
        { id = "repl",    size = 0.50 },
        { id = "console", size = 0.50 },
      },
      size = 12,
      position = "bottom",
    },
  },
  floating = {
    max_height = 0.8,
    max_width = 0.6,
    border = "single",
    mappings = { close = { "q", "<Esc>" } },
  },
  controls = {
    element = "repl",
    enabled = true,
    icons = {
      pause = "",
      play = "",
      step_into = "",
      step_over = "",
      step_out = "",
      step_back = "",
      run_last = "↻",
      terminate = "",
    },
  },
}
