import VerifiedJudgeKr.Gift.NomineeTrust.Rules

/-!
# 대법원 2011-07-14 선고 2009두21352 (증여세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2011-07-14_2009두21352.md` (sha256 `3c5923c110871db5…`).
문장 대장: `docs/gift45/ledger/2009두21352.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.NomineeTrust.Cases.C2009Du21352

namespace I1

/-!
## 쟁점 2009두21352-1 — 보정용

법원의 결론: 증여의제가 성립하지 않는다(과세 위법)
[s10] 원문: "무상주에 대하여는 구 상증세법 제45조의2 제1항 본문에 의한 증여의제 규정이 적용되지 아니한다고 보아 피고들의 이 사건 증여세 과세처분이 위법하다고 판단하였는바, 앞서 본 규정과 법리에 비추어 보면 원심의 이러한 판단은 정당하고"

이 판결이 스스로 세운 법리로 증명함: bonus_issue_earnings
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세 및 증여세법(2007. 12. 31. 법률 제8828호로 개정되기 전의 것) 제45조의2 제1항" -/
  f1 : w.lawBefore = some 8828
  /-- [s10] 원문: "위 회사의 주식에 그 주식 수의 비율에 따라 배정된 무상주" -/
  f2 : w.asset = .share
  /-- [s10] 원문: "금호개발상사 주식회사가 이익잉여금을 자본에 전입함에 따라 원고들이 소외인 등 실제주주들로부터 명의신탁받은 위 회사의 주식에 그 주식 수의 비율에 따라 배정된 무상주" -/
  f3 : w.origin = .bonusIssue

theorem holding (w : World) (hf : Findings w) : ¬ w.severed → Repeated w := by
  intro hs
  exact Or.inl (by simpa [hf.f3] using hs)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 8828
    asset := .share
    origin := .bonusIssue }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.NomineeTrust.Cases.C2009Du21352
