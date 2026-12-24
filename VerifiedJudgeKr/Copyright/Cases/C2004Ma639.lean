import VerifiedJudgeKr.Copyright.Rules

/-!
# 대법원 2005-10-04 선고 2004마639 (공연금지가처분)

원문: precedent-kr `민사/대법원/대법원_2005-10-04_2004마639.md` (sha256 `73a779c5dde22211…`).
문장 대장: `docs/copyright/ledger/2004마639.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Copyright.Ledger.Cases.C2004Ma639

namespace I1

/-!
## 쟁점 2004마639-1 — 보정용

법원의 결론: 침해 아님(무죄·책임 부정 방향)
[s8] 원문: "저작권이나 저작인접권을 주장하여 피신청인들의 공연의 금지를 구할 수 없다"

**미증명** (no_facts): 대본·악곡의 저작자가 아니라는 점은 아래 부분 증명이 된다. 신청인들이 일부 대본 수정·가사 작성·연출에 관여한 것이 창작적 기여인지(다툼)는 "창작적으로 기여한 바 없는"이라는 결론 판단만 있다. 빠진 사실: 신청인들이 수정·작성한 대본·가사·연출의 내용.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "신청인들의 피용자가 아니라 독자적인 활동을 하면서" -/
  f1 : w.makerNotEmployee
  /-- [s8] 원문: "대본을 실제로 완성한 오은희나 그 대본에 따라 곡을 붙인 최귀섭" -/
  f2 : w.makerGaveConcreteForm

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : NoRight w := by
  exact .outsiderMade hf.f1 hf.f2

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    makerNotEmployee := True
    makerGaveConcreteForm := True }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Copyright.Ledger.Cases.C2004Ma639
