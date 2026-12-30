import VerifiedJudgeKr.Civil.Mortgage.Rules

/-!
# 대법원 2005-06-10 선고 2002다15412 (근저당권말소)

원문: precedent-kr `민사/대법원/대법원_2005-06-10_2002다15412_15429.md` (sha256 `28a692cd035151d8…`).
문장 대장: `docs/mort360/ledger/2002다15412.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Mortgage.Cases.C2002Da15412

namespace I1

/-!
## 쟁점 2002다15412-1 — 보정용

법원의 결론: 근저당권이 채권과 함께 이전되었다
[s12] 원문: "원심의 이와 같은 사실인정과 판단은 수긍이 가고, 거기에 상고이유에서 주장하는 바와 같이 채증법칙을 위반하여 사실을 잘못 인정하거나 근저당권의 양도에 있어서 물상보증인의 동의에 관한 법리를 오해한 위법이 있다고 볼 수 없다"

**미증명** (no_facts): 근저당권의 이전에는 피담보채권의 확정이나 계약상 지위의 이전이 필요한데, 판결문은 "확정된 피담보채권의 양도통지"(s11)라고만 하고 무슨 사건으로 언제 확정되었는지 말하지 않는다. 설정계약의 지위를 통째로 넘겼다는 구절도 없다. 채권·근저당권의 양도와 이전등기가 있었다는 부분만 증명한다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "이 사건 각 근저당권과 그 피담보채권을 모두 양도하고" -/
  f1 : w.claimAssigned = some true
  /-- [s14] 원문: "이 사건 각 근저당권과 그 피담보채권을 모두 양도하고" -/
  f2 : w.mortgageAssigned = some true
  /-- [s20] 원문: "이 사건 각 근저당권이전의 부기등기인 판시 제3, 4등기" -/
  f3 : w.transferRegistered = some true
  /-- [s14] 원문: "채권최고액의 범위 안에서" -/
  f4 : w.kind = some .keun

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.claimAssigned = some true ∧ w.mortgageAssigned = some true ∧ w.transferRegistered = some true := by
  exact ⟨hf.f1, hf.f2, hf.f3⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    claimAssigned := some true
    mortgageAssigned := some true
    transferRegistered := some true
    kind := some .keun }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2002다15412-2 — 보정용

법원의 결론: 근저당권의 소멸(말소)을 구할 수 없다
[s16] 원문: "가사 공사대금채권이 소멸하였다 하여도 그것만으로 이 사건 각 근저당권의 피담보채권이 소멸하였다고 할 수도 없다고 하겠다"

**미증명** (rule_gap): 규칙은 변제 범위로만 소멸을 정하고, 포괄근저당 약정의 해석으로 구상금채권이 피담보채권에 드는지, 한 채권이 소멸해도 다른 피담보채권이 남는지를 담지 않는다. 구상금채권이 피담보채권에 포함된다는 판단(s16)을 covered로 받으면 다툰 점을 전제로 받는 순환이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "채권최고액의 범위 안에서" -/
  f1 : w.kind = some .keun
  /-- [s14] 원문: "이 사건 각 근저당권과 그 피담보채권을 모두 양도하고" -/
  f2 : w.claimAssigned = some true
  /-- [s14] 원문: "이 사건 각 근저당권과 그 피담보채권을 모두 양도하고" -/
  f3 : w.mortgageAssigned = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    kind := some .keun
    claimAssigned := some true
    mortgageAssigned := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.Mortgage.Cases.C2002Da15412
