import VerifiedJudgeKr.CIT52.Rules

/-!
# 대법원 1990-04-24 선고 90누1014 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1990-04-24_90누1014.md` (sha256 `da1f752d0b071636…`).
문장 대장: `docs/cit52/ledger/90누1014.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT52.Cases.C90Nu1014

namespace I2

/-!
## 쟁점 90누1014-2 — hold-out(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s11] 원문: "채증법칙을 어기고 심리를 다하지 아니함으로써 판결결과에 영향을 미쳤다 할 것이다"

**미증명** (court_undetermined): 심리 미진·채증법칙 위배로 파기환송했다. 이 사건 목재의 시가와 판매가격이 비정상적으로 저렴한지는 환송 후 원심이 가릴 문제로 남겼다. 특수관계나 경제적 합리성을 말하는 구절도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.decreeBefore = none
  /-- [s11] 원문: "원고는 이 사건목재를 판매한 후에도" -/
  f3 : w.form = .transfer

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    form := .transfer }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.CIT52.Cases.C90Nu1014
