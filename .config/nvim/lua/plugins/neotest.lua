-- Test explorer adapters on top of LazyVim's test.core extra (neotest). The opts merge into
-- the extra's own, so neotest-vstest (.NET), rustaceanvim.neotest (lang.rust) and
-- neotest-python (lang.python) stay registered.
--   Vitest: Atlas's frontend and the phone app.
-- No Playwright adapter: its runs boot Atlas's test servers on fixed ports and would clash
-- with a Claude session running the e2e suite; use `npx playwright show-report` instead.
return {
    { "marilari88/neotest-vitest" },
    {
        "nvim-neotest/neotest",
        opts = {
            adapters = {
                ["neotest-vitest"] = {},
            },
        },
    },
}
