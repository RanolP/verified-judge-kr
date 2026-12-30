import VerifiedJudgeKr.Admin.PublicPension.Rules

/-!
# 대법원 1997-04-25 선고 95누14046 (퇴직연금감액지급처분등취소)

원문: precedent-kr `일반행정/대법원/대법원_1997-04-25_95누14046.md` (sha256 `f739a5e8aba453d7…`).
문장 대장: `docs/opens65/ledger/95누14046.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.PublicPension.Cases.C95Nu14046

namespace I1

/-!
## 쟁점 95누14046-1 — 보정용

법원의 결론: 문제된 급여분을 감액할 수 있다
[s23] 원문: "원고가 재직 중의 사유로 금고 이상의 형을 받은 이상 그것이 직무와 관련된 사유인지 여부에 관계없이 퇴직급여 감액사유에 해당한다고 본 것은 정당하고"

**미증명** (rule_gap): 처분은 끝을 정하지 않고 장래의 연금까지 감액하는데, 규칙은 달마다 그 뒤의 법 변경(2009년의 공백, 2010년 개정)까지 따지므로 1997년 판결의 "장래분 전부"를 ReducedThroughout으로 끌어낼 수 없다. 끝을 1994. 5.로 줄여 적지 않았고, 2008. 12.분까지의 감액만 부분증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (9개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "공무원연금법(1991. 1. 14. 법률 제4334호로 개정되기 전의 것, 이하 '법'이라 한다) 제64조 제1항에 의하여" -/
  f1 : w.scheme = some .civil
  /-- [s10] 원문: "이미 지급된 퇴직연금의 1/2의 합계 금 28,432,660원 및 앞으로 지급할 퇴직연금 월액의 1/2을 각 감액하는" -/
  f2 : w.part = some .whole
  /-- [s9] 원문: "뒤늦게 형확정사실을 알게 된 피고가 1994. 6. 21. 원고에게" -/
  f3 : w.reason = some .sentence
  /-- [s9] 원문: "징역 8월에 집행유예 2년을 선고받고" -/
  f4 : w.penalty = some .imprisonment
  /-- [s9] 원문: "1989. 9. 30. 그 판결이 확정된" -/
  f5 : w.finalOn = some 19890930
  /-- [s9] 원문: "재직 중에 가계수표 4장(액면 합계 금 10,000,000원)을 발행하였다가 그 수표들이 부도되어 부정수표단속법위반죄로" -/
  f6 : ∃ fl, w.crimes = some [⟨.inService, fl, false⟩]
  /-- [s9] 원문: "퇴직연금을 매월 지급받아 오던 중" -/
  f7 : w.pay = some .pension
  /-- [s10] 원문: "1989. 10.분(형확정일이 속하는 달의 다음달)부터" -/
  f8 : w.dueFrom = some 198910
  /-- [s10] 원문: "앞으로 지급할 퇴직연금 월액의 1/2" -/
  f9 : w.dueTo = some .onward

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ∀ m, 198910 ≤ m → m < 200901 → ReducedAt w m := by
  intro m h1 h2
  obtain ⟨fl, hc⟩ := hf.f6
  refine Or.inr ⟨Or.inl (Or.inl ⟨hf.f2, hf.f1⟩), Or.inl ⟨hf.f3, Or.inl ⟨hf.f7, _, hf.f5, Nat.lt_of_lt_of_le (by decide) h1⟩, Or.inl ⟨h2, ?_, Or.inl ⟨_, hf.f5, by decide⟩⟩⟩⟩
  exact ⟨hf.f4, Or.inr ⟨_, hf.f5⟩, ⟨_, hc, _, List.mem_singleton.mpr rfl, Or.inl hf.f2, fun h => by cases h⟩, Or.inl (Or.inl ⟨hf.f2, hf.f1⟩)⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    scheme := some .civil
    part := some .whole
    reason := some .sentence
    penalty := some .imprisonment
    finalOn := some 19890930
    crimes := some [⟨.inService, .intent, false⟩]
    pay := some .pension
    dueFrom := some 198910
    dueTo := some .onward }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.PublicPension.Cases.C95Nu14046
