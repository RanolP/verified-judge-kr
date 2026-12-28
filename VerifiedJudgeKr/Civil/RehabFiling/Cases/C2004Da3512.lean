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

**미증명** (rule_gap): 법원은 상대방의 최고에 관리인이 30일 안에 확답하지 않아([s12]) 해제권을 포기하고 이행을 선택한 것으로 간주된다는 법리(제103조 제2항, [s14])로 공익채권이라고 했다. Bilateral에는 elected와 noRescission만 있고 이 간주가 없다. 확답하지 않은 사실을 elected로 옮기면 구절보다 더 말하는 것이고, 심리를 위한 관계인집회가 끝날 때까지 해제하지 않았다는 구절도 없다. 또 기성부분이 있어도 원고의 채무가 이행 완료되지 않았다는 판단([s15])은 다툰 쟁점이어서 bothOpen으로 받지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "피고 회사에 대하여 1998. 7. 6. 회사정리절차개시결정이 내려졌는데" -/
  f1 : w.act = .cra ∧ w.commence = some 19980706

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s14] 원문: "도급계약은 수급인의 일의 완성의무와 도급인의 대금지급의무가 상호 대등한 대가관계에 있는 채무를 부담하는 계약" -/
  a1 : w.reciprocal

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := .cra
    commence := some 19980706
    reciprocal := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.RehabFiling.Cases.C2004Da3512
