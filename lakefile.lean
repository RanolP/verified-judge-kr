import Lake
open Lake DSL

package «verified-judge-kr» where
  leanOptions := #[⟨`autoImplicit, false⟩]

@[default_target]
lean_lib VerifiedJudgeKr where
