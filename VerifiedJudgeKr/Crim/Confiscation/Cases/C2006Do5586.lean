import VerifiedJudgeKr.Crim.Confiscation.Rules

/-!
# 대법원 2006-11-23 선고 2006도5586 (상법위반)

원문: precedent-kr `형사/대법원/대법원_2006-11-23_2006도5586.md` (sha256 `b8ec20d2f4a2c9a5…`).
문장 대장: `docs/confisc48/ledger/2006도5586.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.Confiscation.Cases.C2006Do5586

namespace I1

/-!
## 쟁점 2006도5586-1 — 보정용

법원의 결론: 이 피고인에게 이 몫의 몰수·추징을 할 수 있다(필요적이면 해야 한다)
[s10] 원문: "피고인으로부터 이를 몰수할 수 있다고 판단하였는바, 이는 앞서 본 법리에 따른 것으로서 옳고"

**미증명** (no_facts): 다툰 점은 수수할 의사가 없던 공소외 2가 범인에 드는 공범자인지다. 필요적 공범에 해당한다는 판단(s10)을 .accomplice로 받으면 쟁점이 값 선택으로 끝나므로 받지 않았다. 특별법이 이 돈의 몰수를 달리 정했는지도 판결문이 말하지 않는다(상법에 독직죄의 몰수 조항이 따로 있다).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "형법 제48조 제1항" -/
  f1 : w.basis = .code48
  /-- [s10] 원문: "이 사건 압수된 1억 원(증 제1호)" -/
  f2 : w.asset = some .tangible
  /-- [s7] 원문: "공소외 2에게 현금 1억 원을 공여한 사실을 인정한 다음" -/
  f3 : w.link = some .usedDuring
  /-- [s10] 원문: "이 사건 압수된 1억 원(증 제1호)" -/
  f4 : w.specified = some true
  /-- [s7] 원문: "이 사건 공소사실을 유죄로 인정한 제1심판결을 유지하였는바, 기록에 의하여 살펴보면, 원심의 이러한 사실인정과 판단은 옳은 것으로 수긍이 가고" -/
  f5 : w.crimeFact = some .convicted
  /-- [s10] 원문: "이 사건 압수된 1억 원(증 제1호)" -/
  f6 : w.state = some .present

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ObjectOk w ∧ NexusOk w ∧ w.state = some .present := by
  refine ⟨?_, Or.inl hf.f5, hf.f6⟩
  simp [ObjectOk, hf.f1, IsThing, hf.f2, Provided, hf.f3, hf.f4]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    asset := some .tangible
    specified := some true
    link := some .usedDuring
    crimeFact := some .convicted
    state := some .present }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.Confiscation.Cases.C2006Do5586
