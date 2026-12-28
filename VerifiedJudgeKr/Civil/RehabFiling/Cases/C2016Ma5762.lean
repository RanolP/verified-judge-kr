import VerifiedJudgeKr.Civil.RehabFiling.Rules

/-!
# 대법원 2016-12-27 선고 2016마5762 (소송비용액확정)

원문: precedent-kr `민사/대법원/대법원_2016-12-27_2016마5762.md` (sha256 `8e816e774f50806a…`).
문장 대장: `docs/rehab152/ledger/2016마5762.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.RehabFiling.Cases.C2016Ma5762

namespace I1

/-!
## 쟁점 2016마5762-1 — 검증용(사후 검증)

법원의 결론: 공익채권이다
[s22] 원문: "이 사건 본안소송 제1심의 소송비용 상환청구권은 공익채권으로 보아야 한다"

**미증명** (rule_gap): 근거가 제59조 제2항 후문(관리인이 회생채권과 관계없는 중단된 소송을 수계하면 채무자에 대한 소송비용청구권은 공익채권)인데 규칙의 CommonClaim에는 제179조 제1항과 제121조 제2항만 있다. 관리인이 소송을 수계한 사실(s14)과 그 소송이 회생채권과 관계없다는 점(s19)을 적을 어휘도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s20] 원문: "채무자회생법 제59조 제2항 전문에 따라" -/
  f1 : w.act = .drba
  /-- [s13] 원문: "유니온앤이씨는 2014. 10. 30. 수원지방법원 2014회합54호로 회생절차개시신청을 하여" -/
  f2 : w.petition = some 20141030
  /-- [s13] 원문: "2014. 11. 19. 회생절차개시결정을 받아" -/
  f3 : w.commence = some 20141119

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    petition := some 20141030
    commence := some 20141119 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.RehabFiling.Cases.C2016Ma5762
