import VerifiedJudgeKr.Gift.Valuation.Rules

/-!
# 대법원 2005-05-27 선고 2003두13298 (상속세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2005-05-27_2003두13298.md` (sha256 `2e4d9215941601ed…`).
문장 대장: `docs/inh60/ledger/2003두13298.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.Valuation.Cases.C2003Du13298

namespace I1

/-!
## 쟁점 2003두13298-1 — 보정용

법원의 결론: 과세관청의 평가방법이 적법하다
[s9] 원문: "같은 취지의 원심판결은 정당하고, 거기에 조세법률주의 또는 실질과세의 원칙 등에 관한 법리를 오해한 위법 등이 있다고 할 수 없다"

**미증명** (rule_gap): 쟁점은 채권의 평가에 관한 시행령 제58조 제2항 단서(회수불가능한 채권은 가액에 산입하지 않는다)가 무효인지라는 법령의 효력 문제다. 규칙은 채권의 평가(법 제63조, 시행령 제58조)를 옮기지 않았고, 시행령 규정의 효력을 말하는 술어도 없다. 이 부분 판결문에는 인정사실이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "상속세및증여세법 제7조 제1항, 제60조 제1항" -/
  f1 : w.act = some .ietga
  /-- [s14] 원문: "이 사건 상속채권" -/
  f2 : w.cause = .inheritance
  /-- [s14] 원문: "이 사건 상속채권" -/
  f3 : w.asset = .other

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .ietga
    cause := .inheritance
    asset := .other }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2003두13298-2 — 보정용

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s15] 원문: "여기에는 채증법칙을 위배하거나 심리미진으로 인하여 사실을 오인한 나머지 판결 결과에 영향을 미친 위법이 있다고 할 것이다"

**미증명** (court_undetermined): 대법원은 이 사건 상속채권의 전부 또는 일부가 상속개시 당시 회수불가능한 상태에 있었는지를 구체적으로 심리하라고 하여 원심판결을 파기환송했다. 채권을 상속재산가액에 넣은 평가가 적법한지에 대한 결론을 내지 않았다. 채무자의 자력·담보 설정 등 s14의 인정사실과 채권의 회수가능성은 World의 어휘에 없고, 채권 평가(시행령 제58조 제2항)는 규칙에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "상속세및증여세법 제7조 제1항, 제60조 제1항" -/
  f1 : w.act = some .ietga
  /-- [s14] 원문: "이 사건 상속채권" -/
  f2 : w.cause = .inheritance
  /-- [s14] 원문: "이 사건 상속채권" -/
  f3 : w.asset = .other

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .ietga
    cause := .inheritance
    asset := .other }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Gift.Valuation.Cases.C2003Du13298
