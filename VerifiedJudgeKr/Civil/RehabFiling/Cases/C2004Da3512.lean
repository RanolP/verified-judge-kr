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
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "피고 회사에 대하여 1998. 7. 6. 회사정리절차개시결정이 내려졌는데" -/
  f1 : w.act = .cra ∧ w.commence = some 19980706
  /-- [s12] 원문: "위 각 도급계약의 해제 및 이행 여부에 관하여 확답을 최고하였으나, 위 관리인은 위 최고에 대하여 30일 내에 확답하지 아니한 사실" -/
  f2 : w.noAnswer = some true
  /-- [s12] 원문: "위 회사정리개시결정 전에 발생한 위 각 공사의 기성공사대금 중 지급받지 못한 금원" -/
  f3 : w.progressPay = some true
  /-- [s15] 원문: "매월 1회씩 그 기성고에 따라 지급하기로 약정한 것이라고 보일 뿐, 중간공정(예컨대, 제작, 도장, 운송, 설치기성 등)을 완료할 때마다 완성된 부분의 기성고를 확정하고 그에 대한 공사대금을 지급하기로 한 것으로는 보이지 아니하므로" -/
  f4 : w.stagePriced = some false
  /-- [s12] 원문: "그 후 피고 회사의 관리인은 원고와 사이에 위 각 공사에 대하여 계약금액 및 공사기간을 변경하는 공사도급계약을 체결한 사실" -/
  f5 : w.workAmended = some true

theorem holding (w : World) (hf : Findings w) : CommonClaim w := by
  refine Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl ?_))))))))))))))
  exact ⟨hf.f3, hf.f4, hf.f5⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := .cra
    commence := some 19980706
    noAnswer := some true
    progressPay := some true
    stagePriced := some false
    workAmended := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.RehabFiling.Cases.C2004Da3512
