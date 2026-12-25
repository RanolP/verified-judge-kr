import VerifiedJudgeKr.CIT.DomesticSource.Rules

/-!
# 대법원 1989-05-09 선고 87누1050 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1989-05-09_87누1050.md` (sha256 `a265977209d06686…`).
문장 대장: `docs/cit93/ledger/87누1050.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.DomesticSource.Cases.C87Nu1050

namespace I1

/-!
## 쟁점 87누1050-1 — hold-out(사후 검증)

법원의 결론: 과세(원천징수 포함)가 적법하지 않다
[s9] 원문: "원심의 위와 같은 인정판단은 정당하고"

**미증명** (rule_gap): 법원의 판단 하나가 곧 결론이라 전제로 받으면 순환이 된다. 제공받은 것이 통상의 인적용역인지 노하우 전수인지가 쟁점이고, "동종 용역수행자가 통상 수행할 수 있는 용역"이라는 판단을 전제로 받으면 그것만으로 사용료 해당이 부정된다. 그 판단을 원자 사실에서 끌어내는 법리는 없다. 대가가 실비변상 성격이라는 사정은 적혀 있으나 이를 받는 술어와 법리가 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "용역계약을 체결" -/
  f1 : w.object = .service

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    object := .service }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.DomesticSource.Cases.C87Nu1050
