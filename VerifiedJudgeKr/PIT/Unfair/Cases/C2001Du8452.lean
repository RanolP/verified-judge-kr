import VerifiedJudgeKr.PIT.Unfair.Rules

/-!
# 대법원 2004-02-27 선고 2001두8452 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2004-02-27_2001두8452.md` (sha256 `8a6b9eac37cab62f…`).
문장 대장: `docs/pit101/ledger/2001두8452.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Unfair.Cases.C2001Du8452

namespace I2

/-!
## 쟁점 2001두8452-2 — 보정용

법원의 결론: 부당행위계산 부인 처분이 적법하다
[s12] 원문: "원고의 이 사건 증여행위가 부당하다고 한 결론에 있어서는 정당하고"

**미증명** (other): 회피 목적(부당성)을 말하는 구절이 법원의 결론을 그대로 말하거나 뒤집은 것뿐이라 전제로 받지 않았다. 사실에서 끌어내는 규칙이 없다. 증여·친족·기간 요건은 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 소득세법(1996. 12. 30. 법률 제5191호로 개정되기 전의 것) 제101조 제2항" -/
  f1 : w.lawBefore = some 5191
  /-- [m1] 원문: "제101조 제2항" -/
  f2 : w.basis = .art101
  /-- [s11] 원문: "이 사건 토지를 증여한 다음" -/
  f3 : w.deal = .giftThenResale
  /-- [s11] 원문: "원고가 여동생인 소외인에게" -/
  f4 : w.kin = some .sibling
  /-- [s11] 원문: "불과 1달여 만에 부산광역시가 이를 협의취득" -/
  f5 : w.resaleMonths = some 2

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.deal = .giftThenResale ∧ Related w ∧ (∃ n, w.resaleMonths = some n ∧ Window w n) := by
  exact ⟨hf.f3, Or.inl ⟨.sibling, hf.f4, trivial⟩, ⟨2, hf.f5, by simp [Window, hf.f2, hf.f1]⟩⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 5191
    basis := .art101
    deal := .giftThenResale
    kin := some .sibling
    resaleMonths := some 2 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.PIT.Unfair.Cases.C2001Du8452
