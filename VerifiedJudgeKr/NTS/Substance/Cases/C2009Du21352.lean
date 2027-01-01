import VerifiedJudgeKr.NTS.Substance.Rules

/-!
# 대법원 2011-07-14 선고 2009두21352 (증여세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2011-07-14_2009두21352.md` (sha256 `3c5923c110871db5…`).
문장 대장: `docs/nts14/ledger/2009두21352.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Substance.Cases.C2009Du21352

namespace I1

/-!
## 쟁점 2009두21352-1 — 보정용

법원의 결론: 과세처분이 위법하다
[s10] 원문: "이 사건 증여세 과세처분이 위법하다고 판단하였는바, 앞서 본 규정과 법리에 비추어 보면 원심의 이러한 판단은 정당하고"

이 판결이 스스로 세운 법리로 증명함: bonus_share
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "실제주주들로부터 명의신탁받은" -/
  f1 : w.nameAgreement = true
  /-- [s10] 원문: "이익잉여금을 자본에 전입함에 따라" -/
  f2 : w.bonusShareFromRetained = true
  /-- [s10] 원문: "그 주식 수의 비율에 따라 배정된 무상주" -/
  f3 : w.allottedProRata = true

theorem holding (w : World) (hf : Findings w) : w.special ≠ some true → BonusShareNotDeemedGift w := by
  exact fun _ => ⟨hf.f1, hf.f2, hf.f3⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    nameAgreement := true,
    bonusShareFromRetained := true,
    allottedProRata := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Substance.Cases.C2009Du21352
