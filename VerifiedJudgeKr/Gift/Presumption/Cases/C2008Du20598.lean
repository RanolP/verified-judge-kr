import VerifiedJudgeKr.Gift.Presumption.Rules

/-!
# 대법원 2010-07-22 선고 2008두20598 (증여세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2010-07-22_2008두20598.md` (sha256 `64b8ff0054d844ce…`).
문장 대장: `docs/gift44/ledger/2008두20598.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.Presumption.Cases.C2008Du20598

namespace I1

/-!
## 쟁점 2008두20598-1 — 보정용

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s16] 원문: "과세관청이 원고의 직계존속이나 배우자 등에게 증여할 만한 재력이 있는지를 증명하였는지 여부에 관하여 나아가 살펴보지 아니한 채 이 사건 처분이 적법하다고 판단하고 말았으니"

**미증명** (court_undetermined): 대법원은 증여자의 재력에 관한 과세관청의 증명책임이 개정 뒤에도 남아 있다는 법리만 밝히고, 원심이 그 증명 여부(donorWealth)를 살피지 않았다는 이유로 파기환송했다. 추정이 성립하는지에 관한 결론은 내지 않았다. 원고에게 자력이 없다는 것은 원심의 판단을 소개한 구절('달리 이 사건 부동산 취득자금을 취득할 만한 자력이 없다고 보인다는 이유만으로')뿐이고 대법원이 스스로 인정하거나 수긍한 구절이 없어 판단 전제로 받지 않았다. 납득할 만한 출처 입증 여부, 취득일, 취득가액, 영 제34조 제1항의 입증 금액도 판결문에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [m3] 원문: "구 상속세 및 증여세법(2010. 1. 1. 법률 제9916호로 개정되기 전의 것) 제45조 제1항" -/
  f1 : w.statute = .inheritanceGiftTaxAct
  /-- [s16] 원문: "이 사건 부동산 취득자금" -/
  f2 : w.fundKind = .acquisition

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  World.base

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.Presumption.Cases.C2008Du20598
