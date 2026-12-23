import VerifiedJudgeKr.LocalTax.Metro.Rules

/-!
# 대법원 1999-05-11 선고 99두3188 (등록세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1999-05-11_99두3188.md` (sha256 `89ec6a1219659437…`).
문장 대장: `docs/metro13/ledger/99두3188.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Metro.Cases.C99Du3188

namespace I1

/-!
## 쟁점 99두3188-1 — hold-out(사후 검증)

법원의 결론: 중과한다(중과 처분이 적법하다)
[s10] 원문: "원심의 위 사실인정과 판단은 수긍이 가고"

**미증명** (no_facts): 지점 설치(TriggerMet)에는 지점 소재지가 대도시라는 사실이 필요하다. 판결문은 '이 사건 지점 소재지인 고양시'라고만 적었고 고양시가 대도시(수도권·과밀억제권역)에 든다고 말한 구절이 없어 eventPlace·propPlace를 capital로 옮기지 못했다(Rules.lean의 Place 주석). 범위 요건(Scope)도 설치와 관련하여 취득했다는 판단 구절이 없고, 취득일은 '1992. 8. 21. 경락받아'뿐이다. 법원이 판단한 것은 이 사건 공장이 지점(사무소·사업장)에 해당하는지뿐이어서 그 부분(BranchOk)만 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 지방세법(1993. 12. 27. 법률 제4611호로 개정되기 전의 것) 제138조 제1항 제3호" -/
  f1 : w.lawBefore = some 4611
  /-- [s9] 원문: "법 제138조 제1항 소정의 지점에 해당한다고 판단하였다" -/
  f2 : w.basis = .metroCorp
  /-- [s9] 원문: "법 제138조 제1항 소정의 지점에 해당한다고 판단하였다" -/
  f3 : w.eventKind = .branch
  /-- [s9] 원문: "1993. 1. 29. 소유권이전등기를 마친 사실" -/
  f4 : w.regDate = some 19930129
  /-- [s9] 원문: "원고가 1993. 9. 22. 이 사건 부동산 소재지를 주소지로 하여 지점설치 등기를 하였고" -/
  f5 : w.eventDate = some 19930922
  /-- [s9] 원문: "1993. 10. 13. 파주세무서장에게 사업장 소재지를 위 부동산 소재지, 사업종류를 제조업, 사업종목을 광물분쇄업, 개업연월일을 1993. 9. 17.로 하여 부가가치세법의 규정에 따른 사업자등록을 한 사실" -/
  f6 : w.branchRegistered = some true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "이 사건 공장은 단순한 제조·가공장소가 아니라 인적·물적 설비를 갖추고 계속하여 사무 또는 사업이 행하여지는 장소로서" -/
  a1 : w.branchSubstance

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : BranchOk w := by
  exact ⟨ha.a1, Or.inl hf.f6⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 4611
    eventKind := .branch
    regDate := some 19930129
    eventDate := some 19930922
    branchRegistered := some true
    branchSubstance := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.Metro.Cases.C99Du3188
