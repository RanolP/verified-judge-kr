import VerifiedJudgeKr.Civil.Brokerage.Rules

/-!
# 대법원 2004-11-12 선고 2004도4136 (부동산중개업법위반)

원문: precedent-kr `형사/대법원/대법원_2004-11-12_2004도4136.md` (sha256 `e748fc3b971a4a38…`).
문장 대장: `docs/broker33/ledger/2004도4136.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Brokerage.Cases.C2004Do4136

namespace I1

/-!
## 쟁점 2004도4136-1 — 보정용

법원의 결론: 금지행위에 해당한다(죄가 성립한다)
[s8] 원문: "위 부동산중개업법위반죄로 처단한 제1심판결을 원심이 유지한 조치는 위의 법리에 따른 것이어서 정당하고"

**미증명** (no_facts): 피고인이 중개업자 등의 지위에 있다는 구절(isBrokerEtc)이 없다. 나머지 요건은 끌어낼 수 있다
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "사례금으로 액면금 1억 원인 당좌수표 1장을 교부받은 행위를 위 부동산중개업법위반죄로 처단한" -/
  f1 : w.charge = some .overFee
  /-- [s8] 원문: "부동산의 매매중개에 따른 사례금으로 액면금 1억 원인 당좌수표 1장을 교부받은" -/
  f2 : w.feeReceived = some 100000000
  /-- [s8] 원문: "그 소유 부동산의 매매중개에 따른 사례금으로" -/
  f3 : w.object = some .realEstate
  /-- [s8] 원문: "그 소유 부동산의 매매중개에 따른 사례금으로" -/
  f4 : w.dealRole = some .intermediary
  /-- [s8] 원문: "그 소유 부동산의 매매중개에 따른 사례금으로" -/
  f5 : w.stage = some .forming

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s8] 원문: "중개수수료 등의 명목으로 소정의 한도를 초과하는 액면금액의 당좌수표가 교부되었다가" -/
  a1 : OverCap w 100000000

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : ObjectOk w ∧ LiabilityAct w ∧ ∃ f, w.feeReceived = some f ∧ OverCap w f := by
  have ho : ObjectOk w := objectOk_of w hf.f3 (by simp [Obj.Covered])
  exact ⟨ho, Or.inl (brokerageAct_of_forming w ho hf.f4 hf.f5), 100000000, hf.f2, ha.a1⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    charge := some .overFee
    feeReceived := some 100000000
    capStated := some 1
    object := some .realEstate
    dealRole := some .intermediary
    stage := some .forming }

theorem consistent : Findings model ∧ Assessments model := by
  exact ⟨⟨rfl, rfl, rfl, rfl, rfl⟩, ⟨Or.inl ⟨1, rfl, by decide⟩⟩⟩

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Brokerage.Cases.C2004Do4136
