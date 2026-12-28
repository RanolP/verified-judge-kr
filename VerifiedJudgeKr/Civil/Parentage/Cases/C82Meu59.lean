import VerifiedJudgeKr.Civil.Parentage.Rules

/-!
# 대법원 1983-07-12 선고 82므59 (친생부인)

원문: precedent-kr `가사/대법원/대법원_1983-07-12_82므59.md` (sha256 `7cee5a7c193c908e…`).
문장 대장: `docs/parent847/ledger/82므59.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Parentage.Cases.C82Meu59

namespace I1

/-!
## 쟁점 82므59-1 — hold-out(사후 검증)

법원의 결론: 친생부인의 소를 거치지 않고 다툴 수 있다
[s31] 원문: "위 제844조의 추정이 미치지 아니하고 따라서 친자관계부존재 확인소송을 제기할 수 있다고 보아야 할 것인데"

**미증명** (no_facts): 가출·별거와 출생일(1944. 1. 15.)은 '청구인의 주장에 의하면'이라고 한 주장일 뿐 법원이 인정한 사실이 아니다(s12, s28-s30). 법원은 주장 자체를 기준으로 추정이 미치지 않는다고 보고 본안 심리를 위해 제1심에 환송했다. 포태 무렵의 생활(living)을 인정한 구절이 없어 PresumptionOff를 끌어낼 수 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s33] 원문: "친생자관계 부존재확인을 구하는 이 사건 심판청구" -/
  f1 : w.suit = some .nonParentage
  /-- [s10] 원문: "1은 1931.5.30 혼인신고를 마친 법률상의 부부였다가" -/
  f2 : w.marriedOn = some 19310530
  /-- [s10] 원문: "1980.2.29 수원지방법원에서의 이혼심판확정에 따라" -/
  f3 : w.marriageEnded = some 19800229

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    suit := some .nonParentage
    marriedOn := some 19310530
    marriageEnded := some 19800229 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Parentage.Cases.C82Meu59
