vim.opt.rtp:prepend(vim.fn.getcwd())
-- jdtls 1.64.0 임시 덮어쓰기: 공식 레지스트리가 지워진 snapshot URL(404)을 가리켜서
-- milestone URL을 쓰는 정의를 lua 레지스트리로 먼저 둔다 (mason-registry PR #18478 머지 후 제거)

-- mason 설정: 덮어쓰기 레지스트리가 공식 레지스트리보다 앞에 있어야 같은 이름에서 이긴다
local mason
for _, entry in ipairs(dofile("lua/plugins/lsp.lua")) do
  if type(entry) == "table" and entry[1] == "mason-org/mason.nvim" then
    mason = entry
  end
end
assert(mason and mason.opts, "mason 설정에 opts가 없음")
assert(
  vim.deep_equal(mason.opts.registries, { "lua:configs.mason_registry", "github:mason-org/mason-registry" }),
  "레지스트리 순서가 덮어쓰기 → 공식이 아님: " .. vim.inspect(mason.opts.registries)
)

-- 색인: mason lua 레지스트리는 { 이름 = 모듈 } 표를 읽는다
local index = require("configs.mason_registry")
assert(index.jdtls == "configs.mason_registry.jdtls", "색인에 jdtls가 없음")

local spec = require(index.jdtls)
assert(spec.name == "jdtls", "패키지 이름이 jdtls가 아님")
assert(spec.source.id == "pkg:generic/eclipse/eclipse.jdt.ls@v1.64.0", "버전이 v1.64.0으로 고정되지 않음")

-- 모든 플랫폼이 실측으로 sha256을 확인한 milestone tarball을 받아야 한다
local targets = {}
for _, download in ipairs(spec.source.download) do
  local url = download.files["jdtls.tar.gz"]
  assert(not url:find("/snapshots/", 1, true), "snapshot URL이 남아 있음: " .. url)
  assert(
    url == "https://download.eclipse.org/jdtls/milestones/1.64.0/jdt-language-server-1.64.0-202612071418.tar.gz",
    "milestone URL이 아님: " .. url
  )
  local target = type(download.target) == "table" and download.target or { download.target }
  vim.list_extend(targets, target)
end
for _, target in ipairs({ "darwin_x64", "darwin_arm64", "linux", "win" }) do
  assert(vim.tbl_contains(targets, target), target .. " 다운로드 정의가 없음")
end

-- launcher jar 이름은 tarball 안의 파일과 같아야 share 연결이 실패하지 않는다
assert(
  spec.share["jdtls/plugins/org.eclipse.equinox.launcher.jar"]
    == "plugins/org.eclipse.equinox.launcher_1.8.0.v20260804-1928.jar",
  "launcher jar 이름이 tarball과 다름"
)
assert(spec.bin.jdtls == "python:bin/jdtls", "bin 정의가 공식 레지스트리와 다름")
os.exit(0)
