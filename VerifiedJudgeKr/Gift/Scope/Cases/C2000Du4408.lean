import VerifiedJudgeKr.Gift.Scope.Rules

/-!
# 대법원 2002-05-31 선고 2000두4408 (증여세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2002-05-31_2000두4408.md` (sha256 `40a56e89ab64ab3a…`).
문장 대장: `docs/gift2/ledger/2000두4408.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.ScopeLedger.Cases.C2000Du4408

namespace I2

/-!
## 쟁점 2000두4408-2 — 보정용

법원의 결론: 과세할 수 있다(처분을 받아들인다)
[s11] 원문: "원심의 위와 같은 판단은 정당하고"

**미증명** (no_facts): 저가양도 의제(구 상속세법 §34의2)에 필요한 이 사건 토지의 시가와 대가의 차액, 현저히 낮은 가액이라는 판단이 판결문에 없다. 다툼은 확정판결 기속력과 대물변제 정산의무였다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "원고의 형들인 소외 1, 소외 2" -/
  f1 : w.fromRelative

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    fromRelative := True }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Gift.ScopeLedger.Cases.C2000Du4408
