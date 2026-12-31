import VerifiedJudgeKr.VAT.Supply.Rules

/-!
# 대법원 1991-04-26 선고 90누7272 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1991-04-26_90누7272.md` (sha256 `5cda67878c4ca0f6…`).
문장 대장: `docs/vat6/ledger/90누7272.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.Supply.Cases.C90Nu7272

namespace I1

/-!
## 쟁점 90누7272-1 — hold-out(사후 검증)

법원의 결론: 재화의 공급이 아니다
[s13] 원문: "재화의 공급에 해당한다고는 할 수 없으나"

이 판결이 스스로 세운 법리로 증명함: industrial_facility_vesting
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "이 사건 항만시설" -/
  f1 : w.object = some .building
  /-- [s11] 원문: "같은 해 12. 위 항만청장에게 위 항만시설의 기부채납 의사를 표시하여" -/
  f2 : w.cause = some .donation
  /-- [s11] 원문: "1986.1.30. 위 항만청장으로부터 이 사건 항만시설을 같은 날짜로 국가에 귀속조치하였다는 통보를" -/
  f3 : w.date = 19860130
  /-- [s10] 원문: "산업기지개발촉진법 제7조 제2항에 의한 산업기지개발사업시행자로 지정받아" -/
  f4 : w.publicProject = some .industrialBase
  /-- [s11] 원문: "행정청이 아닌 원고가 산업기지개발사업의 시행으로 새로이 설치한 공공시설인 이 사건 항만시설은" -/
  f5 : w.newPublicFacility = some true

theorem holding (w : World) (hf : Findings w) : ¬ Supplied w := by
  exact not_supplied_of_vested hf.f2 ⟨hf.f5, Or.inr ⟨hf.f4, by rw [hf.f3]; decide, by rw [hf.f3]; decide⟩⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    object := some .building
    cause := some .donation
    date := 19860130
    publicProject := some .industrialBase
    newPublicFacility := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.Supply.Cases.C90Nu7272
