import VerifiedJudgeKr.Crim.BadCheck.Rules

/-!
# 대법원 1968-09-24 선고 68도926 (부정수표단속법위반)

원문: precedent-kr `형사/대법원/대법원_1968-09-24_68도926.md` (sha256 `dc6599152afdb64e…`).
문장 대장: `docs/badcheck2/ledger/68도926.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.BadCheck.Cases.C68Do926

namespace I1

/-!
## 쟁점 68도926-1 — hold-out(사후 검증)

법원의 결론: 그 조항의 죄가 성립한다(제2조 제4항의 소추조건은 따로 본다)
[s18] 원문: "허위신고였다고는 할 수 없다고 판시하였던 것이니 그 판시를 수표가 불요인의 문언증거인 성질과 부정수표단속법의 입법취지를 망각한 독단이었다고 않을 수 없다"

**미증명** (other): 순환: 신고 내용이 허위인지가 다툰 점이다. 신고 내용이 사실과 다르다는 것을 따로 인정한 구절이 없고, 허위신고가 아니라는 원심 판단을 배척한 결론 구절뿐이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [m3] 원문: "부정수표단속법 제4조 제1항" -/
  f1 : w.charge = .falseReport
  /-- [s13] 원문: "자기명의의 액면금 합계 128,622원의 선일자 수표5매를 발행교부(피고인은 그해 6월중순경부터 위 지점과 당좌거래를 하여 왔던 것임)" -/
  f2 : w.reporter = some .drawer
  /-- [s13] 원문: "위 지점에 대하여 그 수표들은 사취당한 사고수표였다는 내용의 신고를 하였던 것" -/
  f3 : w.reportedToBank = some true
  /-- [s13] 원문: "그해 8.24에는" -/
  f4 : w.actDate = some 19660824

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s13] 원문: "그 액면금 지급을 면탈하기 위하여" -/
  a1 : w.evadePurpose

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : ReportSubject w ∧ w.reportedToBank = some true ∧ w.evadePurpose ∧ InForce w := by
  exact ⟨Or.inl hf.f2, hf.f3, ha.a1, by simp [InForce, ActSince, hf.f1, hf.f4]⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    charge := .falseReport
    reporter := some .drawer
    reportedToBank := some true
    actDate := some 19660824
    evadePurpose := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.BadCheck.Cases.C68Do926
