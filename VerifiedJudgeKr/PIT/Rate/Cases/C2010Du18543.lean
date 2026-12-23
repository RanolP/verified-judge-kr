import VerifiedJudgeKr.PIT.Rate.Rules

/-!
# 대법원 2013-10-24 선고 2010두18543 (양도소득세경정거부처분취소)

원문: precedent-kr `세무/대법원/대법원_2013-10-24_2010두18543.md` (sha256 `b5161d42eaeaddae…`).
문장 대장: `docs/pit104/ledger/2010두18543.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Rate.Cases.C2010Du18543

namespace I1

/-!
## 쟁점 2010두18543-1 — 보정용

법원의 결론: 처분이 적용한 세율 구분의 요건을 갖췄다(적법)
[s14] 원문: "원심의 위와 같은 판단은 정당한 것으로 수긍할 수 있고"

**미증명** (no_facts): 처분(경정거부처분)이 어떤 세율 구분을 적용했는지(비사업용 토지 세율을 적용했다는 것)를 말하는 구절이 판결문에 없다. 판결문은 조문 내용(s8)과 부득이한 사유 해당 여부에 관한 원심 판단(s13)만 적는다. w.applied를 정할 수 없어 Applies w를 풀 수 없다. 본문 요건(NonBusiness w)은 인정사실에서 증명된다(부분 증명).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "농지인 이 사건 각 토지" -/
  f1 : w.landUse = .farmland
  /-- [s12] 원문: "농지인 이 사건 각 토지" -/
  f2 : w.asset = .realEstate
  /-- [s12] 원문: "원고들은 1999. 6. 14. 농지인 이 사건 각 토지를 아버지 소외인으로부터 증여받은 사실" -/
  f3 : w.acqDate = some 19990614
  /-- [s12] 원문: "원고들은 이 사건 각 토지를 증여받은 후 이 사건 각 토지의 소재지에 거주하거나 스스로 경작하지 아니한 채 2006. 10. 19.부터 같은 해 12. 27.까지 이를 양도한 사실" -/
  f4 : w.absenteeThroughout = true
  /-- [s12] 원문: "2006. 10. 19.부터 같은 해 12. 27.까지 이를 양도한 사실" -/
  f5 : w.transferDate = some 20061019

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s13] 원문: "이 사건 각 토지는 그 용도에 따른 통상적인 제한의 범위를 넘어 특별히 사용이 금지 또는 제한되었다고 볼 수 없으므로" -/
  a1 : ¬ w.useRestricted

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : NonBusiness w := by
  refine ⟨?_, hf.f2, Or.inl ⟨hf.f1, hf.f4⟩⟩
  simp [Since, hf.f5]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    landUse := .farmland
    asset := .realEstate
    acqDate := some 19990614
    absenteeThroughout := true
    transferDate := some 20061019 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Rate.Cases.C2010Du18543
