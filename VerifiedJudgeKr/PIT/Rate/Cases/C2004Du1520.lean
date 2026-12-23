import VerifiedJudgeKr.PIT.Rate.Rules

/-!
# 대법원 2005-05-13 선고 2004두1520 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2005-05-13_2004두1520.md` (sha256 `b7e2c9e22b3f3226…`).
문장 대장: `docs/pit104/ledger/2004두1520.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Rate.Cases.C2004Du1520

namespace I2

/-!
## 쟁점 2004두1520-2 — 보정용

법원의 결론: 처분이 적용한 세율 구분을 적용할 수 없다(위법)
[s13] 원문: "원심의 위와 같은 사실인정과 판단은 정당하고"

**미증명** (no_facts): 처분이 주식 일반세율(20%)을 적용했다는 것(applied = .shareGeneral)을 말하는 구절이 없다. s12는 법령이 중소기업 주식에 10% 세율을 정한다는 것과 소외 회사가 중소기업에 해당한다는 원심 판단만 적고, 피고가 어떤 세율을 적용했는지는 적지 않는다. 중소기업 해당(판단 전제)과 양도시기로 일반세율 요건(ShareGeneral)이 빠진다는 것까지만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "이 사건 주식의 양도시기(잔금청산일)인 1998. 6.경" -/
  f1 : ∃ t, w.transferDate = some t ∧ 19980101 ≤ t ∧ t < 19990101
  /-- [m1] 원문: "구 소득세법(1998. 12. 28. 법률 제5580호로 개정되기 전의 것) 제104조 제1항 제4호" -/
  f2 : w.lawBefore = some 5580

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s12] 원문: "소외 회사는 이 사건 주식의 양도시기(잔금청산일)인 1998. 6.경에는 아파트 신축사업(건설업)을 주된 사업으로 영위하는 중소기업에 해당하는 것으로 인정된다고 판단하였다" -/
  a1 : w.sme

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ ShareGeneral w := by
  obtain ⟨t, ht, _, hlt⟩ := hf.f1
  have hb : Before w 20160101 13558 := by
    simp only [Before, ht]
    exact Nat.lt_trans hlt (by decide)
  exact not_shareGeneral_of_sme w ha.a1 hb

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    transferDate := some 19980615
    lawBefore := some 5580
    sme := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨⟨19980615, rfl, by decide, by decide⟩, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.PIT.Rate.Cases.C2004Du1520
