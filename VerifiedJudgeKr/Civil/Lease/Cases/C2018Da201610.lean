import VerifiedJudgeKr.Civil.Lease.Rules

/-!
# 대법원 2018-06-19 선고 2018다201610 (추심금)

원문: precedent-kr `민사/대법원/대법원_2018-06-19_2018다201610.md` (sha256 `a459756590313870…`).
문장 대장: `docs/lease3/ledger/2018다201610.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Lease.Cases.C2018Da201610

namespace I1

/-!
## 쟁점 2018다201610-1 — 검증용(사후 검증)

법원의 결론: 임차인이 그 권리(대항력·우선변제권·최우선변제권)를 주장할 수 있다
[s16] 원문: "이러한 원심의 판단에 상고이유 주장과 같이 민법 제349조 제2항, 제451조 제1항, 구 주택임대차법 제3조 제3항의 효력에 관한 법리를 오해하여 판결에 영향을 미친 잘못이 없다"

**미증명** (no_facts): OppRequisites w에는 인도일·주민등록일과 양수인의 소유권 취득일(EffectiveBefore)이 필요한데, 판결문에는 원심이 '소외 1은 이 사건 아파트에 관하여 대항력 있는 임차인'이라고 본 결론만 있고 인도, 주민등록, 소외 2의 소유권 취득일을 말하는 구절이 없다. '대항력 있는 임차인'은 결론 자체여서 판단 전제로 받지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "임대차보증금반환채권의 채무자이자 임대인인 피고" -/
  f1 : w.leased = true
  /-- [s14] 원문: "소외 1은 이 사건 아파트에 관하여" -/
  f2 : w.premises = .dwelling

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Housing w := by
  exact Or.inl hf.f2

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  World.base

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Lease.Cases.C2018Da201610
