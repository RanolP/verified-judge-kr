import VerifiedJudgeKr.Civil.RehabFiling.Rules

/-!
# 대법원 2004-11-12 선고 2002다53865 (손해배상(기))

원문: precedent-kr `민사/대법원/대법원_2004-11-12_2002다53865.md` (sha256 `ecabd9f51f999396…`).
문장 대장: `docs/rehab152/ledger/2002다53865.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.RehabFiling.Cases.C2002Da53865

namespace I1

/-!
## 쟁점 2002다53865-1 — 검증용(사후 검증)

법원의 결론: 공익채권이다
[s12] 원문: "원고들의 소유권이전등기청구권은 정리채권이 아니라 법 제208조 제7호에서 정한 공익채권에 해당한다고 할 것이고, 원고들의 소유권이전등기청구권이 공익채권에 해당하는 이상, 그 이행지체로 인한 손해배상청구권 역시 공익채권에 해당한다고 봄이 상당하다"

이 판결이 스스로 세운 법리로 증명함: contract_delay
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "회사정리절차개시결정일인 1996. 2. 6." -/
  f1 : w.act = .cra ∧ w.commence = some 19960206
  /-- [s10] 원문: "원고들의 잔금납부의무 및 분양자인 정리회사의 인도 및 소유권이전의무가 모두 미이행 상태였으며" -/
  f2 : w.bothOpen = some true
  /-- [s7] 원문: "1996. 9.부터 10. 사이에 입주하였으나 정리회사는 1998. 6. 23.에 이르러서야 수원시로부터 사용승인을 받았고, 그로 인하여 원고들에 대한 소유권이전등기가 입주일로부터 2년 이상 경과한 같은 해 11. 25. 무렵에야 경료된 사실" -/
  f4 : w.delayOfContract = some true
  /-- [s10] 원문: "원고들로부터 잔금 전액을 지급받고 원고들을 입주시킴으로써 분양계약의 해제가 아닌 이행을 선택한 사실" -/
  f3 : w.elected = some true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s10] 원문: "분양대금을 납부할 원고들의 의무와 아파트를 완공하여 원고들을 입주시키고 소유권을 이전하여 줄 정리회사의 의무가 서로 대등한 대가관계에 있어" -/
  a1 : w.reciprocal

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : CommonClaim w := by
  exact common_of_contractDelay w ⟨hf.f4, ha.a1, hf.f2, Or.inl hf.f3⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := .cra
    commence := some 19960206
    bothOpen := some true
    elected := some true
    delayOfContract := some true
    reciprocal := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.RehabFiling.Cases.C2002Da53865
