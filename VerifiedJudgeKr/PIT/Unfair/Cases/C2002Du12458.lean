import VerifiedJudgeKr.PIT.Unfair.Rules

/-!
# 대법원 2003-05-13 선고 2002두12458 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2003-05-13_2002두12458.md` (sha256 `535ee7996a1156e6…`).
문장 대장: `docs/pit101/ledger/2002두12458.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Unfair.Cases.C2002Du12458

namespace I2

/-!
## 쟁점 2002두12458-2 — 보정용

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s18] 원문: "심리를 다하지 아니한 잘못"

**미증명** (court_undetermined): 부외채무 공제 범위를 더 심리하라며 파기환송했다. 시가와 부인 여부의 결론이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 소득세법(1999. 12. 28. 법률 제6051호로 개정되기 전의 것) 제101조 제1항" -/
  f1 : w.basis = .art101
  /-- [s17] 원문: "이 사건 주식양도" -/
  f2 : w.deal = .sale

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := .art101
    deal := .sale }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.PIT.Unfair.Cases.C2002Du12458
