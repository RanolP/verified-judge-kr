import VerifiedJudgeKr.Gift.CapitalDeal.Rules

/-!
# 대법원 2004-11-11 선고 2003두11872 (증여세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2004-11-11_2003두11872.md` (sha256 `2674e35cad5677d2…`).
문장 대장: `docs/gift38/ledger/2003두11872.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.CapitalDeal.Cases.C2003Du11872

namespace I1

/-!
## 쟁점 2003두11872-1 — 보정용

법원의 결론: 그 과세(또는 다툼 있는 부분)는 위법하다
[s9] 원문: "원심의 위와 같은 인정과 판단은 정당"

이 판결이 스스로 세운 법리로 증명함: both_negative_increase
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "고가발행 실권주의 재배정에 의한 증여의제" -/
  f1 : w.basis = some .capIncrease
  /-- [s8] 원문: "순자산가액이 (-)22,849,077,801원에서" -/
  f2 : w.valueBefore = some (-22849077801)
  /-- [s8] 원문: "그 증자주식 1,000만주 중에서 4,569,815주에 해당하는 증자 부분은 증자 후에도 여전히 회사의 순자산가액이 '0'원에 미달" -/
  f3 : w.afterStillNegative = true

theorem holding (w : World) (hf : Findings w) : ¬ Lawful w := by
  intro h
  exact (h.gain (Or.inl hf.f1)).2 ⟨hf.f3, _, hf.f2, by decide⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := some .capIncrease
    valueBefore := some (-22849077801)
    afterStillNegative := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.CapitalDeal.Cases.C2003Du11872
