import VerifiedJudgeKr.NTS.Penalty.Rules

/-!
# 대법원 2006-10-26 선고 2005두3714 (상속세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2006-10-26_2005두3714.md` (sha256 `77fe06cd83e4ff83…`).
문장 대장: `docs/nts48/ledger/2005두3714.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Penalty.Cases.C2005Du3714

namespace I3

/-!
## 쟁점 2005두3714-3 — 보정용

법원의 결론: 가산세 부과가 적법하다(면제할 정당한 사유가 없다)
[s27] 원문: "정당한 사유가 된다고 할 수 없다고 판단한 것은 정당"

**미증명** (no_facts): 다툼: 시행령 조항이 무효라고 보고 이후 공시지가를 적용한 것이 정당한 사유인가. 빠진 것: 견해의 대립이 없었다는 판단 문장이 없다("명문의 규정이 있음에도"는 견해 대립이 없다는 말이 아니다). 무효라는 해석은 면제 판단이 아니라 평가방법에 관한 것이어서 own_reading의 "면제된다고 보아"에도 해당한다고 할 수 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s27] 원문: "상속세를 적게 납부한 것" -/
  f1 : w.reportedShort = true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    reportedShort := true }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.NTS.Penalty.Cases.C2005Du3714
