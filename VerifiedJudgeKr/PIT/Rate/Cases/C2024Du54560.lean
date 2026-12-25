import VerifiedJudgeKr.PIT.Rate.Rules

/-!
# 대법원 2026-03-12 선고 2024두54560 (양도소득세경정거부처분취소[분양권을 고려하여 중과세율을 적용한 양도소득세 경정거부처분의 취소를 구하는 사건][분양권을 고려하여 중과세율을 적용한 양도소득세 경정거부처분의 취소를 구하는 사건])

원문: precedent-kr `세무/대법원/대법원_2026-03-12_2024두54560.md` (sha256 `30257c6a52e6e77c…`).
문장 대장: `docs/pit104/ledger/2024두54560.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Rate.Cases.C2024Du54560

namespace I1

/-!
## 쟁점 2024두54560-1 — 검증용(사후 검증)

법원의 결론: 처분이 적용한 세율 구분을 적용할 수 없다(위법)
[s34] 원문: "원고가 이 사건 분양권을 청약당첨일부터 보유하였음을 전제로 한 이 사건 처분은 위법하다고 판단하였다"

이 판결이 스스로 세운 법리로 증명함: presale_contract_date
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "이 사건 양도에 관하여 1세대 3주택(2주택 및 1분양권)의 중과세율을 적용한 양도소득세 133,399,162원을 신고ㆍ납부하였다" -/
  f1 : w.applied = .multiHouse 3
  /-- [s10] 원문: "2021. 9. 30. 이 사건 종전 주택을 5억 4,500만 원에 양도" -/
  f2 : w.transferDate = some 20210930
  /-- [s10] 원문: "2021. 4. 29. 군포시 (주소 2 생략), (동호수 2 생략)을 취득하였다가 2021. 9. 30. 이 사건 종전 주택을" -/
  f3 : w.houses = some 2
  /-- [s11] 원문: "2021. 10. 1. 그에 관한 분양계약을 체결하였다" -/
  f4 : w.presaleContracts = [20211001]
  /-- [s10] 원문: "이 사건 종전 주택을 5억 4,500만 원에 양도" -/
  f5 : w.asset = .realEstate
  /-- [s10] 원문: "이 사건 종전 주택을 5억 4,500만 원에 양도" -/
  f6 : w.housing = true

theorem holding (w : World) (hf : Findings w) : ¬ Applies w := by
  rw [applies_multiHouse hf.f1]
  exact not_multiHouse_of_few hf.f3 hf.f2 (by simp [units, hf.f4])

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    applied := .multiHouse 3
    transferDate := some 20210930
    houses := some 2
    presaleContracts := [20211001]
    asset := .realEstate
    housing := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Rate.Cases.C2024Du54560
