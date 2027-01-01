import VerifiedJudgeKr.LocalTax.Luxury.Rules

/-!
# 대법원 2004-03-12 선고 2003두2847 (취득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2004-03-12_2003두2847.md` (sha256 `1fa45f8518e1bb27…`).
문장 대장: `docs/lux13/ledger/2003두2847.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Luxury.Cases.C2003Du2847

namespace I1

/-!
## 쟁점 2003두2847-1 — 보정용

법원의 결론: 중과한다(중과 처분이 적법하다)
[s8] 원문: "취득세 등을 중과한 이 사건 처분이 적법하다고 판단한 것은 정당하고"

**미증명** (no_facts): 판결문은 건축물을 '룸살롱 등이 설치된 고급오락장용 건축물'이라고만 한다. 구 시행령 제84조의3 제3항 제5호 (나)목(제17052호~제17447호 전)의 요건인 유흥주점 영업 허가·영업 종류, 유흥접객원, 객실 수·객실 면적, 영업장 면적 65㎡ 초과와 그 용도에 사용(영업 중인지)에 관한 인정사실 구절이 없다. 부속토지라는 판단과 취득세라는 점만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 지방세법시행령(2001. 12. 31 대통령령 제17447호로 개정되기 전의 것) 제84조의3 제3항 제5호" -/
  f1 : w.decreeBefore = some 17447
  /-- [s8] 원문: "취득세 등을 중과한 이 사건 처분" -/
  f2 : w.tax = .acquisition
  /-- [s8] 원문: "고급오락장용 건축물의 부속토지인 이 사건 토지를 상속에 의하여 취득한 원고들에 대하여 취득세 등을 중과한 이 사건 처분" -/
  f3 : w.ground = .entertainment
  /-- [s8] 원문: "이 사건 토지를 상속에 의하여 취득한" -/
  f4 : w.object = .land

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s8] 원문: "소외 회사 소유의 룸살롱 등이 설치된 고급오락장용 건축물의 부속토지인 이 사건 토지" -/
  a1 : w.attachedLand

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : Attached w ∧ PropLandOk w := by
  exact ⟨Or.inr (Or.inr ha.a1), Or.inl hf.f2⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    decreeBefore := some 17447
    object := .land
    attachedLand := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.Luxury.Cases.C2003Du2847
