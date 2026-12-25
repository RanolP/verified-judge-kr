import VerifiedJudgeKr.NTS.Penalty.Rules

/-!
# 대법원 2000-09-08 선고 98두1253 (담배소비세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2000-09-08_98두1253.md` (sha256 `5f5318d9cd7f97f3…`).
문장 대장: `docs/nts48/ledger/98두1253.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Penalty.Cases.C98Du1253

namespace I2

/-!
## 쟁점 98두1253-2 — 보정용

법원의 결론: 가산세 부과가 적법하다(면제할 정당한 사유가 없다)
[s16] 원문: "원심의 위와 같은 사실인정과 판단은 정당하고"

**미증명** (rule_gap): 다툼: 행정청의 확인 지연·서류 요구로 반출신고가 늦은 것에 정당한 사유가 있는가. 판결문에서 결론을 가르는 것은 정당한 사유에 관한 이 사건 판단 자체뿐이고, 그보다 낮은 사실·판단에서 결론을 끌어내는 일반 법리가 없다. 그 판단을 전제로 받으면 순환이다. 원심은 지연 사유를 인정할 증거가 없다고 했고(증거 없음을 반대 사실로 바꾸지 않는다), 서류 요구가 적법하다는 판단에서 정당한 사유 없음을 끌어내는 법리가 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s16] 원문: "반출신고기한인 1996. 2. 5." -/
  f1 : w.deadline = some 19960205
  /-- [s16] 원문: "위 반출신고기한 내에 반출신고를 하지 않았음" -/
  f2 : w.reportedShort = true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    deadline := some 19960205
    reportedShort := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.NTS.Penalty.Cases.C98Du1253
