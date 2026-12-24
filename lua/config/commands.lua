-- lua/config/commands.lua

local function detect_privilege_cmd()
    for _, cmd in ipairs({ "doas", "sudo", "pkexec" }) do
        if vim.fn.executable(cmd) == 1 then
            return cmd
        end
    end
    return nil
end

local function write_as_root()
    local buf = vim.api.nvim_get_current_buf()
    local file = vim.api.nvim_buf_get_name(buf)

    if file == "" or vim.bo[buf].buftype ~= "" then
        vim.notify("SudoWrite: current buffer is not a named file", vim.log.levels.WARN)
        return
    end

    local priv = detect_privilege_cmd()
    if not priv then
        vim.notify("SudoWrite: none of doas, sudo, or pkexec found in PATH", vim.log.levels.ERROR)
        return
    end

    local tmp = vim.fn.tempname()
    local ok, err = pcall(vim.cmd, "silent noautocmd write! " .. vim.fn.fnameescape(tmp))
    if not ok then
        vim.fn.delete(tmp)
        vim.notify("SudoWrite: failed to write temp file: " .. tostring(err), vim.log.levels.ERROR)
        return
    end

    local term_buf = vim.api.nvim_create_buf(false, true)
    local width = math.min(72, math.floor(vim.o.columns * 0.8))
    local height = 6
    local win = vim.api.nvim_open_win(term_buf, true, {
        relative = "editor",
        width = width,
        height = height,
        row = math.floor((vim.o.lines - height) / 2),
        col = math.floor((vim.o.columns - width) / 2),
        style = "minimal",
        border = "rounded",
        title = (" Root Write (%s) "):format(priv),
        title_pos = "center",
    })

    vim.fn.jobstart({ priv, "dd", "status=none", "if=" .. tmp, "of=" .. file }, {
        term = true,
        on_exit = function(_, code)
            vim.schedule(function()
                vim.fn.delete(tmp)

                if vim.api.nvim_win_is_valid(win) then
                    vim.api.nvim_win_close(win, true)
                end
                if vim.api.nvim_buf_is_valid(term_buf) then
                    vim.api.nvim_buf_delete(term_buf, { force = true })
                end

                if code == 0 then
                    if vim.api.nvim_buf_is_valid(buf) then
                        vim.bo[buf].modified = false
                        vim.api.nvim_buf_call(buf, function()
                            vim.cmd("silent! checktime")
                        end)
                    end
                    vim.notify(("Saved as root via %s: %s"):format(priv, vim.fn.fnamemodify(file, ":~:.")), vim.log.levels.INFO)
                else
                    vim.notify(("SudoWrite failed via %s (exit %d)"):format(priv, code), vim.log.levels.ERROR)
                end
            end)
        end,
    })

    vim.cmd.startinsert()
end

vim.api.nvim_create_user_command("SudoWrite", write_as_root, {
    desc = "Write current file as root (auto-detects doas / sudo / pkexec)",
})
