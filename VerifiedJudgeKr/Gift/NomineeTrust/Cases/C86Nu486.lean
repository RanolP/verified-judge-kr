import VerifiedJudgeKr.Gift.NomineeTrust.Rules

/-!
# 대법원 1987-04-28 선고 86누486 (증여세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1987-04-28_86누486.md` (sha256 `fdc391407e33491f…`).
문장 대장: `docs/gift45/ledger/86누486.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.NomineeTrust.Cases.C86Nu486

namespace I1

/-!
## 쟁점 86누486-1 — hold-out(사후 검증)

법원의 결론: 증여의제가 성립한다(과세 적법)
[s17] 원문: "이와 같은 사정이 있다 하여 증여의제에 관한 위 법조의 적용이 배제될 수는 없다 할 것이고"

**미증명** (rule_conflict): 법원은 실질소유자가 명의자의 승낙을 받아 회원명부에 등재한 이상 제32조의2 제1항의 적용이 배제될 수 없다고 했다(s17). 그러나 규칙은 뒤의 판례(86누341, 88누2755)에 따라 골프회원권 같은 계약상 장부 기재 채권을 대상 재산(Target)에서 빼고 회원명부 기재를 등기등(Recorded)으로 보지 않는다. 인정사실(asset = .contractualClaim, record = .contractualList, 등재일 1983.10.8)에 규칙을 적용하면 ¬ Deemed w가 나와 법원과 반대다. 이 판결은 골프회원권이 등기등을 요하는 재산인지를 판단하지 않았다(상고이유는 부득이한 사정과 과세 후 환원만 다투었다).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (8개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [s8] 원문: "1983.10.7 소외 이성우로부터 이 사건 뉴코리아칸트리 구락부 골프회원권을 취득하여 같은달 8 이를 소외 회사의 부사장인 원고명의로 회원명부에 등재한 사실" -/
  f2 : w.regDate = some 19831008
  /-- [s8] 원문: "이 사건 뉴코리아칸트리 구락부 골프회원권" -/
  f3 : w.asset = .contractualClaim
  /-- [s17] 원문: "회원명부에 이를 원고명의로 등재한" -/
  f4 : w.record = .contractualList
  /-- [s17] 원문: "원고의 승낙을 받아 회원명부에 이를 원고명의로 등재한" -/
  f5 : w.consent = some true
  /-- [s9] 원문: "소외 회사는 1985.5.24자로 위 회원권을 소외 회사명의로 환원한 사실" -/
  f6 : w.returnKind = .assetToTrustor
  /-- [s9] 원문: "소외 회사는 1985.5.24자로 위 회원권을 소외 회사명의로 환원한 사실" -/
  f7 : w.returnDate = some 19850524
  /-- [s18] 원문: "이 사건 골프회원권의 명의가 이 사건 과세처분 후에 원고로부터 실소유자인 소외회사 명의로 환원되었다" -/
  f8 : w.assessedBeforeReturn = true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s17] 원문: "이 사건 골프회원권의 실질적 소유자인 소외회사" -/
  a1 : w.ownerDiffers

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : Has w 3474 19820101 ∧ w.ownerDiffers := by
  refine ⟨?_, ha.a1⟩
  simp only [Has, hf.f1, hf.f2]
  exact Or.inr (by decide)

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    regDate := some 19831008
    asset := .contractualClaim
    record := .contractualList
    consent := some true
    returnKind := .assetToTrustor
    returnDate := some 19850524
    assessedBeforeReturn := true
    ownerDiffers := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.NomineeTrust.Cases.C86Nu486
