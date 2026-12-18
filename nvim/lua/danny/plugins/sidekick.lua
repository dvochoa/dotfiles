-- Sidekick only knows tmux/zellij, so it can't see herdr agent panes. Render the message with sidekick, then type it
-- into a herdr agent in this nvim's workspace. Not submitted: you finish the prompt in the agent.
local function send(text)
  require("sidekick.util").exit_visual_mode()
  if not text or text == "" then return end

  local out = vim.system({ "herdr", "agent", "list" }, { text = true }):wait()
  if out.code ~= 0 then
    return vim.notify("herdr agent list failed: " .. out.stderr, vim.log.levels.ERROR)
  end
  local agents = vim.tbl_filter(function(a)
    return a.workspace_id == vim.env.HERDR_WORKSPACE_ID
  end, vim.json.decode(out.stdout).result.agents)

  local function deliver(agent)
    if agent then vim.system({ "herdr", "pane", "send-text", agent.pane_id, text .. " " }) end
  end
  if #agents == 0 then
    vim.notify("No herdr agent in this workspace", vim.log.levels.WARN)
  elseif #agents == 1 then
    deliver(agents[1])
  else
    vim.ui.select(agents, {
      prompt = "Send to agent",
      format_item = function(a) return ("%s  %s  (%s)"):format(a.agent, a.terminal_title_stripped, a.pane_id) end,
    }, deliver)
  end
end

return {
  "folke/sidekick.nvim",
  opts = {
    -- NES (Tab-to-accept inline suggestions) disabled
    nes = { enabled = false },
  },
  -- Sidekick is used purely to render editor context; herdr delivers it to the agent pane.
  keys = {
    {
      "<leader>at",
      function() send(require("sidekick.cli").render({ msg = "{this}" })) end,
      mode = { "n", "x" },
      desc = "Send This / Selection",
    },
    {
      "<leader>ap",
      function()
        require("sidekick.cli").prompt({ cb = send })
      end,
      mode = { "n", "x" },
      desc = "Select Prompt",
    },
  },
  config = function(_, opts)
    require("sidekick").setup(opts)
    require("which-key").add({ { "<leader>a", group = "AI" } })
  end,
}
