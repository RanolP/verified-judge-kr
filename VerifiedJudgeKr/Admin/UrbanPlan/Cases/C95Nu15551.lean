import VerifiedJudgeKr.Admin.UrbanPlan.Rules

/-!
# 대법원 1996-04-23 선고 95누15551 (재결신청거부처분취소)

원문: precedent-kr `일반행정/대법원/대법원_1996-04-23_95누15551.md` (sha256 `afb9d46351d02005…`).
문장 대장: `docs/plan48/ledger/95누15551.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.UrbanPlan.Cases.C95Nu15551

namespace I1

/-!
## 쟁점 95누15551-1 — 검증용(사후 검증)

법원의 결론: 수용할 수 없다
[s9] 원문: "원고의 이 사건 재결신청의 청구를 거부한 것이 적법하다"

**미증명** (vocab_gap): 시행기간이 지난 뒤에 있었던 것은 시행자의 재결신청이 아니라 토지소유자의 재결신청 청구인데 이를 담을 필드가 없다. 시행기간의 끝 날과 청구일도 판결문에 없고, 기간 경과로 인가가 실효한다는 법리도 규칙에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "도시계획법 제29조 제1항" -/
  f1 : w.law = some .old

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    law := some .old }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.UrbanPlan.Cases.C95Nu15551
