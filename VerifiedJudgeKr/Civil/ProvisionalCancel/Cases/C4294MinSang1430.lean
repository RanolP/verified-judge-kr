import VerifiedJudgeKr.Civil.ProvisionalCancel.Rules

/-!
# 대법원 1962-03-15 선고 4294민상1430 (가처분취소신청)

원문: precedent-kr `민사/대법원/대법원_1962-03-15_4294민상1430.md` (sha256 `da2b96c94bcf142d…`).
문장 대장: `docs/prov288/ledger/4294민상1430.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.ProvisionalCancel.Cases.C4294MinSang1430

namespace I1

/-!
## 쟁점 4294민상1430-1 — 보정용

법원의 결론: 신청할 자격이 없다
[s10] 원문: "그러므로 이와 같은 뜻으로 한 원심 판단은 정당하다"

**미증명** (no_facts): 신청인이 목적물의 양수인인지 그 밖의 제3자인지 말하는 구절이 없고, 신청인이 특별사정을 이유로 들었다고 직접 말하는 사실 구절도 없다. 특별사정과 제3자를 말하는 부분은 일반 법리다(s10). 대위할 지위에 있지 않다는 판단만 있다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "가처분 취소 신청을 할 수 있다고" -/
  f1 : w.remedy = some .cancel

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.ground = some .special → (w.applicant = some .outsider ∨ w.applicant = some .transferee) → ¬ Standing w := by
  intro hg ha
  rcases ha with h | h <;> simp [Standing, h, hg]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    remedy := some .cancel }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.ProvisionalCancel.Cases.C4294MinSang1430
