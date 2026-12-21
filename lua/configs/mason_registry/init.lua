-- mason lua 레지스트리 색인: 공식 레지스트리보다 먼저 읽혀 같은 이름의 패키지를 덮어쓴다
-- (lua/plugins/lsp.lua의 mason registries 순서 참고)
-- 항목은 공식 레지스트리가 고쳐지면 지운다. 비면 이 디렉터리와 registries의 "lua:" 항목도 함께 지운다
return {
  -- 공식 정의가 지워진 snapshot URL(404)을 가리킴: https://github.com/mason-org/mason-registry/pull/18478
  jdtls = "configs.mason_registry.jdtls",
}
