import VerifiedJudgeKr.CIT.DomesticSource.Rules

/-!
# 대법원 2013-09-26 선고 2011두12917 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2013-09-26_2011두12917.md` (sha256 `a7b204e99bad0fb3…`).
원심: 서울고등법원 2011-05-12 선고 2009누40034, precedent-kr `세무/하급심/서울고등법원_2011-05-12_2009누40034.md` (sha256 `4612bcab25619255…`).
문장 대장: `docs/cit93/ledger/2011두12917.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.DomesticSource.Cases.C2011Du12917

namespace I1

/-!
## 쟁점 2011두12917-1 — 보정용

법원의 결론: 과세(원천징수 포함)가 적법하다
[s14] 원문: "원심의 이러한 판단은 정당한 것으로 수긍이 가고"

이 판결이 스스로 세운 법리로 증명함: substance
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "대한민국 정부와 말레이시아 정부 간의 소득에 대한 조세의 이중과세 회피와 탈세방지를 위한 협약 제10조" -/
  f1 : w.claimed = some .malaysia
  /-- [원심 서울고등법원 2011-05-12 선고 2009누40034 · a14] 원문: "피고 영등포세무서장은 위 투자지분의 양도양수를 토대로 이 사건 파트너쉽 양수인이 사실상 수익자들이라고 보아 별지 2 ‘원천징수세액표’ 기재와 같이 2003년 귀속 배당소득원천징수세액을 산정하여 이 사건 제1처분을 한 사실"
  상급심에서 파기·배척되지 않음: 대법원은 이 처분 경위를 다투거나 달리 인정하지 않았고, 원천징수분 법인세 징수처분 부분은 상고를 기각했다(s14, s6, s45). -/
  f3 : w.taxedAs = .owner

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (4개) -/
structure Assessments (w : World) : Prop where
  /-- [s12] 원문: "형식상 거래당사자의 역할만을 수행하였을 뿐" -/
  a1 : w.nominalLacksControl
  /-- [s12] 원문: "그 실질적 보유 주체는 미국 델라웨어주의" -/
  a2 : w.otherControls
  /-- [s12] 원문: "이러한 형식과 실질의 괴리는 오로지 조세회피의 목적에서 비롯되었으므로" -/
  a3 : w.avoidancePurpose
  /-- [s12] 원문: "미국 델라웨어주의 (회사명 2 생략) 또는 영국령 케이만군도의 회사로서 법인인 이 사건 파트너십 양수인" -/
  a4 : w.ownerState = some .us ∨ w.ownerState = some .other

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ Shielded w ∧ ProperTaxpayer w := by
  refine ⟨not_shielded_of_states (s := .malaysia) hf.f1 (Or.inr ⟨⟨ha.a1, ha.a2, ha.a3⟩, by simp [hf.f3]⟩) (Or.inl ?_), ?_⟩
  · rcases ha.a4 with h | h <;> simp [h]
  · simp only [ProperTaxpayer, hf.f3]
    exact ⟨ha.a1, ha.a2, ha.a3⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    claimed := some .malaysia
    ownerState := some .us
    taxedAs := .owner
    nominalLacksControl := True
    otherControls := True
    avoidancePurpose := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_, ?_, ?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.DomesticSource.Cases.C2011Du12917
