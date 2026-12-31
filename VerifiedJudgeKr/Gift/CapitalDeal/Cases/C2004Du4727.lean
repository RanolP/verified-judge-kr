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
[s11] 원문: "증여세 회피목적에 관계없이 위 규정에 의한 증여세 과세대상이 된다고 할 것"

이 판결이 스스로 세운 법리로 증명함: zero_floor
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "법 제41조의 적용대상" -/
  f1 : w.basis = some .specificCorp
  /-- [s11] 원문: "이 사건 채무를 면제해 줌" -/
  f2 : w.gaveToCorp = true
  /-- [s20] 원문: "주식 1주당 가액이 (-)2,440원에서 (+)1,924원으로 증가된 사실" -/
  f3 : w.valueBefore = some (-2440)
  /-- [s20] 원문: "주식 1주당 가액이 (-)2,440원에서 (+)1,924원으로 증가된 사실" -/
  f4 : w.valueAfter = some 1924
  /-- [m1] 원문: "구 상속세 및 증여세법(1999. 12. 28. 법률 제6048호로 개정되기 전의 것) 제41조" -/
  f5 : w.art41Before = some 19991228

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s11] 원문: "원고와 특수관계에 있는 소외 1, 소외 2가" -/
  a1 : w.related

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : DeemedByRelief w := by
  exact ⟨hf.f1, hf.f2, ha.a1, ⟨1924, ⟨_, _, hf.f3, hf.f4, by decide⟩, by decide⟩, _, hf.f5, by decide⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := some .specificCorp
    gaveToCorp := true
    valueBefore := some (-2440)
    valueAfter := some 1924
    art41Before := some 19991228
    related := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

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
