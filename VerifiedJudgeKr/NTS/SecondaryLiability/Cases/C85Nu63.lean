import VerifiedJudgeKr.NTS.SecondaryLiability.Rules

/-!
# 대법원 1985-06-11 선고 85누63 (부가가치세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1985-06-11_85누63.md` (sha256 `5d991c1a0620b7f8…`).
문장 대장: `docs/nts39/ledger/85누63.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.SecondaryLiability.Cases.C85Nu63

namespace I1

/-!
## 쟁점 85누63-1 — hold-out(사후 검증)

법원의 결론: 제2차 납세의무를 지지 않는다
[s14] 원문: "원고가 위 소외 회사의 과점주주였음을 전제로 한 이 사건 처분은 위법하다고 판시하였는바, 기록에 의하여 살펴보면 원심의 위 사실인정과 판단은 정당하고"

**미증명** (circular): 다툰 점(원고가 그 회사의 주주인가)에 대한 판단 "사실은 동 회사의 주주가 아니라고 인정"를 그대로 전제로 받아야만 제2차 납세의무가 없다는 결론이 나온다. 그 말이 이미 과점주주가 아니라는 말이라 규칙이 하는 일이 없다. 누가 출자했는지, 원고가 알았는지 같은 등재 경위를 말하는 사실이 판결문에 없고 원심 판결문은 원문 저장소에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "원고는 그 회사의 주주명부에 형식상 주주로서 등재되어 있었으나" -/
  f1 : w.role = .shareholder
  /-- [s14] 원문: "판시 국세의 납세의무가 성립될 당시 원고는 그 회사의 주주명부에 형식상 주주로서 등재되어 있었으나" -/
  f2 : ∀ h, h ∈ w.holders → h.rel = .self → h.status = .registered

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s14] 원문: "원고는 그 회사의 주주명부에 형식상 주주로서 등재되어 있었으나 사실은 동 회사의 주주가 아니라고 인정" -/
  a1 : ∀ h, h ∈ w.holders → h.rel = .self → w.nominal h

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    role := .shareholder
    holders := [{ rel := .self, bp := 0, status := .registered }]
    nominal := fun _ => True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.SecondaryLiability.Cases.C85Nu63
