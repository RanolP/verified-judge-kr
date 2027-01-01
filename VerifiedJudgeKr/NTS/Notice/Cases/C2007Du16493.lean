import VerifiedJudgeKr.NTS.Notice.Rules

/-!
# 대법원 2010-06-24 선고 2007두16493 (상속세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2010-06-24_2007두16493.md` (sha256 `81eb1d60661aeaf6…`).
문장 대장: `docs/ntc9/ledger/2007두16493.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Notice.Cases.C2007Du16493

namespace I1

/-!
## 쟁점 2007두16493-1 — 보정용

법원의 결론: 그 고지 하자를 이유로는 처분이 취소·무효가 되지 않는다
[s11] 원문: "상속세 납세고지 방법에 관한 법리오해 등의 잘못이 없다"

**미증명** (rule_gap): 고지서와 별도로 같은 날 통지한 계산명세서·개별납부세액 명단으로 특정이 되는지가 쟁점이다. "불복청구에 장애가 되지 않았다"는 원심 판단을 수긍했을 뿐 일반 법리가 없다. 첨부 명세서 법리(2002두9971)는 첨부에 관한 것이라 넓혀 쓰지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "‘상속세 과세표준과 세액의 계산명세서’" -/
  f1 : w.tax = some .inheritance
  /-- [s10] 원문: "납세고지서에 총세액만을 고지하고 연대납세의무자별 해당 특정세액을 따로 고지하지 아니하였다가" -/
  f2 : .perPerson ∈ w.missing

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    tax := some .inheritance
    missing := [.perPerson] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2007두16493-2 — 보정용

법원의 결론: 그 고지 하자를 이유로는 처분이 취소·무효가 되지 않는다
[s16] 원문: "원심의 판단은 모두 정당하고"

이 판결이 스스로 세운 법리로 증명함: absorbed, omission_voidable
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "제1차 부과처분에 대한 증액경정처분의 형식으로 이 사건 부과처분을 한 사실" -/
  f1 : w.isIncrease = true
  /-- [s15] 원문: "위 납세고지서에는 상속세총액과 그 산출근거만을 기재하였을 뿐 원고들의 각 상속지분에 따른 납부세액과 계산의 명세서가 첨부되어 있지 아니한 사실" -/
  f2 : .perPerson ∈ w.originalMissing

theorem holding (w : World) (hf : Findings w) : NotInherited w .perPerson := by
  exact ⟨hf.f1, hf.f2, Or.inl rfl⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    isIncrease := true
    originalMissing := [.perPerson] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.NTS.Notice.Cases.C2007Du16493
