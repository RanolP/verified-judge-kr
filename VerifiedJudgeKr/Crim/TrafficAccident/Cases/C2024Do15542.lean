import VerifiedJudgeKr.Crim.TrafficAccident.Rules

/-!
# 대법원 2025-03-13 선고 2024도15542 (업무상과실치상[작업수행에 수반하여 건설기계를 이동시키던 중 피해자가 상해를 입은 사건])

원문: precedent-kr `형사/대법원/대법원_2025-03-13_2024도15542.md` (sha256 `54b033a58cbf153a…`).
문장 대장: `docs/traffic3/ledger/2024도15542.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.TrafficAccident.Cases.C2024Do15542

namespace I1

/-!
## 쟁점 2024도15542-1 — 검증용(사후 검증)

법원의 결론: 공소를 제기할 수 없다(공소기각 사유)
[s13] 원문: "이러한 원심의 판단은 앞서 본 법리에 따른 것으로서 정당하고"

**미증명** (no_facts): 판결문에 굴착기가 보험·공제에 가입되어 있었다는 문장도 처벌불원 의사를 말하는 문장도 없다. 원심이 '제4조 제1항 본문의 특례 규정이 적용된다고 보아' 공소를 기각했다는 구절뿐이어서 policies의 원소와 art4Policy 판단을 옮길 수 없다. 대상 범죄 요건(Covered)과 문제 된 단서 사유가 없다는 점만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "피고인이 ‘차’인 굴착기를 운전하여 후진하다가 피해자에게 상해를 입게 한 것인 이상" -/
  f1 : w.accusedDrove = true
  /-- [s12] 원문: "피고인이 ‘차’인 굴착기를 운전하여 후진하다가 피해자에게 상해를 입게 한 것인 이상" -/
  f2 : w.whileDriving = true
  /-- [s12] 원문: "피해자로 하여금 상해를 입게 하였다는 이 사건 공소사실" -/
  f3 : w.charge = .injury
  /-- [판결문 전체] 해당 표기가 없다. -/
  f4 : w.raised = none

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Covered w ∧ RaisedFail4 w := by
  refine ⟨⟨hf.f1, Or.inl hf.f2, Or.inl hf.f3⟩, ?_⟩
  simp [RaisedFail4, hf.f4]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  World.base

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.TrafficAccident.Cases.C2024Do15542
