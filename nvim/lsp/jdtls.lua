local java_home = "/opt/homebrew/opt/openjdk@25/libexec/openjdk.jdk/Contents/Home"

return {
  cmd = function(dispatchers, config)
    local root = config.root_dir or vim.fn.getcwd()
    local name = vim.fn.fnamemodify(root, ":p:h:t") .. "-" .. vim.fn.sha256(root):sub(1, 8)
    local cache = vim.fn.stdpath("cache") .. "/jdtls"
    return vim.lsp.rpc.start({
      "jdtls",
      "-configuration", cache .. "/config",
      "-data", cache .. "/workspace/" .. name,
      "--jvm-arg=-Xmx1g",
    }, dispatchers, { cwd = root, env = { JAVA_HOME = java_home } })
  end,
  filetypes = { "java" },
  root_markers = { "mvnw", "gradlew", "pom.xml", "settings.gradle", "settings.gradle.kts", "build.gradle", "build.gradle.kts", ".git" },
}
