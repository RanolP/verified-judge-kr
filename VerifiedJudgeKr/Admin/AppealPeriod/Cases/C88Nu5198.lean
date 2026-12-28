import VerifiedJudgeKr.Admin.AppealPeriod.Rules

/-!
# 대법원 1989-03-28 선고 88누5198 (토지수용재결처분등취소)

원문: precedent-kr `일반행정/대법원/대법원_1989-03-28_88누5198.md` (sha256 `09f22269d572ddc8…`).
문장 대장: `docs/admappeal27/ledger/88누5198.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.AppealPeriod.Cases.C88Nu5198

namespace I1

/-!
## 쟁점 88누5198-1 — 보정용

법원의 결론: 심판청구가 청구기간을 지나 부적법하다
[s20] 원문: "원고 김영례는 1986.1.20.경 이 사건 원재결서의 정본을 송달받고서도 그때부터 1개월 이내에 이의신청을 하지 아니하였고"

**미증명** (vocab_gap): 토지수용법이 정한 이의신청 기간은 재결서 정본 송달일부터 1월인데 special은 일수만 담으므로 옮길 수 없다. 이의신청을 한 날도(했는지도) 판결문에 없고 1개월 안에 하지 않았다는 말만 있다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s20] 원문: "원고 김영례는 1986.1.20.경 이 사건 원재결서의 정본을 송달받고서도" -/
  f1 : w.known = some (.received 19860120 .self)

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    known := some (.received 19860120 .self) }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.AppealPeriod.Cases.C88Nu5198
