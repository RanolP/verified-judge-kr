import VerifiedJudgeKr.Gift.Valuation.Rules

/-!
# 대법원 2009-04-23 선고 2007두10884 (증여세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2009-04-23_2007두10884.md` (sha256 `a62bb380e600dacb…`).
문장 대장: `docs/inh60/ledger/2007두10884.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.Valuation.Cases.C2007Du10884

namespace I1

/-!
## 쟁점 2007두10884-1 — 보정용

법원의 결론: 과세관청의 평가방법이 위법하다
[s23] 원문: "위와 같은 원심의 판단은 정당하고, 거기에 상고이유에서 주장하는 바와 같은 증여재산의 평가에 관한 법리오해 등의 위법이 없다"

이 판결이 스스로 세운 법리로 증명함: rent_split_not_statutory
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "상속세 및 증여세법 제61조 제7항" -/
  f1 : w.act = some .ietga
  /-- [s22] 원문: "이 사건 토지의 증여재산가액" -/
  f2 : w.cause = .gift
  /-- [s22] 원문: "이 사건 토지" -/
  f3 : w.asset = .land
  /-- [s22] 원문: "피고가 이 사건 토지의 증여재산가액을 이 사건 안분규정에 의하여 산정한" -/
  f4 : w.method = .supplementary
  /-- [s22] 원문: "피고가 이 사건 토지의 증여재산가액을 이 사건 안분규정에 의하여 산정한" -/
  f5 : w.rentSplit = true
  /-- [m2] 원문: "구 상속세 및 증여세법 시행령(2008. 2. 29. 대통령령 제20720호로 개정되기 전의 것) 제50조 제7항" -/
  f6 : w.decreeBefore = some 20720

theorem holding (w : World) (hf : Findings w) : RentSplitMisused w := by
  exact ⟨by simp [NewLaw, hf.f1], hf.f4, hf.f5, _, hf.f6, by decide⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .ietga
    cause := .gift
    asset := .land
    method := .supplementary
    rentSplit := true
    decreeBefore := some 20720 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.Valuation.Cases.C2007Du10884
