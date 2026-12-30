import VerifiedJudgeKr.Crim.AmountTier.Rules

/-!
# 서울고등법원 2023-11-08 선고 2023노2655 (특정경제범죄가중처벌등에관한법률위반(사기)(인정된죄명:사기·사기미수)·사기)

원문: precedent-kr `형사/하급심/서울고등법원_2023-11-08_2023노2655.md` (sha256 `37b0c0cfc7bb293f…`).
문장 대장: `docs/agg3/ledger/2023노2655.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.AmountTier.Cases.C2023No2655

namespace I1

/-!
## 쟁점 2023노2655-1 — 검증용(사후 검증)

법원의 결론: 가중처벌 조항에 해당하지 않는다
[s35] 원문: "위 각 부분에 관하여 특정경제범죄 가중처벌 등에 관한 법률 위반(사기)죄가 성립되지 않는다"

**미증명** (no_facts): 순환: 압류·추심명령으로 얻은 추심권능의 가액을 산정할 수 있는지가 바로 검사의 항소이유이고 결론을 갈랐으므로 unascertainable을 전제로 받지 않는다. 그 판단을 조건으로 둔 명제만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s35] 원문: "특정경제범죄 가중처벌 등에 관한 법률 위반(사기)죄" -/
  f1 : w.law = .property
  /-- [s21] 원문: "‘산정할 수 없는 재산상 이익’을 취득하였다는 사기죄를 유죄로 인정하면서" -/
  f2 : w.base = some .fraud
  /-- [s5] 원문: "2023. 8. 25. 선고" -/
  f3 : w.lowerOn = some 20230825

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.exhaustive = false → w.unascertainable → Excluded w := by
  intro he h
  exact ⟨by simp [DomesticOk, hf.f1], Or.inr (Or.inr (Or.inl ⟨he, h⟩))⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base0 with
    law := .property
    base := some .fraud
    lowerOn := some 20230825 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base0]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.AmountTier.Cases.C2023No2655
