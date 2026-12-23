import VerifiedJudgeKr.LocalTax.Metro.Rules

/-!
# 대법원 1997-10-14 선고 97누9253 (등록세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1997-10-14_97누9253.md` (sha256 `a1737e63ef1e3ecf…`).
문장 대장: `docs/metro13/ledger/97누9253.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Metro.Cases.C97Nu9253

namespace I1

/-!
## 쟁점 97누9253-1 — hold-out(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s9] 원문: "원고가 주장사실을 입증하기 위하여 제출한 증거가 신빙성이 있는 증거인지의 여부를 심리하여 그 결과에 따라 이 사건 부동산의 취득이 등록세 중과세의 요건에 해당되는지를 판단하였어야 할 것임에도 이에 이르지 아니한 채"

**미증명** (court_undetermined): 대법원은 부동산 취득과 지점 설치 사이의 관련성(`related`)을 심리하지 않았다는 이유로 원심을 파기환송했고, 중과 여부의 결론을 내지 않았다. 판매점이 인적·물적 설비를 갖춘 사업장이라는 것은 파기된 원심의 판단이어서 `branchSubstance`로 받지 않았다. 부동산 소재지를 적은 문장도 없다(피고 표시뿐이다).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (10개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.decreeBefore = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f3 : w.decreeAsOf = none
  /-- [m1] 원문: "지방세법 제138조 제1항 제3호, 지방세법시행령 제102조 제2항" -/
  f4 : w.basis = .metroCorp
  /-- [s15] 원문: "원고의 이 사건 사업장의 설치가 등록세의 중과세 요건을 충족하는 한" -/
  f5 : w.tax = .registration
  /-- [s15] 원문: "원고가 이 사건 부동산에 사업장을 설치한 일자는 1995. 1. 20.로서" -/
  f6 : w.eventKind = .branch
  /-- [s15] 원문: "원고가 이 사건 부동산에 사업장을 설치한 일자는 1995. 1. 20.로서" -/
  f7 : w.eventDate = some 19950120
  /-- [s7] 원문: "원고가 1994. 8. 10. 이 사건 부동산을 매수하여" -/
  f8 : w.acqDate = some 19940810
  /-- [s7] 원문: "같은 해 9. 23. 소유권이전등기를 하고" -/
  f9 : w.regDate = some 19940923
  /-- [s7] 원문: "1995. 1. 16. 서대문세무서에 이 사건 부동산의 소재지를 사업장 소재지로 한 사업자등록을 하였으며" -/
  f10 : w.branchRegistered = some true

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : BeforeEvent w := by
  exact ⟨19950120, 19940810, hf.f7, hf.f8, by decide⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    eventKind := .branch
    eventDate := some 19950120
    acqDate := some 19940810
    regDate := some 19940923
    branchRegistered := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.Metro.Cases.C97Nu9253
