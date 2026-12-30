import VerifiedJudgeKr.Civil.DefectPeriod.Rules

/-!
# 대법원 2019-03-14 선고 2018다255648 (물품대금)

원문: precedent-kr `민사/대법원/대법원_2019-03-14_2018다255648.md` (sha256 `7d324dbeebc203d0…`).
문장 대장: `docs/sale573/ledger/2018다255648.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.DefectPeriod.Cases.C2018Da255648

namespace I1

/-!
## 쟁점 2018다255648-1 — 보정용

법원의 결론: 기간의 도과나 검사·통지의 해태로 막히지 않는다(기간 안의 행사, 기간 규정의 부적용, 상계 허용 포함)
[s26] 원문: "피고는 민법 제495조를 유추적용해서 위 손해배상채권을 자동채권으로 해서 원고의 대금채권과 상계할 수 있다"

**미증명** (no_facts): 1·2호 분쇄기를 인도받은 날과 상계할 수 있게 된 날이 판결문에 없다(계약한 때와 "수개월 내에 그 제작·설치를 마쳤다"만 있다). 그래서 SetOffOk의 기산일·상계적상일·기간 계산을 채울 수 없다. "제척기간이 지나기 전 … 상계적상에 있었으므로"(s26)를 그대로 전제로 받으면 순환이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s25] 원문: "피고가 도급인으로서 원고에 대하여 갖는 하자 보수를 갈음하는 손해배상채권" -/
  f1 : w.basis = some .work
  /-- [s21] 원문: "원고가 제작·설치한 1, 2호 분쇄기에는 하자가 있어" -/
  f2 : w.workKind = some .other
  /-- [s20] 원문: "피고는 2015. 5. 11.자 답변서를 통해서 원고에게 위 도급계약에 따른 하자담보책임을 주장하는 한편" -/
  f3 : w.sued.by_ = some 20150511

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : AtMost w 12 ∧ AtLeast w 12 := by
  exact ⟨Or.inr (Or.inr ⟨hf.f1, Or.inl ⟨hf.f2, Nat.le_refl _⟩⟩), Or.inr (Or.inr ⟨hf.f1, Or.inl (Nat.le_refl _)⟩)⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := some .work
    workKind := some .other
    sued := ⟨none, some 20150511⟩ }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.DefectPeriod.Cases.C2018Da255648
