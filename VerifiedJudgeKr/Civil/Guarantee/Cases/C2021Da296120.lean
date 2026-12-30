import VerifiedJudgeKr.Civil.Guarantee.Rules

/-!
# 대법원 2022-03-17 선고 2021다296120 (사해행위취소)

원문: precedent-kr `민사/대법원/대법원_2022-03-17_2021다296120.md` (sha256 `7f28bd5d61456be3…`).
문장 대장: `docs/guar428/ledger/2021다296120.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Guarantee.Cases.C2021Da296120

namespace I1

/-!
## 쟁점 2021다296120-1 — 보정용

법원의 결론: 방식을 갖추지 못해 보증의 효력이 없다
[s22] 원문: "원심의 위와 같은 판단에 상고이유 주장과 같이 등기의 추정력, 처분문서와 의사표시 해석에 관한 법리오해 등의 잘못이 없다"

**미증명** (other): 순환. 다툰 점이 근저당권설정계약서 등에 보증의 의사가 표시되었는지이고 원심의 답(보증의사를 표시하였다고 볼 수 없다)이 곧 평가 술어 ¬ expresses다. 이를 판단 전제로 받지 않았다. 보증계약일과 서명·날인에 관한 인정도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s16] 원문: "소외인은 2008. 7.경부터 이 사건 과일가게를 운영하면서" -/
  f1 : w.debtorEnterprise = true
  /-- [s19] 원문: "13,423,500원 상당의 물품대금" -/
  f2 : w.moneyDebt = true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    debtorEnterprise := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Guarantee.Cases.C2021Da296120
