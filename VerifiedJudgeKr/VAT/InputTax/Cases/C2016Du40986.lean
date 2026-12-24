import VerifiedJudgeKr.VAT.InputTax.Rules

/-!
# 대법원 2018-06-28 선고 2016두40986 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2018-06-28_2016두40986.md` (sha256 `37769236ad9fa1d0…`).
문장 대장: `docs/vat17/ledger/2016두40986.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.InputTax.Cases.C2016Du40986

namespace I2

/-!
## 쟁점 2016두40986-2 — 검증용(사후 검증)

법원의 결론: 매입세액을 공제하지 않는다
[s47] 원문: "원심의 위와 같은 판단은 앞서 본 법리에 기초한 것으로서"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "2008년 1기 부가가치세" -/
  f1 : w.supplyYear = some 2008
  /-- [s46] 원문: "폐석회처리공사는 택지 조성 등 토지의 가치를 현실적으로 증가시키는 것으로서" -/
  f2 : w.landValueRaised = some true

theorem holding (w : World) (hf : Findings w) : Barred w := by
  have h : LandCost w := ⟨Or.inl ⟨2008, hf.f1, by omega⟩, Or.inr (Or.inr hf.f2)⟩
  simp [Barred, h]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    supplyYear := some 2008
    landValueRaised := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 2016두40986-3 — 검증용(사후 검증)

법원의 결론: 매입세액을 공제한다
[s47] 원문: "원심의 위와 같은 판단은 앞서 본 법리에 기초한 것으로서"

**미증명** (rule_gap): 호수재정비공사가 토지의 자본적 지출이 아니라는 판단이다. 규칙에는 불공제 사유가 없음을 보이는 목표가 없고, "가치를 증가시켰다고 보기 어렵다"는 문장을 반대 사실로 바꾸지 않는다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "2009년 2기와 2010년 1기 부가가치세 신고" -/
  f1 : w.supplyYear = some 2009

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    supplyYear := some 2009 }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.VAT.InputTax.Cases.C2016Du40986
