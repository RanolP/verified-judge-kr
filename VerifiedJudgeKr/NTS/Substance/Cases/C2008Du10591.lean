import VerifiedJudgeKr.NTS.Substance.Rules

/-!
# 대법원 2011-04-14 선고 2008두10591 (취득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2011-04-14_2008두10591.md` (sha256 `0c0802676525cef0…`).
문장 대장: `docs/nts14/ledger/2008두10591.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Substance.Cases.C2008Du10591

namespace I1

/-!
## 쟁점 2008두10591-1 — 보정용

법원의 결론: 과세처분(또는 과세관청의 처리)이 적법하다
[s11] 원문: "대한해운이 그 계약의 실질적인 당사자라고 할 것임에도"

**미증명** (rule_gap): 명목회사·자금·업무 관장 사실은 있으나 이 사실에서 실질 당사자를 끌어내는 일반 법리가 없다. 법원의 "명의상의 당사자일 뿐 ... 실질적인 당사자" 판단은 결론 자체다. 2008두8499 법리는 조세회피 목적까지 요구하는데 이 판결은 그 말을 하지 않는다(2012. 1. 19.의 뒤 법리이기도 하다).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "아무런 인적 조직과 물적 시설을 갖지 않는" -/
  f1 : w.holderNoStaff = true
  /-- [s10] 원문: "이 사건 각 국적취득조건부 나용선계약’이라 한다)을 체결하였고" -/
  f2 : .holder ∈ w.titled
  /-- [s10] 원문: "자신의 해운사업에 사용한" -/
  f3 : .behind ∈ w.operated
  /-- [s10] 원문: "대한해운이 레비뉴 트렌드 등에 용선료를 지급하면" -/
  f4 : .behind ∈ w.funded
  /-- [s10] 원문: "그 업무 일체를 대한해운이 관장한" -/
  f5 : .behind ∈ w.managed

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    titled := [.holder],
    operated := [.behind],
    funded := [.behind],
    managed := [.behind],
    holderNoStaff := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Substance.Cases.C2008Du10591
