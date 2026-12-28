return {
    {
        -- ctrl + F5
        keys = "<F29>",
        command = ":CMakeDebug<CR>",
        opts = { silent = true },
    },
    {
        -- shift + F5
        keys = "<F17>",
        command = ":CMakeBuild<CR>",
        opts = { silent = true },
    },
    {
        -- F6
        keys = "<F6>",
        command = ":CMakeRun<CR>",
        opts = { silent = true },
    },
}
