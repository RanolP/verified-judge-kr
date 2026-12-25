import VerifiedJudgeKr.Gift.CapitalDeal.Rules

/-!
# 대법원 2006-09-22 선고 2004두4727 (증여세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2006-09-22_2004두4727.md` (sha256 `330279c22ad2bd87…`).
문장 대장: `docs/gift38/ledger/2004두4727.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.CapitalDeal.Cases.C2004Du4727

namespace I1

/-!
## 쟁점 2004두4727-1 — 보정용

법원의 결론: 그 과세(또는 다툼 있는 요건)는 적법하다
[s12] 원문: "같은 취지의 원심 판단은 정당"

**미증명** (rule_gap): 증여의사·조세회피 목적이 요건인지가 쟁점인데 증명은 그 판단을 쓰지 않았고, ‘이익을 얻었다’·특수관계를 전제로 받아 과세대상 정의를 그대로 옮긴 것이었다. 1주당 가액의 증가분은 GainPerShare로 계산할 수 있고 수치도 판결문(s20)에 있으나, 구 법 제41조 제1항의 과세대상에 증여의사·조세회피 목적이 필요 없음을 말하는 술어가 규칙에 없어 그 다툼을 가를 목표가 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "법 제41조의 적용대상" -/
  f1 : w.basis = some .specificCorp
  /-- [s11] 원문: "이 사건 채무를 면제해 줌" -/
  f2 : w.gaveToCorp = true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := some .specificCorp
    gaveToCorp := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I3

/-!
## 쟁점 2004두4727-3 — 보정용

법원의 결론: 그 과세(또는 다툼 있는 부분)는 위법하다
[s20] 원문: "1,924원으로 계산한 것은 정당"

이 판결이 스스로 세운 법리로 증명함: zero_floor
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s20] 원문: "1주당 가액이 (-)2,440원에서" -/
  f1 : w.valueBefore = some (-2440)
  /-- [s20] 원문: "(+)1,924원으로 증가된" -/
  f2 : w.valueAfter = some 1924

theorem holding (w : World) (hf : Findings w) : NegativePartExcluded w := by
  exact negativePartExcluded_of hf.f1 hf.f2 (by decide) (by decide)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    valueBefore := some (-2440)
    valueAfter := some 1924 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.Gift.CapitalDeal.Cases.C2004Du4727
