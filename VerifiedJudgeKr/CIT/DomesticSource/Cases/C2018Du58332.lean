import VerifiedJudgeKr.CIT.DomesticSource.Rules

/-!
# 대법원 2022-05-12 선고 2018두58332 (소득금액변동통지취소)

원문: precedent-kr `세무/대법원/대법원_2022-05-12_2018두58332.md` (sha256 `115df33ea34e385e…`).
문장 대장: `docs/cit93/ledger/2018두58332.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.DomesticSource.Cases.C2018Du58332

namespace I1

/-!
## 쟁점 2018두58332-1 — 검증용(사후 검증)

법원의 결론: 과세(원천징수 포함)가 적법하다
[s17] 원문: "법리 등을 오해하여 판결에 영향을 미친 잘못이 없다"

이 판결이 스스로 세운 법리로 증명함: branch_thin_cap, pe_bears_interest
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "원고 본점에 대한 배당으로 소득처분하고" -/
  f1 : w.asserted = .dividend
  /-- [s10] 원문: "호주국에 본점을 두고 국내에 지점(이하 ‘원고 지점’이라고 한다)을 개설하여 금융업을 영위" -/
  f2 : w.branchBorrower = true
  /-- [s11] 원문: "원고 본점으로부터 차입한 돈" -/
  f3 : w.lenderHeadOffice = true
  /-- [s11] 원문: "원고 본점의 출자지분의 6배를 초과한 부분에 대한 각 지급이자" -/
  f4 : w.overDebtMultiple = true
  /-- [s21] 원문: "한·호주 조세조약 제11조 제6항 단서에 따라" -/
  f5 : w.claimed = some .australia
  /-- [s21] 원문: "이 사건 지급이자는 원고 지점이 차입금에 대한 이자로 원고 본점에 지급한 것" -/
  f6 : w.interestPaidByPE = true

theorem holding (w : World) (hf : Findings w) : HeadOfficeInterestSource w := by
  exact ⟨⟨hf.f2, hf.f3, hf.f4⟩, hf.f5, hf.f6⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    asserted := .dividend
    branchBorrower := true
    lenderHeadOffice := true
    overDebtMultiple := true
    claimed := some .australia
    interestPaidByPE := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.DomesticSource.Cases.C2018Du58332
