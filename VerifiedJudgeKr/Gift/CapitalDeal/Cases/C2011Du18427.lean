import VerifiedJudgeKr.Gift.CapitalDeal.Rules

/-!
# 대법원 2013-10-31 선고 2011두18427 (증여세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2013-10-31_2011두18427.md` (sha256 `dc5033a18b1431aa…`).
문장 대장: `docs/gift38/ledger/2011두18427.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.CapitalDeal.Cases.C2011Du18427

namespace I1

/-!
## 쟁점 2011두18427-1 — 보정용

법원의 결론: 그 과세(또는 다툼 있는 부분)는 위법하다
[s20] 원문: "시행령 제28조 제3항 제2호의 증여세 과세요건에 관한 법리를 오해"

이 판결이 스스로 세운 법리로 증명함: per_company
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "분할합병(이하 ‘이 사건 분할합병’이라 한다)한 사실" -/
  f1 : w.basis = some .merger
  /-- [s13] 원문: "시행령 제28조 제3항 제2호가 규정한 증여세 과세요건" -/
  f2 : w.mergerItem = some 2
  /-- [s13] 원문: "소외 3 회사의 대주주로서 226,417,737원 상당의 합병 평가차익" -/
  f3 : w.mergerGain = some 226417737
  /-- [s9] 원문: "2003. 12. 30.경" -/
  f4 : w.giftDate = some 20031230

theorem holding (w : World) (hf : Findings w) : ¬ Lawful w := by
  intro h
  exact absurd (h.mergerThreshold hf.f1 hf.f2 _ hf.f4 (by decide) _ hf.f3) (by decide)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := some .merger
    mergerItem := some 2
    mergerGain := some 226417737
    giftDate := some 20031230 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2011두18427-2 — 보정용

법원의 결론: 그 과세(또는 다툼 있는 요건)는 적법하다
[s26] 원문: "분할사업부문의 순자산가액 산정에 관한 법리 및 가산세 부과를 면제할 정당한 사유에 관한 법리를 오해한 위법이 없다"

**미증명** (rule_gap): 분할사업부문 순자산가액의 평가방법(상증세법 제60~66조 평가) 적법성 쟁점이다. 이 영역 규칙은 평가방법을 담지 않는다(평가는 inh60 영역).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s24] 원문: "이 사건 각 분할사업부문의 순자산가액을 법 제60조 내지 제66조에 따라 평가한 다음 이를 기초로 합병 전 1주당 평가가액을 산정" -/
  f1 : w.basis = some .merger

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := some .merger }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Gift.CapitalDeal.Cases.C2011Du18427
