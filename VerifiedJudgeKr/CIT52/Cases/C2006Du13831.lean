import VerifiedJudgeKr.CIT52.Rules

/-!
# 대법원 2008-05-29 선고 2006두13831 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2008-05-29_2006두13831.md` (sha256 `bb0b17ce8bbd06af…`).
문장 대장: `docs/cit52/ledger/2006두13831.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT52.Cases.C2006Du13831

namespace I1

/-!
## 쟁점 2006두13831-1 — 보정용

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s47] 원문: "이 사건 각 과세처분이 과세요건을 충족시키지 못한 것으로서 위법하다고 단정할 수는 없다고 할 것이다"

**미증명** (court_undetermined): 대법원은 과세요건 사실(특허권 등이 원고와 소외인의 공동소유이고 원고 지분이 50%를 넘는다는 것)이 추정된다고 보아 원심을 파기하고 다시 심리·판단하도록 환송했을 뿐, 부당행위계산에 해당한다는 결론을 내지 않았다. 사용료가 시가보다 높다거나 경제적 합리성이 없다는 구절도 없다. 권리의 실질 귀속(공동소유 지분)은 World 어휘에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.decreeBefore = none
  /-- [s11] 원문: "원고의 대주주인" -/
  f3 : ∃ h : Holding, Tie.shareholder h ∈ w.tiesFromTaxpayer
  /-- [s15] 원문: "원고 및 소외회사들에게 통상실시권을 허락하고 그 사용료로 특허권 등을 사용하여 생산한 제품 매출액의 2.5%를 지급받자" -/
  f4 : w.form = .borrowing

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s13] 원문: "소외인과 원고는 법인세법 소정의 특수관계에 있는데" -/
  a1 : Related w

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    tiesFromTaxpayer := [.shareholder {}]
    form := .borrowing }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl, rfl, ⟨{}, by simp [model, World.base]⟩, rfl⟩, ⟨Or.inl ⟨.shareholder {}, by simp [model, World.base], ?_⟩⟩⟩
  simp [TieQualifies, NotSmall, UnlistedSmallOff, Art2Off, decreeLacks, model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT52.Cases.C2006Du13831
