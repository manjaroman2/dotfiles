local function run_make()
  vim.cmd("write")
  project.apply_to_buffer(0)

  vim.cmd("cclose")
  vim.cmd("silent make")
  vim.cmd("redraw!")

  if #vim.fn.getqflist() > 0 then
    vim.cmd("copen")
  end
end

map("n", "<leader>mm", run_make, { desc = "Make project", silent = true })
map("n", "<leader>mp", project.edit_makeprg, { desc = "Edit project makeprg", silent = true })

local function create_float_term(cmd, on_exit_callback)
  local buf = vim.api.nvim_create_buf(false, true)
  local win = vim.api.nvim_open_win(buf, true, {
    relative = "editor",
    width = 100,
    height = 20,
    row = 5,
    col = 12,
    style = "minimal",
    border = { "╔", "═", "╗", "║", "╝", "═", "╚", "║" },
  })

  vim.api.nvim_set_current_buf(buf)
  vim.fn.termopen(cmd, {
    on_exit = function(_, code, _)
      if on_exit_callback then
        on_exit_callback(code)
      else
        print("Process exited with code: " .. code)
      end
    end,
  })
  vim.cmd("startinsert")

  return buf, win
end

local function find_file_upwards(filename)
  local curr = vim.fn.expand("%:p:h")

  while curr ~= "/" do
    if vim.fn.filereadable(curr .. "/" .. filename) == 1 then
      return curr
    end

    curr = vim.fn.fnamemodify(curr, ":h")
  end

  return nil
end

local function run_current_file()
  local filetype = vim.bo.filetype

  vim.cmd("write")

  local project_run = project.get_run_cmd(0)
  if project_run then
    create_float_term(project_run)
    return
  end

  if filetype == "zig" then
    local cmd = { "zig", "build", "--summary", "all", "run" }

    if vim.g.zig_make_args and vim.g.zig_make_args ~= "" then
      table.insert(cmd, "--")
      for arg in vim.g.zig_make_args:gmatch("%S+") do
        table.insert(cmd, arg)
      end
    end

    create_float_term(cmd)
    return
  end

  if filetype == "typst" then
    vim.cmd("make")

    local filepath = "./" .. vim.fn.expand("%:t:r") .. ".pdf"
    vim.defer_fn(function()
      vim.fn.jobstart({ "xdg-open", filepath }, { detach = true })
    end, 1000)
    return
  end

  if filetype == "python" then
    local filepath = vim.fn.expand("%:p")
    create_float_term({ "python", filepath }, function(code)
      print("Python script exited with code: " .. code)
    end)
    return
  end

  if filetype == "c" or filetype == "cpp" then
    if not find_file_upwards("CMakeLists.txt") then
      vim.notify("No CMakeLists.txt found", vim.log.levels.ERROR)
      vim.cmd("make")
      create_float_term({ "bash", "-c", "./" .. vim.fn.expand("%<") })
      return
    end

    create_float_term({
      "bash",
      "-c",
      "cmake --build build/Debug --target run --parallel",
    })
    return
  end

  if filetype == "go" then
    create_float_term({ "go", "run", "." })
    return
  end

  print("Unsupported filetype: " .. filetype .. " - try <leader>mm")
end

map("n", "<leader>mr", run_current_file, { desc = "Run current project/file", silent = true })

local qfwatch = require("qfwatch")
local watch_started = false
local zig_watch_buf

local function start_zig_watch()
  if vim.bo.filetype ~= "zig" then
    return
  end

  local qf_open = vim.iter(vim.fn.getwininfo()):any(function(wininfo)
    return wininfo.quickfix == 1
  end)

  if not qf_open then
    vim.cmd("copen")
  end

  if watch_started then
    qfwatch.stop()
  end

  if vim.fn.filereadable("last_compile_errors.txt") == 1 then
    qfwatch.start("last_compile_errors.txt")
    watch_started = true
  end

  if zig_watch_buf and vim.api.nvim_buf_is_valid(zig_watch_buf) then
    vim.cmd("buffer " .. zig_watch_buf)
    return
  end

  zig_watch_buf = vim.api.nvim_create_buf(true, false)
  vim.api.nvim_buf_set_name(zig_watch_buf, "Zig Watch Build")
  vim.cmd("belowright split")
  vim.api.nvim_win_set_buf(0, zig_watch_buf)

  vim.fn.termopen({
    "zig",
    "build",
    "--build-runner",
    os.getenv("HOME") .. "/.config/nvim/extras/build_runner_0.15.1.zig",
    "-fincremental",
    "--watch",
  })

  vim.cmd("hide")
  print("Zig watch build started in buffer: " .. zig_watch_buf)
end


map("n", "<leader>mw", start_zig_watch, { desc = "Start Zig watch build", noremap = true, silent = true })
