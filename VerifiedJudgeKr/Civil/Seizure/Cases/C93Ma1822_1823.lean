import VerifiedJudgeKr.Civil.Seizure.Rules

/-!
# 대법원 1994-03-16 선고 93마1822_1823 (압류및전부명령)

원문: precedent-kr `민사/대법원/대법원_1994-03-16_93마1822_1823.md` (sha256 `f9dda4ae37846820…`).
문장 대장: `docs/seiz246/ledger/93마1822_1823.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Seizure.Cases.C93Ma1822_1823

namespace I1

/-!
## 쟁점 93마1822_1823-1 — 보정용

법원의 결론: 전부명령은 효력이 있다(판결이 판단한 무효 사유가 서지 않는다)
[s8] 원문: "위와 같은 취지의 원심결정은 정당한 것으로 수긍이 되고"

**미증명** (no_facts): 전부명령의 송달과 확정, 피압류채권의 존부를 말하는 구절이 없다. 즉시항고 단계의 사건이라 법원도 사용자가 근로자에 대한 집행권원으로 자기에 대한 임금채권을 전부받을 수 있다는 데까지만 판단했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s7] 원문: "사용자의 임금채권에 관한 압류 및 전부명령이 허용되지 않는다고 풀이할 수도 없다" -/
  f1 : w.objections = [.selfDebtor]
  /-- [s7] 원문: "사용자의 임금채권에 관한 압류 및 전부명령" -/
  f2 : w.order = some .transfer

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.objections ≠ [] ∧ ∀ o, o ∈ w.objections → Rebutted w o := by
  refine ⟨by simp [hf.f1], ?_⟩
  intro o ho
  simp [hf.f1] at ho
  subst ho
  trivial

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    objections := [.selfDebtor]
    order := some .transfer }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Seizure.Cases.C93Ma1822_1823
