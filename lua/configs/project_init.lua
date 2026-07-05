local M = {}

local function term_send(cmd)
  local term = require "toggleterm.terminal"
  local Terminal = term.Terminal
  local terminal = Terminal:new {
    direction = "horizontal",
    size = 15,
    close_on_exit = true,
  }
  terminal:toggle()
  vim.schedule(function()
    terminal:send(cmd, true)
  end)
end

local scaffolds = {
  go = {
    name = "Go",
    create = function(dir)
      vim.fn.mkdir(dir, "p")
      term_send({ "cd", dir, "&&", "go", "mod", "init", vim.fn.fnamemodify(dir, ":t") })
    end,
  },
  rust = {
    name = "Rust",
    create = function(dir)
      term_send({ "cargo", "init", dir })
    end,
  },
  c = {
    name = "C (Makefile)",
    create = function(dir)
      vim.fn.mkdir(dir, "p")
      vim.fn.writefile({
        "CC = gcc",
        "CFLAGS = -Wall -Wextra -g",
        "",
        "SRC = src",
        "BIN = bin",
        "TARGET = $(BIN)/program",
        "",
        "SRCS = $(wildcard $(SRC)/*.c)",
        "OBJS = $(SRCS:.c=.o)",
        "",
        "all: $(TARGET)",
        "",
        "$(TARGET): $(OBJS) | $(BIN)",
        "\t$(CC) $(CFLAGS) -o $@ $^",
        "",
        "$(SRC)/%.o: $(SRC)/%.c | $(BIN)",
        "\t$(CC) $(CFLAGS) -c -o $@ $<",
        "",
        "$(BIN):",
        "\tmkdir -p $(BIN)",
        "",
        "run: $(TARGET)",
        "\t./$(TARGET)",
        "",
        "clean:",
        "\trm -rf $(BIN) $(SRC)/*.o",
        "",
        ".PHONY: all run clean",
      }, dir .. "/Makefile")
      vim.fn.mkdir(dir .. "/src", "p")
      vim.fn.writefile({ "#include <stdio.h>", "", "int main() {", '\tprintf("hello\\n");', "\treturn 0;", "}" }, dir .. "/src/main.c")
    end,
  },
  cpp = {
    name = "C++ (Makefile)",
    create = function(dir)
      vim.fn.mkdir(dir, "p")
      vim.fn.writefile({
        "CXX = g++",
        "CXXFLAGS = -Wall -Wextra -std=c++20 -g",
        "",
        "SRC = src",
        "BIN = bin",
        "TARGET = $(BIN)/program",
        "",
        "SRCS = $(wildcard $(SRC)/*.cpp)",
        "OBJS = $(SRCS:.cpp=.o)",
        "",
        "all: $(TARGET)",
        "",
        "$(TARGET): $(OBJS) | $(BIN)",
        "\t$(CXX) $(CXXFLAGS) -o $@ $^",
        "",
        "$(SRC)/%.o: $(SRC)/%.cpp | $(BIN)",
        "\t$(CXX) $(CXXFLAGS) -c -o $@ $<",
        "",
        "$(BIN):",
        "\tmkdir -p $(BIN)",
        "",
        "run: $(TARGET)",
        "\t./$(TARGET)",
        "",
        "clean:",
        "\trm -rf $(BIN) $(SRC)/*.o",
        "",
        ".PHONY: all run clean",
      }, dir .. "/Makefile")
      vim.fn.mkdir(dir .. "/src", "p")
      vim.fn.writefile({ "#include <iostream>", "", "int main() {", '\tstd::cout << "hello" << std::endl;', "\treturn 0;", "}" }, dir .. "/src/main.cpp")
    end,
  },
  java = {
    name = "Java (Maven)",
    create = function(dir)
      local group = vim.fn.fnamemodify(dir, ":t"):lower()
      term_send({ "mvn", "archetype:generate", "-DgroupId=com.example",
        "-DartifactId=" .. group, "-DarchetypeArtifactId=maven-archetype-quickstart",
        "-DarchetypeVersion=1.5", "-DinteractiveMode=false" })
    end,
  },
  python = {
    name = "Python",
    create = function(dir)
      vim.fn.mkdir(dir, "p")
      vim.fn.writefile({
        "[tool.pytest.ini_options]",
        "minversion = \"6.0\"",
        "addopts = \"-ra -q\"",
        "",
        "[tool.ruff]",
        "line-length = 100",
        "",
        "[project]",
        'name = "' .. vim.fn.fnamemodify(dir, ":t") .. '"',
        'version = "0.1.0"',
      }, dir .. "/pyproject.toml")
      vim.fn.writefile({ 'print("hello")' }, dir .. "/main.py")
      vim.fn.mkdir(dir .. "/tests", "p")
      vim.fn.writefile({ "def test_hello():", '    assert True' }, dir .. "/tests/test_main.py")
    end,
  },
  javascript = {
    name = "JavaScript",
    create = function(dir)
      vim.fn.mkdir(dir, "p")
      term_send({ "cd", dir, "&&", "npm", "init", "-y" })
    end,
  },
  typescript = {
    name = "TypeScript",
    create = function(dir)
      vim.fn.mkdir(dir, "p")
      term_send({ "cd", dir, "&&", "npm", "init", "-y", "&&", "npx", "tsc", "--init" })
    end,
  },
  php = {
    name = "PHP",
    create = function(dir)
      vim.fn.mkdir(dir, "p")
      term_send({ "cd", dir, "&&", "composer", "init", "--name=app",
        "--type=project", "--no-interaction" })
    end,
  },
}

local function pick_scaffold()
  local items = {}
  for key, s in pairs(scaffolds) do
    table.insert(items, { key = key, name = s.name })
  end
  table.sort(items, function(a, b) return a.name < b.name end)

  vim.ui.select(items, {
    prompt = "Select project type:",
    format_item = function(item) return item.name end,
  }, function(choice)
    if not choice then return end
    local dir = vim.fn.input("Project directory: ", vim.fn.getcwd() .. "/", "dir")
    if dir == "" then return end
    scaffolds[choice.key].create(dir)
    vim.notify("Scaffolding " .. choice.name .. " project in " .. dir)
  end)
end

function M.init_project()
  local ft = vim.bo.filetype
  if scaffolds[ft] then
    local dir = vim.fn.input("Project directory: ", vim.fn.getcwd() .. "/", "dir")
    if dir == "" then return end
    scaffolds[ft].create(dir)
    vim.notify("Scaffolding " .. scaffolds[ft].name .. " project in " .. dir)
  else
    pick_scaffold()
  end
end

return M
