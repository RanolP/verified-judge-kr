import VerifiedJudgeKr.LocalTax.AcqBase.Rules

/-!
# 대법원 1996-12-06 선고 95누1491 (취득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1996-12-06_95누1491.md` (sha256 `591924cf240f08d8…`).
문장 대장: `docs/acq10/ledger/95누1491.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.AcqBase.Cases.C95Nu1491

namespace I1

/-!
## 쟁점 95누1491-1 — hold-out(사후 검증)

법원의 결론: 처분(신고)이 삼은 과세표준이 적법하다
[s11] 원문: "같은 취지의 원심판결은 정당하고"

**미증명** (no_facts): 이 사건 매매계약서에 의하여 사실상의 취득가액이 입증된다(deedProves)는 법원의 판단 구절이 없다(s9는 '입증되면'이라는 일반론뿐이다). 제6항 증서 사유의 나머지 요건(법 버전, 계약서, 제6항 소정의 증서)과 처분이 삼은 가액의 종류만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 지방세법(1995. 12. 6. 법률 제4995호로 개정되기 전의 것) 제111조 제2항, 제5항, 제6항" -/
  f1 : w.lawBefore = some 4995
  /-- [s15] 원문: "검인계약서가 아닌 매매계약서에 의하여 과세된 이 사건" -/
  f2 : w.deed = some .contract
  /-- [s15] 원문: "매매계약서에 의하여 과세된 이 사건" -/
  f3 : w.basis = some .actual

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s10] 원문: "법 제111조 제6항 소정의 기타 증서에 해당하는 매매계약서" -/
  a1 : w.oldDecreeDoc

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : OldRegime w ∧ w.basis = some .actual ∧ lawOn w 4028 19890101 ∧ lawOff w 4995 19960101 ∧ w.deed = some .contract ∧ w.oldDecreeDoc := by
  exact ⟨by simp [OldRegime, lawOff, hf.f1], hf.f3, by simp [lawOn, hf.f1], by simp [lawOff, hf.f1], hf.f2, ha.a1⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 4995
    deed := some .contract
    basis := some .actual
    oldDecreeDoc := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.AcqBase.Cases.C95Nu1491
