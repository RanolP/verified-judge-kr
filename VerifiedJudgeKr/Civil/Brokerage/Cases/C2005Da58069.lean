import VerifiedJudgeKr.Civil.Brokerage.Rules

/-!
# 대법원 2006-04-27 선고 2005다58069 (전부금)

원문: precedent-kr `민사/대법원/대법원_2006-04-27_2005다58069.md` (sha256 `ecb76008a7b71ee8…`).
문장 대장: `docs/broker33/ledger/2005다58069.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Brokerage.Cases.C2005Da58069

namespace I1

/-!
## 쟁점 2005다58069-1 — 보정용

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s114] 원문: "원고에게 지는 손해배상책임이 피고의 공제금 지급대상이 되는지 여부를 판단하였어야 할 것인데도, 원심은 위와 같은 사정에 대하여 전혀 심리하지 아니한 채"

**미증명** (court_undetermined): 법률이 공제의 대상에서 사무소 제공 책임을 뺀 근거가 되지는 않는다고 했으나, 이 공제계약이 그 책임도 보장하는지(placePooled)는 공제 운영의 실제와 당사자의 의사 등을 더 심리하라며 파기환송했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "자기의 중개사무소를 다른 사람의 중개행위의 장소로 제공한 자" -/
  f1 : w.placeProvided = some true
  /-- [s10] 원문: "2에게 공인중개사 자격증을 대여하여" -/
  f2 : w.actor = some .outsider
  /-- [s12] 원문: "거래당사자인 원고에게 재산상의 손해를 발생시켰으므로" -/
  f3 : w.victim = some .party

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s12] 원문: "원고에게 재산상의 손해를 발생시켰으므로" -/
  a1 : w.damage

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : w.placeProvided = some true ∧ w.actor = some .outsider ∧ w.victim = some .party ∧ w.damage := by
  exact ⟨hf.f1, hf.f2, hf.f3, ha.a1⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    placeProvided := some true
    actor := some .outsider
    victim := some .party
    damage := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Brokerage.Cases.C2005Da58069
