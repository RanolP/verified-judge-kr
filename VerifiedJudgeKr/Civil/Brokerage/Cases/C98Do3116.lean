import VerifiedJudgeKr.Civil.Brokerage.Rules

/-!
# 대법원 1999-02-09 선고 98도3116 (사기·부동산중개업법위반)

원문: precedent-kr `형사/대법원/대법원_1999-02-09_98도3116.md` (sha256 `be3d403aa6ee625d…`).
문장 대장: `docs/broker33/ledger/98도3116.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Brokerage.Cases.C98Do3116

namespace I1

/-!
## 쟁점 98도3116-1 — hold-out(사후 검증)

법원의 결론: 금지행위에 해당한다(죄가 성립한다)
[s14] 원문: "수고비 명목으로 금 100만 원을 받았다고 하더라도 그 금액이 부동산중개업법 소정의 수수료액 30만 원을 초과하기는 마찬가지이므로 위 법 제15조 제2호가 금지하고 있는 행위에 해당한다"

**미증명** (no_facts): 받은 금액 100만 원은 "설사 … 받았다고 하더라도"라는 가정으로만 나와 인정사실이 아니다. 피고인이 중개업자등이라는 사실을 말하는 인정 구절도 없다. 임야 매매의 중개행위이고 100만 원이라는 금액이 한도를 넘는다는 부분만 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "위 법 제15조 제2호가 금지하고 있는 행위" -/
  f1 : w.charge = some .overFee
  /-- [s9] 원문: "(주소 1 생략) 임야(이하 이 사건 임야라 한다)의 매매를 중개함에 있어" -/
  f2 : w.object = some .land
  /-- [s9] 원문: "공소외 1로부터 매도의뢰를 받은" -/
  f3 : w.requested = some true
  /-- [s9] 원문: "이 사건 임야라 한다)의 매매를 중개함에 있어" -/
  f4 : w.dealRole = some .intermediary
  /-- [s9] 원문: "이 사건 매매계약을 체결하게 한 사실을 인정하고" -/
  f5 : w.stage = some .forming

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s14] 원문: "부동산중개업법 소정의 수수료액 30만 원" -/
  a1 : w.capStated = some 300000

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : ObjectOk w ∧ LiabilityAct w ∧ OverCap w 1000000 := by
  have ho : ObjectOk w := objectOk_of w hf.f2 (by simp [Obj.Covered])
  exact ⟨ho, Or.inl (brokerageAct_of_forming w ho hf.f4 hf.f5), Or.inl ⟨300000, ha.a1, by decide⟩⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    charge := some .overFee
    object := some .land
    requested := some true
    capStated := some 300000
    dealRole := some .intermediary
    stage := some .forming }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Brokerage.Cases.C98Do3116
