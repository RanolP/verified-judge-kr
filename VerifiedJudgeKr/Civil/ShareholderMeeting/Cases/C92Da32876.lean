import VerifiedJudgeKr.Civil.ShareholderMeeting.Rules

/-!
# 대법원 1993-03-26 선고 92다32876 (주주총회결의부존재확인등)

원문: precedent-kr `민사/대법원/대법원_1993-03-26_92다32876.md` (sha256 `ac4383a4e9675083…`).
문장 대장: `docs/shmeet376/ledger/92다32876.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.ShareholderMeeting.Cases.C92Da32876

namespace I1

/-!
## 쟁점 92다32876-1 — hold-out(사후 검증)

법원의 결론: 결의를 다투는 소가 부적법하거나 기간이 지났다
[s9] 원문: "위 피고 회사에 대한 원고의 소는 더 나아가 살필 것도 없이 그 확인의 이익이 없어 부적법하다고 하였다"

이 판결이 스스로 세운 법리로 증명함: no_trace
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "원고의 피고 동아실업주식회사에 대한 주주총회 특별결의의 부존재확인을 구하는 소" -/
  f1 : w.suitKind = some .declare
  /-- [s9] 원문: "결의서 등 그 결의의 존재를 인정할 아무런 외관적인 징표도 찾아 볼 수 없으니" -/
  f2 : w.trace = some false

theorem holding (w : World) (hf : Findings w) : NoTrace w := by
  exact ⟨hf.f1, hf.f2⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    suitKind := some .declare
    trace := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.ShareholderMeeting.Cases.C92Da32876
