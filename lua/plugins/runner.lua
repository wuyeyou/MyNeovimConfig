require('code_runner').setup({
    startinsert = true,
    root_markers = {},
    filetype = {
        -- 插件已对路径变量做 shell 转义。先编译到 out，再运行。
        c = 'cd $dir && mkdir -p out && gcc ./$fileName -o out/$fileNameWithoutExt && ./out/$fileNameWithoutExt',
        cpp = 'cd $dir && mkdir -p out && g++ ./$fileName -o out/$fileNameWithoutExt && ./out/$fileNameWithoutExt',
        java = 'cd $dir && mkdir -p out && javac -d out ./$fileName && java -cp out $fileNameWithoutExt',
        python = 'cd $dir && python3 -u ./$fileName',
        go = 'cd $dir && mkdir -p out && go build -o out/$fileNameWithoutExt ./$fileName && ./out/$fileNameWithoutExt',
        -- setup 合并上游默认命令，这些语言待按需配置。
        javascript = false,
        sh = false,
        ruby = false,
        rust = false,
    },
})
