import VerifiedJudgeKr.LocalTax.Luxury.Rules

/-!
# 대법원 2008-02-15 선고 2007두10303 (취득세부과처분취소등)

원문: precedent-kr `세무/대법원/대법원_2008-02-15_2007두10303.md` (sha256 `9ebdc2eb0fc6e75c…`).
문장 대장: `docs/lux13/ledger/2007두10303.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Luxury.Cases.C2007Du10303

namespace I1

/-!
## 쟁점 2007두10303-1 — 보정용

법원의 결론: 중과한다(중과 처분이 적법하다)
[s14] 원문: "원고가 취득한 이 사건 부동산 중 지하 2층 부분은 유흥주점영업장으로서의 실체가 갖추어져 있어서 취득세 중과세대상에 해당한다 할 것이고"

**미증명** (no_facts): 판결문에 취득일이 없고 시행령에 '개정되기 전의 것' 표기도 없어 시행령 버전을 고를 수 없다. 또 구 시행령 제84조의3 제4항 제5호 (나)목의 요건인 유흥접객원, 객실 수·객실 면적, 영업장 면적 100㎡ 초과에 관한 인정사실 구절이 없다. 법원이 판단한 '영업장으로서의 실체'(사용 요건)만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 지방세법(2005. 12. 31. 법률 제7843호로 개정되기 전의 것) 제112조 제2항 제4호" -/
  f1 : w.lawBefore = some 7843
  /-- [s14] 원문: "취득세 중과세대상에 해당한다" -/
  f2 : w.tax = .acquisition
  /-- [s15] 원문: "원고의 유흥주점영업장 취득을 취득세 중과세대상에 해당한다고 판단한 것" -/
  f3 : w.ground = .entertainment
  /-- [s14] 원문: "그 지하 2층에는 유흥주점영업에 필요한 시설이 갖추어져 있었을 뿐만 아니라 영업허가도 그대로 존속하고 있었고" -/
  f4 : w.venue = .bar
  /-- [s14] 원문: "지하 2층 임차인들의 유흥주점영업이 일시 휴업상태에 있었으나" -/
  f5 : w.operating = false
  /-- [판결문 전체] 해당 표기가 없다. -/
  f6 : w.decreeBefore = none

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s14] 원문: "유흥주점영업장으로서의 실체가 갖추어져 있어서" -/
  a1 : w.inSubstance

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : Used w ∧ PropLandOk w := by
  exact ⟨Or.inr (Or.inr ha.a1), Or.inl hf.f2⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 7843
    venue := .bar
    inSubstance := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.Luxury.Cases.C2007Du10303
