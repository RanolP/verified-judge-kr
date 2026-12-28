import VerifiedJudgeKr.Civil.CorpNullity.Rules

/-!
# 대법원 2010-04-29 선고 2009다88631 (영업등양도·양수계약무효확인)

원문: precedent-kr `민사/대법원/대법원_2010-04-29_2009다88631.md` (sha256 `733471c8eb55099b…`).
문장 대장: `docs/corpnull429/ledger/2009다88631.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.CorpNullity.Cases.C2009Da88631

namespace I1

/-!
## 쟁점 2009다88631-1 — 보정용

법원의 결론: 경합하는 양수인·압류채권자가 앞선다
[s71] 원문: "소외 1보다 우선적 지위에 있음을 주장하지 못하는 것이어서"

이 판결이 스스로 세운 법리로 증명함: order_at_time
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s59] 원문: "소외 4는 2007. 11. 28." -/
  f1 : w.transferOn = some 20071128
  /-- [s63] 원문: "소외 1이 양수한 주식 중 1,500주를 이중으로 양수한 사실" -/
  f2 : w.transferMade = some true
  /-- [s65] 원문: "모두 확정일자 있는 증서에 의한 통지나 승낙의 요건을 갖추지 못하였고" -/
  f3 : w.rivalPerfected = some false
  /-- [s65] 원문: "모두 확정일자 있는 증서에 의한 통지나 승낙의 요건을 갖추지 못하였고" -/
  f4 : w.perfected = some false
  /-- [s58] 원문: "소외 1 앞으로 명의개서를 마쳐준 사실" -/
  f5 : w.rivalRegisteredFirst = some true
  /-- [s57] 원문: "외 3명으로부터 양수한 주식" -/
  f6 : w.rivalIsTransferee = some true

theorem holding (w : World) (hf : Findings w) : Loses w := by
  have _ := hf.f1
  have _ := hf.f2
  have _ := hf.f6
  exact Or.inr ⟨hf.f4, Or.inr (Or.inr ⟨hf.f3, hf.f5⟩)⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    transferOn := some 20071128
    transferMade := some true
    rivalPerfected := some false
    perfected := some false
    rivalRegisteredFirst := some true
    rivalIsTransferee := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2009다88631-2 — 보정용

법원의 결론: 회사에 대하여 주주권을 행사할 수 있다
[s74] 원문: "이러한 명의개서는 위법하므로 피고 회사에 대한 관계에서 주주의 권리를 행사할 수 있는 자는 여전히 제1 주식양수인인"

**미증명** (no_facts): 순환: 소외 1이 총회 당시 "적법한 주주명부"에 주주로 적혀 있었다(onRegister)고 하려면, 그 앞으로 한 명의개서가 적법하고 회사가 소외 4 앞으로 한 뒤의 명의개서는 위법하다는 법원의 판단(s72, s74)을 받아야 한다. 이것이 바로 다툰 점이다. 2002. 10.경 명의개서를 마쳐 주었다는 사실(s57~s58)만으로는 뒤의 개서가 있은 총회 당시의 기재를 말할 수 없다.
-/

end I2

namespace I3

/-!
## 쟁점 2009다88631-3 — 보정용

법원의 결론: 회사에 대한 관계에서 주식 양수인이 주주다
[s39] 원문: "소외 1을 이 사건 주식의 주주라고 판단하면서"

**미증명** (no_facts): 회사 성립 후 6월이 지났다거나 양도 당시 주권이 발행되지 않았다는 인정 구절이 없다. 주권발행 전과 6월 경과는 제목과 법리 문장(s47~s53)에만 나온다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s45] 원문: "소외 1에게 이를 양도하였다는 것임을 알 수 있고, 기록에 비추어 살펴보면 이러한 원심의 사실인정은 정당하며" -/
  f1 : w.transferMade = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    transferMade := some true }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.Civil.CorpNullity.Cases.C2009Da88631
