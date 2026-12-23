import VerifiedJudgeKr.Civil.TortLimitation.Rules

/-!
# 대법원 2023-01-12 선고 2020다210976 (손해배상(기))

원문: precedent-kr `민사/대법원/대법원_2023-01-12_2020다210976.md` (sha256 `cef0a06f8906c5a2…`).
문장 대장: `docs/tort766/ledger/2020다210976.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.TortLimitation.Cases.C2020Da210976

namespace I2

/-!
## 쟁점 2020다210976-2 — 검증용(사후 검증)

법원의 결론: 시효가 완성되지 않았거나 시효 항변이 받아들여지지 않는다
[s29] 원문: "권리를 행사할 수 없는 장애사유가 있어 소멸시효가 완성되지 않았다고 보는 것이 타당하다"

**미증명** (rule_gap): 대법원은 (1) 장기시효는 위헌결정에 따라 적용되지 않고 (2) 단기시효는 민법 제166조 제1항의 '권리를 행사할 수 있는 때'가 도래해야 진행하는데 소 제기 때까지 권리를 행사할 수 없는 장애사유가 있었으므로 완성되지 않았다고 보았다. 규칙의 ShortRunOut은 knewOn만으로 기산하고 '권리를 행사할 수 있는 때'(제166조 제1항)에 따른 기산점 지연을 담고 있지 않다(rules_notes '규칙이 다루지 않는 것', 2009다33754). 판결문은 원고가 언제 손해 및 가해자를 알았는지는 판단하지 않았으므로 knewOn에 관한 판단 전제도 없다. LongExcluded 쪽도, 위헌결정(2018. 8. 30.) 당시 이 소송이 계속 중이었다는 구절이 없고(s13: 그 전에 각하판결이 확정되었고 그 뒤 재심이 청구됨) 위헌결정의 효력이 이 사건에 미치는 이유를 말한 구절은 결론 문장(s24 '단기소멸시효만이 문제된다')뿐이어서 unconstApplies를 판단 전제로 받으면 순환이 된다. DefenseBarred(신의칙)는 법원이 판단한 경로가 아니어서 목표로 삼지 않았다. (검토) 작업자가 적었던 부분 증명(pastHistory34 ∧ ∃ d c, barLiftedOn d ∧ claimDate = some c ∧ Timely w d c)은 뒷부분이 그대로 DefenseBarred w의 셋째 유형이어서, 법원이 판단하지 않은 신의칙 경로의 결론 전체를 부분 명제의 이름으로 증명한 것이 된다. 지웠다. 법원 결론 가운데 규칙으로 끌어낼 수 있는 부분은 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "원고는 2013. 9. 17. 대통령의 긴급조치 제9호 발령행위 또는 긴급조치 제9호에 근거한 수사 및 재판이 불법행위에 해당한다고 주장하면서 피고(재심피고, 이하 ‘피고’라 한다)를 상대로 국가배상을 구하였다" -/
  f1 : w.claimDate = some 20130917
  /-- [s12] 원문: "불법행위에 해당한다고 주장하면서 피고(재심피고, 이하 ‘피고’라 한다)를 상대로 국가배상을 구하였다" -/
  f2 : w.basis = .tort

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s24] 원문: "긴급조치 제9호의 발령·유지에서 적용·집행에 이르는 일련의 불법행위로 인한 기본권침해 관련 사건은 과거사정리법상 ‘중대한 인권침해 사건’에 해당하므로" -/
  a1 : w.pastHistory34
  /-- [s29] 원문: "이 사건 소 제기 당시까지도 원고가 피고를 상대로 긴급조치 제9호에 기한 일련의 국가작용으로 인한 불법행위로 발생한 권리를 행사할 수 없는 장애사유가 있어" -/
  a2 : w.barLiftedOn 20130917

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    claimDate := some 20130917
    pastHistory34 := True
    barLiftedOn := fun d => d = 20130917 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.TortLimitation.Cases.C2020Da210976
