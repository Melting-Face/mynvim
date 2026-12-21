-- jdtls 1.64.0 임시 정의 (공식 mason-registry packages/jdtls/package.yaml을 옮기고 URL만 바꿈)
-- 공식 정의는 snapshots/jdt-language-server-1.64.0-202610191322.tar.gz를 받는데, 이 파일은 지워져 404다
-- milestone tarball의 sha256은 2026-12-20에 .sha256 파일과 대조했다:
-- 3621cbc4649c676873676bfde8bcf07bf3ed08da19e04bd98ab8aff5debdf6fd
-- 버전과 타임스탬프가 짝이므로 버전을 올리지 말고, PR #18478이 머지되면 이 파일을 지운다
local tarball = "https://download.eclipse.org/jdtls/milestones/1.64.0/jdt-language-server-1.64.0-202612071418.tar.gz"
local lombok = "https://projectlombok.org/downloads/lombok.jar"

return {
  name = "jdtls",
  description = "Java language server.",
  homepage = "https://github.com/eclipse/eclipse.jdt.ls",
  licenses = { "EPL-2.0" },
  languages = { "Java" },
  categories = { "LSP" },
  source = {
    id = "pkg:generic/eclipse/eclipse.jdt.ls@v1.64.0",
    download = {
      {
        target = { "darwin_x64", "darwin_arm64" },
        files = { ["jdtls.tar.gz"] = tarball, ["lombok.jar"] = lombok },
        config = "config_mac/",
      },
      {
        target = "linux",
        files = { ["jdtls.tar.gz"] = tarball, ["lombok.jar"] = lombok },
        config = "config_linux/",
      },
      {
        target = "win",
        files = { ["jdtls.tar.gz"] = tarball, ["lombok.jar"] = lombok },
        config = "config_win/",
      },
    },
  },
  schemas = {
    lsp = "vscode:https://raw.githubusercontent.com/redhat-developer/vscode-java/master/package.json",
  },
  bin = {
    jdtls = "python:bin/jdtls",
  },
  share = {
    ["jdtls/lombok.jar"] = "lombok.jar",
    ["jdtls/plugins/"] = "plugins/",
    ["jdtls/plugins/org.eclipse.equinox.launcher.jar"] = "plugins/org.eclipse.equinox.launcher_1.8.0.v20260804-1928.jar",
    ["jdtls/config/"] = "{{source.download.config}}",
  },
  neovim = {
    lspconfig = "jdtls",
  },
}
