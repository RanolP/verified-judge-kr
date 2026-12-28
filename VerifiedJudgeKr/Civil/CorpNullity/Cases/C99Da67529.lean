import VerifiedJudgeKr.Civil.CorpNullity.Rules

/-!
# 대법원 2000-03-23 선고 99다67529 (주주권확인등)

원문: precedent-kr `민사/대법원/대법원_2000-03-23_99다67529.md` (sha256 `f6ea1be585c8b5d5…`).
문장 대장: `docs/corpnull429/ledger/99다67529.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.CorpNullity.Cases.C99Da67529

namespace I1

/-!
## 쟁점 99다67529-1 — 보정용

법원의 결론: 주권발행 전 주식 양도가 회사에 효력이 있다
[s9] 원문: "주권 교부나 명의개서 여부와 상관없이 피고 1의 이 사건 주식의 양도 의사표시만으로 원고에게 양도되어 증여의 이행이 완료되었다고 할 것이니"

**미증명** (no_facts): 양도한 날을 말하는 구절이 없어, 6월 경과 단서의 시행(1984. 9. 1.) 뒤의 양도인지 또는 그때까지 주권이 발행되지 않았는지를 전제로 적을 수 없다(부칙 제6조의 한계, 87다카2316). 주권 미발행과 6월 경과 뒤의 양도라는 점만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "이 사건 주식의 양도 당시는 피고 회사의 성립일로부터 6월이 경과한 후이고" -/
  f1 : w.sixPassed = some true
  /-- [s9] 원문: "주권이 발행되기 전이어서" -/
  f2 : w.certIssued = some false

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.certIssued = some false ∧ AfterSix w := by
  exact ⟨hf.f2, Or.inl hf.f1⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    sixPassed := some true
    certIssued := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 99다67529-2 — 보정용

법원의 결론: 회사에 대한 관계에서 주식 양수인이 주주다
[s14] 원문: "이 사건 주식을 양수한 그 제3자가 이 사건 주식의 주주가 될 수는 없는 것이어서 원고에게 이 사건 주식의 주주권을 귀속시키는 것이 불가능한 상태가 되었다고 할 수 없다"

**미증명** (no_facts): 양도한 날을 말하는 구절이 없어, 6월 경과 단서의 시행(1984. 9. 1.) 뒤의 양도인지 또는 그때까지 주권이 발행되지 않았는지를 전제로 적을 수 없다(부칙 제6조의 한계, 87다카2316). 양도의 합의, 주권 미발행, 6월 경과 뒤의 양도라는 점만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "이 사건 주식의 양도 당시는 피고 회사의 성립일로부터 6월이 경과한 후이고" -/
  f1 : w.sixPassed = some true
  /-- [s9] 원문: "주권이 발행되기 전이어서" -/
  f2 : w.certIssued = some false
  /-- [s9] 원문: "피고 1의 이 사건 주식의 양도 의사표시만으로 원고에게 양도되어" -/
  f3 : w.transferMade = some true

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.transferMade = some true ∧ w.certIssued = some false ∧ AfterSix w := by
  exact ⟨hf.f3, hf.f2, Or.inl hf.f1⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    sixPassed := some true
    certIssued := some false
    transferMade := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.CorpNullity.Cases.C99Da67529
