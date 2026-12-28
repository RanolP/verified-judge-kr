import VerifiedJudgeKr.Crim.AmountTier.Rules

/-!
# 대법원 2024-04-25 선고 2023도18971 (특정경제범죄가중처벌등에관한법률위반(사기)[피고인들이 취득한 이득액을 구체적으로 산정할 수 없을 때 특정경제범죄 가중처벌 등에 관한 법률 제3조가 적용되는지에 관한 사안])

원문: precedent-kr `형사/대법원/대법원_2024-04-25_2023도18971.md` (sha256 `ecc313afbcd99217…`).
문장 대장: `docs/agg3/ledger/2023도18971.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.AmountTier.Cases.C2023Do18971

namespace I1

/-!
## 쟁점 2023도18971-1 — 검증용(사후 검증)

법원의 결론: 가중처벌 조항에 해당하지 않는다
[s54] 원문: "기망행위로 인하여 피고인들이 취득한 이득액을 구체적으로 산정할 수 없다고 보는 것이 앞서 인용한 법리에 보다 부합한다"

**미증명** (rule_gap): 순환: 이득액을 구체적으로 산정할 수 있는지가 바로 다툰 점이어서 unascertainable을 전제로 받을 수 없고, 포괄적 영업양도 계약과 반환의무의 불확정 같은 인정사실에서 산정 불능을 끌어내는 규칙이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s55] 원문: "특정경제범죄법 위반(사기)죄의 이득액 산정에 관한 법리를 오해함" -/
  f1 : w.law = .property
  /-- [s55] 원문: "특정경제범죄법 위반(사기)죄" -/
  f2 : w.base = some .fraud
  /-- [s26] 원문: "피고인들과 피해자 회사와 사이에 체결된 이 사건 계약" -/
  f3 : w.victimsDiffer = some false
  /-- [s4] 원문: "수원고법 2023. 12. 5. 선고" -/
  f4 : w.lowerOn = some 20231205

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.exhaustive = false → w.unascertainable → Excluded w := by
  intro he h
  exact ⟨by simp [DomesticOk, hf.f1], Or.inr (Or.inr (Or.inl ⟨he, h⟩))⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base0 with
    base := some .fraud
    victimsDiffer := some false
    lowerOn := some 20231205 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base0]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.AmountTier.Cases.C2023Do18971
