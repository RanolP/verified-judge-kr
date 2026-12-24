import VerifiedJudgeKr.PIT.Unfair.Rules

/-!
# 대법원 2014-01-16 선고 2013두18438 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2014-01-16_2013두18438.md` (sha256 `087f5e7de892ed37…`).
문장 대장: `docs/pit101/ledger/2013두18438.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Unfair.Cases.C2013Du18438

namespace I1

/-!
## 쟁점 2013두18438-1 — 보정용

법원의 결론: 부당행위계산 부인 처분이 적법하다
[s11] 원문: "원심의 이러한 사실인정과 판단은 정당"

**미증명** (other): 회피 목적과 실질 귀속 판단은 "부당하게 감소시키기 위한 경우에 해당"이라는 결론 문장뿐이라 전제로 받지 않았다. 증여·친족·기간은 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 소득세법(2008. 12. 26. 법률 제9270호로 개정되기 전의 것) 제101조 제2항" -/
  f1 : w.lawBefore = some 9270
  /-- [m1] 원문: "제101조 제2항" -/
  f2 : w.basis = .art101
  /-- [s10] 원문: "2010. 8. 20." -/
  f3 : w.actDate = some 20100820
  /-- [s10] 원문: "아들인 소외 1에게" -/
  f4 : w.kin = some .child
  /-- [s10] 원문: "이 사건 주택을 증여하고" -/
  f5 : w.deal = .giftThenResale
  /-- [s10] 원문: "증여일부터 5년 이내인" -/
  f6 : w.resaleMonths = some 60

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.deal = .giftThenResale ∧ Related w ∧ (∃ n, w.resaleMonths = some n ∧ Window w n) := by
  exact ⟨hf.f5, Or.inl ⟨.child, hf.f4, trivial⟩, ⟨60, hf.f6, by simp [Window, hf.f2, hf.f1, hf.f3]⟩⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 9270
    basis := .art101
    actDate := some 20100820
    kin := some .child
    deal := .giftThenResale
    resaleMonths := some 60 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Unfair.Cases.C2013Du18438
