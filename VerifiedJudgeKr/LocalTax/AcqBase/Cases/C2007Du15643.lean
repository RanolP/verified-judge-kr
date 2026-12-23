import VerifiedJudgeKr.LocalTax.AcqBase.Rules

/-!
# 대법원 2010-03-25 선고 2007두15643 (취득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2010-03-25_2007두15643.md` (sha256 `303ac99c3072f832…`).
문장 대장: `docs/acq10/ledger/2007두15643.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.AcqBase.Cases.C2007Du15643

namespace I3

/-!
## 쟁점 2007두15643-3 — 보정용

법원의 결론: 처분(신고)이 삼은 과세표준이 위법하다
[s26] 원문: "원심의 위와 같은 판단은 정당하고"

**미증명** (no_facts): 판결문에 임시시설물 설치비용이 신고납부(처분으로 보는 것)의 과세표준에 들어 있었다는 문장이 없다(costInBase). s12는 총공사비를 479,832,449,873원으로 확정하여 신고납부했다고만 하고, s25는 그 비용이 취득가격에 포함되지 않는다는 판단만 적는다. 또 원심 판단 구절은 '건물 자체를 취득하기 위하여 지급한 비용으로 볼 수 없다'고만 하여, 제외 사유(취득 대상이 아닌 물건에 관한 비용, otherObject)를 직접 말하는 구절도 없고 다른 포함 근거(취득절차비용, 필요불가결한 준비행위 등)가 모두 없다는 구절도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [m5] 원문: "구 지방세법 시행령(2010. 1. 1. 대통령령 제21975호로 개정되기 전의 것) 제82조의3" -/
  f2 : w.decreeBefore = some 21975
  /-- [s12] 원문: "지하 3층, 지상 9층 규모의 이 사건 민자역사를 완공한 사실" -/
  f3 : w.cause = some .construction

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s25] 원문: "이 사건 임시시설물의 설치비용은 이 사건 건물 자체를 취득하기 위하여 지급한 비용으로 볼 수 없으므로" -/
  a1 : ¬ w.ownPrice ∧ ¬ w.paidAsPrice

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    decreeBefore := some 21975
    cause := some .construction }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.LocalTax.AcqBase.Cases.C2007Du15643
