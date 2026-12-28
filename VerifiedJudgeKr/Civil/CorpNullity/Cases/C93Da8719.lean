import VerifiedJudgeKr.Civil.CorpNullity.Rules

/-!
# 대법원 1993-12-28 선고 93다8719 (주주총회결의등무효확인)

원문: precedent-kr `민사/대법원/대법원_1993-12-28_93다8719.md` (sha256 `6ca3b0a8a79ad7dd…`).
문장 대장: `docs/corpnull429/ledger/93다8719.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.CorpNullity.Cases.C93Da8719

namespace I1

/-!
## 쟁점 93다8719-1 — 검증용(사후 검증)

법원의 결론: 주권발행 전 주식 양도가 회사에 효력이 없다
[s36] 원문: "이미 주권이 발행된 6,300주에 대하여는 주권을 교부하지 아니한 이상 주식양도의 효력이 발생하였다고 할 수 없고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s36] 원문: "회사가 성립될 때 발행된 6,300주에 대하여는 주권이 발행되었고" -/
  f1 : w.certIssued = some true
  /-- [s36] 원문: "원고들은 위 소외 2에게 주권은 전혀 교부하지 아니하고" -/
  f2 : w.delivered = some false

theorem holding (w : World) (hf : Findings w) : ¬ TransferOk w := by
  rintro (⟨h, _⟩ | ⟨_, h⟩)
  · rw [hf.f1] at h; cases h
  · rw [hf.f2] at h; cases h

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    certIssued := some true
    delivered := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 93다8719-2 — 검증용(사후 검증)

법원의 결론: 회사에 대한 관계에서 주식 양수인이 주주다
[s38] 원문: "위 소외 2가 193,700주(원고들로부터 취득한 113,700주와 그 후 증자로 취득한 80,000주를 합한 것)를 소유하고 있었음이 명백한바"

**미증명** (no_facts): 신주의 납입기일을 말하는 구절이 없고 양도 때나 그 뒤에 6월이 경과했다는 인정도 없다. 발행한 날(1985. 6. 28., 1986. 3. 4., 1987. 1. 27.경)은 있으나 납입기일이라고 적혀 있지 않다. 법원은 주권발행 전 주식은 의사의 합치만으로 양도된다고만 하고 6월 경과를 따지지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s36] 원문: "나머지 113,700주에 대하여는 주권이 발행되지 아니하였던바" -/
  f1 : w.certIssued = some false
  /-- [s36] 원문: "주식양도증서만을 교부하는 방법에 의하여 주식을 양도한 사실" -/
  f2 : w.transferMade = some true
  /-- [s15] 원문: "1987.9.7. 위 소외 2와 원고 2" -/
  f3 : w.transferOn = some 19870907

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.transferMade = some true ∧ w.certIssued = some false ∧ EraOk w := by
  exact ⟨hf.f2, hf.f1, Or.inl ⟨_, hf.f3, by decide⟩⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    certIssued := some false
    transferMade := some true
    transferOn := some 19870907 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.CorpNullity.Cases.C93Da8719
