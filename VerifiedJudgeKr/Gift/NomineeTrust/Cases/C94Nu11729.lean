import VerifiedJudgeKr.Gift.NomineeTrust.Rules

/-!
# 대법원 1995-11-14 선고 94누11729 (증여세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1995-11-14_94누11729.md` (sha256 `b88486d8622461df…`).
문장 대장: `docs/gift45/ledger/94누11729.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.NomineeTrust.Cases.C94Nu11729

namespace I1

/-!
## 쟁점 94누11729-1 — hold-out(사후 검증)

법원의 결론: 증여의제가 성립한다(과세 적법)
[s12] 원문: "위 소외 1 등이 원고에게 이 사건 토지를 증여한 것으로 보아야 한다고 한 조치는 정당한 것으로 여겨지고"

**미증명** (no_facts): 토지가 대상 재산(Target)이려면 1997. 1. 1. 전 법 적용이 드러나야 하는데 판결문에 원고 앞으로 등기한 날이 없다. 적용 법률 표기(1990. 12. 31. 법률 제4283호로 개정된 것)는 법령 문장(s8)에만 있어 인정사실의 출처로 쓰지 못했다. 조세회피 목적에 관하여도 법원은 목적이 없었음을 인정할 증거가 없다고만 했고 목적이 있다고 판단한 구절이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [s12] 원문: "이 사건 토지" -/
  f2 : w.asset = .land
  /-- [s12] 원문: "원고의 명의를 빌려 그 소유권이전등기를 경료함에 있어서" -/
  f3 : w.record = .landRegistry

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s12] 원문: "이 사건 토지의 실질소유자인 소외 1, 소외 2가 원고의 명의를 빌려" -/
  a1 : w.ownerDiffers

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : Recorded w ∧ w.ownerDiffers := by
  exact ⟨by simp [Recorded, hf.f3], ha.a1⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    asset := .land
    record := .landRegistry
    ownerDiffers := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.NomineeTrust.Cases.C94Nu11729
