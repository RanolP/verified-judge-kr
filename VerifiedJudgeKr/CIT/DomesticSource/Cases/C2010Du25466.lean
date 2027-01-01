import VerifiedJudgeKr.CIT.DomesticSource.Rules

/-!
# 대법원 2012-10-25 선고 2010두25466 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2012-10-25_2010두25466.md` (sha256 `f7685396f179e4de…`).
문장 대장: `docs/cit93/ledger/2010두25466.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.DomesticSource.Cases.C2010Du25466

namespace I1

/-!
## 쟁점 2010두25466-1 — 보정용

법원의 결론: 과세(원천징수 포함)가 적법하다
[s24] 원문: "원심의 이러한 판단은 정당한 것으로 수긍이 가고"

이 판결이 스스로 세운 법리로 증명함: substance
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s19] 원문: "한·벨 조세조약 제13조 제3항에 의하여 주식의 양도로 인한 소득은 양도인의 거주지국에서만 과세된다는 이유로" -/
  f1 : w.claimed = some .belgium
  /-- [s21] 원문: "케이만군도에 설립된 유한 파트너십인 CVC 아시아가 그 실질적인 귀속자이므로, 위 각 소득과 관련하여서는 한·벨 조세조약이 적용될 수 없다는 이유로, 원고에게 이 사건 각 배당소득에 대해서는 2004 사업연도 귀속 원천징수분 법인세로 618,957,810원, 2005 사업연도 귀속 원천징수분 법인세로 417,796,520원을 추가로 납세고지하고, 이 사건 양도소득에 대해서는 주식회사 만도홀딩스의 납세의무를 승계한 원고에게 2005 사업연도 귀속 원천징수분 법인세로 4,018,500,000원을 납세고지하는 이 사건 각 처분을 하였다" -/
  f3 : w.taxedAs = .owner

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (4개) -/
structure Assessments (w : World) : Prop where
  /-- [s23] 원문: "Mando Holdings는 이 사건 사업부분의 인수와 이 사건 주식의 양도에 관하여 형식상 거래당사자의 역할만을 수행하였을 뿐" -/
  a1 : w.nominalLacksControl
  /-- [s23] 원문: "그 실질적 주체는 CVC 아시아이고" -/
  a2 : w.otherControls
  /-- [s23] 원문: "이러한 형식과 실질의 괴리는 오로지 조세회피의 목적에서 비롯되었으므로" -/
  a3 : w.avoidancePurpose
  /-- [s11] 원문: "케이만군도의 유한 파트너십(limited partnership)인 CVC Capital Partners Asia Pacific L.P." -/
  a4 : w.ownerState = some .other

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ Shielded w ∧ ProperTaxpayer w := by
  refine ⟨not_shielded_of_states (s := .belgium) hf.f1 (Or.inr ⟨⟨ha.a1, ha.a2, ha.a3⟩, by simp [hf.f3]⟩) (Or.inl ?_), ?_⟩
  · simp [ha.a4]
  · simp only [ProperTaxpayer, hf.f3]
    exact ⟨ha.a1, ha.a2, ha.a3⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    claimed := some .belgium
    ownerState := some .other
    taxedAs := .owner
    nominalLacksControl := True
    otherControls := True
    avoidancePurpose := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_, ?_, ?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.DomesticSource.Cases.C2010Du25466
