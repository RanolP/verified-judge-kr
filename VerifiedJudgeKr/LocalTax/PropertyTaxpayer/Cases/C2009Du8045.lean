import VerifiedJudgeKr.LocalTax.PropertyTaxpayer.Rules

/-!
# 대법원 2011-11-10 선고 2009두8045 (공동시설세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2011-11-10_2009두8045.md` (sha256 `17c6347c026a31a7…`).
문장 대장: `docs/prop107/ledger/2009두8045.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.PropertyTaxpayer.Cases.C2009Du8045

namespace I1

/-!
## 쟁점 2009두8045-1 — 보정용

법원의 결론: 결론을 내지 않았다
[s12] 원문: "원심으로서는 이 사건 각 부동산과 관련된 철도건설사업이 2007. 6. 1. 이전에 완공되었거나 단위사업이 끝나 공용이 개시되었는지 여부를 심리하여"

**미증명** (court_undetermined): 완공 또는 단위사업 종료로 공용이 개시되었는지를 원심이 심리하지 않았다고 하여 파기환송했다. 납세의무자를 정하지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "과세기준일인 2007. 6. 1." -/
  f1 : w.taxDate = 20070601

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    taxDate := 20070601 }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.PropertyTaxpayer.Cases.C2009Du8045
