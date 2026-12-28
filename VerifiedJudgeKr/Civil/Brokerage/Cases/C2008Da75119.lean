import VerifiedJudgeKr.Civil.Brokerage.Rules

/-!
# 대법원 2010-12-23 선고 2008다75119 (부동산중개료등)

원문: precedent-kr `민사/대법원/대법원_2010-12-23_2008다75119.md` (sha256 `19a0936a694c95f8…`).
문장 대장: `docs/broker33/ledger/2008다75119.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Brokerage.Cases.C2008Da75119

namespace I1

/-!
## 쟁점 2008다75119-1 — 보정용

법원의 결론: 보수 약정의 전부 또는 한도를 넘는 부분이 무효다
[s19] 원문: "이 사건 중개수수료 지급약정은 강행규정에 위배되어 무효라고 판단한 조치는 정당하다"

**미증명** (no_facts): 규칙(AgreementVoid)은 중개를 업으로 했을 것을 요구한다. 판결문은 원고가 부동산매매계약을 중개했다고만 하고, 원고가 중개업을 했다거나 되풀이했다고 인정한 구절이 없다(법리 문장에만 "부동산중개업을 하면서"가 있다).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s19] 원문: "공인중개사 자격이 없는 원고" -/
  f1 : w.licensed = some false
  /-- [s19] 원문: "원고가 중개사무소 개설등록을 하지 아니한 채" -/
  f2 : w.registered = some false
  /-- [s19] 원문: "부동산매매계약을 중개하면서" -/
  f3 : w.dealRole = some .intermediary
  /-- [s19] 원문: "부동산매매계약을 중개하면서" -/
  f4 : w.stage = some .forming

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s19] 원문: "부동산매매계약을 중개하면서" -/
  a1 : ObjectOk w

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : BrokerageAct w ∧ w.registered = some false ∧ w.licensed = some false := by
  exact ⟨brokerageAct_of_forming w ha.a1 hf.f3 hf.f4, hf.f2, hf.f1⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    licensed := some false
    registered := some false
    dealRole := some .intermediary
    stage := some .forming
    object := some .building }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base, ObjectOk, Obj.Covered]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Brokerage.Cases.C2008Da75119
