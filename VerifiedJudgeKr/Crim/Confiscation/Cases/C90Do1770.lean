import VerifiedJudgeKr.Crim.Confiscation.Rules

/-!
# 대법원 1990-10-30 선고 90도1770 (변호사법위반)

원문: precedent-kr `형사/대법원/대법원_1990-10-30_90도1770.md` (sha256 `8a4a5927759b5668…`).
문장 대장: `docs/confisc48/ledger/90도1770.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.Confiscation.Cases.C90Do1770

namespace I1

/-!
## 쟁점 90도1770-1 — 검증용(사후 검증)

법원의 결론: 이 피고인에게 이 몫의 몰수·추징을 할 수 있다(필요적이면 해야 한다)
[s8] 원문: "제1심이나 원심이 피고인으로부터 금 6,000,000원을 추징한 조처는 정당하다"

**미증명** (no_facts): 유죄 인정을 이 법원이 수긍하는 구절과, 받은 돈이 변호사법 제78조 제1호의 죄로 받은 것이라는 사실을 말하는 구절이 없다(죄명·참조조문과 법령 문장에만 있다).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [m2] 원문: "제82조" -/
  f1 : w.basis = .attorney116
  /-- [s8] 원문: "합계 금 6,000,000원을 교부받아" -/
  f2 : w.side = some .taker
  /-- [s8] 원문: "그중 피고인이 금 1,500,000원을 소비하고" -/
  f3 : w.state = some .gone
  /-- [s8] 원문: "피해자에게 금 6,000,000원을 지급하고 합의한 것이지 위 교부 받은 돈 그 자체가 반환된 것이 아님" -/
  f4 : w.flow = some .returnedEquivalent

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : CannotConfiscate w ∧ Attributed w := by
  exact ⟨Or.inl hf.f3, by simp [Attributed, TakerKeeps, hf.f1, hf.f2, hf.f4]⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := .attorney116
    side := some .taker
    state := some .gone
    flow := some .returnedEquivalent }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.Confiscation.Cases.C90Do1770
