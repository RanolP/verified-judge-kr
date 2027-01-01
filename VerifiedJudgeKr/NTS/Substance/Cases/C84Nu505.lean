import VerifiedJudgeKr.NTS.Substance.Rules

/-!
# 대법원 1984-12-11 선고 84누505 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1984-12-11_84누505.md` (sha256 `f979407ca4cf4987…`).
문장 대장: `docs/nts14/ledger/84누505.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Substance.Cases.C84Nu505

namespace I1

/-!
## 쟁점 84누505-1 — hold-out(사후 검증)

법원의 결론: 과세처분(또는 과세관청의 처리)이 적법하다
[s13] 원문: "위와 같은 원심판단에 수긍이 가고"

**미증명** (rule_gap): 결론 이유가 증명책임(주장하는 쪽이 증명하지 못함)이다. 증명책임을 담는 규칙이 없고, "증거 없음"을 반대 사실로 바꾸지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "원고명의로 소유권이전등기가 된" -/
  f1 : .holder ∈ w.titled

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    titled := [.holder] }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 84누505-2 — hold-out(사후 검증)

법원의 결론: 과세처분(또는 과세관청의 처리)이 적법하다
[s15] 원문: "소득의 귀속자임에 틀림이 없으니"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "원고와 위 소외인은 이 사건 임야를 균등지분으로 공유하기로 하여 공유지분등기를 마쳤다" -/
  f1 : w.coOwned = true
  /-- [s15] 원문: "원고와 위 소외인은 이 사건 임야를 균등지분으로 공유하기로 하여" -/
  f2 : w.holderSharePct = some 50

theorem holding (w : World) (hf : Findings w) : CoOwnerIncomeByShare w := by
  exact ⟨50, by decide, hf.f2, fun _ => by simp [coOwnerIncomePct, hf.f1, hf.f2]⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    coOwned := true,
    holderSharePct := some 50 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.NTS.Substance.Cases.C84Nu505
