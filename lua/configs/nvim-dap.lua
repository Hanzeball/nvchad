local dap = require "dap"

local mason_path = vim.fn.stdpath "data" .. "/mason/packages/netcoredbg/netcoredbg/netcoredbg.exe"

local netcoredbg_adapter = {
  type = "executable",
  command = mason_path,
  args = { "--interpreter=vscode" },
}

dap.adapters.netcoredbg = netcoredbg_adapter -- needed for normal debugging
dap.adapters.coreclr = netcoredbg_adapter -- needed for unit test debugging

-- Custom wrapper around the default pick_process
local function pick_filtered_process()
  local utils = require "dap.utils"
  local processes = utils.get_processes()

  -- Filter only those containing "api" (case-insensitive)
  local filtered = {}
  for _, proc in ipairs(processes) do
    if string.find(string.lower(proc.name), "api") then
      table.insert(filtered, proc)
    end
  end

  if #filtered == 0 then
    print "No processes found matching 'api'"
    return nil
  end

  -- If only one, return it immediately
  if #filtered == 1 then
    print(string.format("Attaching to %s (PID: %d)", filtered[1].name, filtered[1].pid))
    return filtered[1].pid
  end

  -- Otherwise, show a numbered list
  print "Select a process:"
  for i, proc in ipairs(filtered) do
    print(string.format("[%d] %s (PID: %d)", i, proc.name, proc.pid))
  end

  local choice = tonumber(vim.fn.input "Enter number: ")
  if choice and filtered[choice] then
    return filtered[choice].pid
  else
    print "Invalid selection."
    return nil
  end
end

dap.configurations.cs = {
  {
    type = "coreclr",
    name = "launch - netcoredbg",
    request = "launch",
    program = function()
      -- return vim.fn.input("Path to dll: ", vim.fn.getcwd() .. "/src/", "file")
      return vim.fn.input("Path to dll: ", vim.fn.getcwd() .. "/bin/Debug/net9.0/", "file")
    end,
  },
  {
    type = "coreclr",
    name = "Attach to process",
    request = "attach",
    processId = pick_filtered_process,
    -- processId = require("dap.utils").pick_process, -- interactive process picker
  },
}

local map = vim.keymap.set

local opts = { noremap = true, silent = true }

map("n", "<F5>", "<Cmd>lua require'dap'.continue()<CR>", opts)
map("n", "<F6>", "<Cmd>lua require('neotest').run.run({strategy = 'dap'})<CR>", opts)
map("n", "<F9>", "<Cmd>lua require'dap'.toggle_breakpoint()<CR>", opts)
map("n", "<F10>", "<Cmd>lua require'dap'.step_over()<CR>", opts)
map("n", "<F11>", "<Cmd>lua require'dap'.step_into()<CR>", opts)
map("n", "<F8>", "<Cmd>lua require'dap'.step_out()<CR>", opts)
-- map("n", "<F12>", "<Cmd>lua require'dap'.step_out()<CR>", opts)
map("n", "<leader>dr", "<Cmd>lua require'dap'.repl.open()<CR>", opts)
map("n", "<leader>dl", "<Cmd>lua require'dap'.run_last()<CR>", opts)
map(
  "n",
  "<leader>dt",
  "<Cmd>lua require('neotest').run.run({strategy = 'dap'})<CR>",
  { noremap = true, silent = true, desc = "debug nearest test" }
)
