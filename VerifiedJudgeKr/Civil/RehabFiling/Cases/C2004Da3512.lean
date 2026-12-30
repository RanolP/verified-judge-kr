import VerifiedJudgeKr.Civil.RehabFiling.Rules

/-!
# 대법원 2004-08-20 선고 2004다3512 (공사대금등·산재보험료등반환)

원문: precedent-kr `민사/대법원/대법원_2004-08-20_2004다3512_3529.md` (sha256 `4f2ff0d5a9bd6a38…`).
문장 대장: `docs/rehab152/ledger/2004다3512.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.RehabFiling.Cases.C2004Da3512

namespace I1

/-!
## 쟁점 2004다3512-1 — 검증용(사후 검증)

법원의 결론: 공익채권이다
[s15] 원문: "이 사건 미지급 공사대금채권이 회사정리법상의 공익채권에 해당된다고 판단한 것은, 위에서 본 법리와 기록에 비추어 볼 때 정당한 것으로 수긍이 가고"

**미증명** (rule_gap): 대가관계(a1)와 최고 뒤 30일 무확답(f2)은 있으나 bothOpen이 남는다. 매월 기성고에 따라 지급하기로 했어도 개시 당시 원고의 채무가 이행 완료되지 않았다는 판단([s15])이 이 사건에서 다툰 쟁점이라 그대로 받으면 순환이다. 이를 끌어낼 법리(공사는 원칙적으로 불가분이어서 전체 공사가 끝나지 않았으면 기성부분만 이행 완료되었다고 할 수 없다, [s14])가 규칙에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "피고 회사에 대하여 1998. 7. 6. 회사정리절차개시결정이 내려졌는데" -/
  f1 : w.act = .cra ∧ w.commence = some 19980706
  /-- [s12] 원문: "위 각 도급계약의 해제 및 이행 여부에 관하여 확답을 최고하였으나, 위 관리인은 위 최고에 대하여 30일 내에 확답하지 아니한 사실" -/
  f2 : w.noAnswer = some true

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.reciprocal → w.bothOpen = some true → CommonClaim w := by
  intro ha hb
  exact common_of_bilateral w ⟨ha, hb, Or.inr (Or.inr hf.f2)⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := .cra
    commence := some 19980706
    noAnswer := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.RehabFiling.Cases.C2004Da3512
