import VerifiedJudgeKr.CIT.Interest.Rules

/-!
# 대법원 1997-02-11 선고 96누4886 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1997-02-11_96누4886.md` (sha256 `af21a46041a869e6…`).
문장 대장: `docs/cit28/ledger/96누4886.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Interest.Cases.C96Nu4886

namespace I1

/-!
## 쟁점 96누4886-1 — hold-out(사후 검증)

법원의 결론: 손금불산입 대상에 해당하지 않는다
[s10] 원문: "비업무용 부동산에 해당하지 아니한다고 판단하였는바, 원심의 위와 같은 판단은 앞서 본 법리에 비추어 정당하다"

이 판결이 스스로 세운 법리로 증명함: permit_land
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "이 사건 토지들을 1개월 내에 매수할 것을 조건으로 한 입지지정 및 입주계약 통보를 받고, 그에 따라" -/
  f1 : w.permitConditionLand = true
  /-- [m1] 원문: "구 법인세법(1990. 12. 31. 법률 제4282호로 개정되기 전의 것)" -/
  f2 : w.lawBefore = some 4282

theorem holding (w : World) (hf : Findings w) : ¬ RealtyTargetExceptPermit w := by
  intro h
  exact h.2 ⟨hf.f1, Or.inr ⟨4282, hf.f2, by decide⟩⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    permitConditionLand := true
    lawBefore := some 4282 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.Interest.Cases.C96Nu4886
