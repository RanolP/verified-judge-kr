import VerifiedJudgeKr.CIT.DomesticSource.Rules

/-!
# 대법원 2020-01-16 선고 2016두35854 (법인세부과처분취소·지방소득세부과처분취소·지방소득세부과처분취소·지방소득세부과처분취소·지방소득세부과처분취소·지방소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2020-01-16_2016두35854_35861_35878_35885_35892_35908.md` (sha256 `04bd1697d6547d3f…`).
문장 대장: `docs/cit93/ledger/2016두35854.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.DomesticSource.Cases.C2016Du35854

namespace I1

/-!
## 쟁점 2016두35854-1 — 검증용(사후 검증)

법원의 결론: 과세(원천징수 포함)가 적법하지 않다
[s44] 원문: "수익적 소유자가 아님을 전제로 한 이 사건 처분은 위법하다"

이 판결이 스스로 세운 법리로 증명함: beneficial_owner, treaty_resident
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (8개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "배당과 이자(이하 ‘이 사건 배당 등’이라 한다)를 수취하였다" -/
  f1 : w.asserted = .dividend ∨ w.asserted = .interest
  /-- [s11] 원문: "한·룩 조세조약" -/
  f2 : w.claimed = some .luxembourg
  /-- [s10] 원문: "룩셈부르크의 집합투자기구에 관한 법에 의하여 설립된" -/
  f3 : w.recipientState = some .luxembourg
  /-- [s12] 원문: "이 사건 SICAV가 한·룩 조세조약의 적용대상이 아니라는 이유로, 이 사건 배당 등에 대하여 구 법인세법(2011. 12. 31. 법률 제11128호로 개정되기 전의 것, 이하 ‘구 법인세법’이라 한다) 제98조 제1항 제3호에 의한 20% 등의 세율을 적용하여 원고들에게 2006 내지 2011 사업연도 원천징수 법인세(가산세 포함)에서 기납부세액을 뺀 차액을 추가로 납부하라고 통지하였다" -/
  f4 : w.taxedAs = .recipient
  /-- [s10] 원문: "위 주식 또는 채권 관련 배당과 이자" -/
  f5 : w.delayDamages = false
  /-- [s11] 원문: "제10조 제2항 (나)목의 15% 제한세율과 같은 조약 제11조 제2항에 의한 10% 제한세율" -/
  f6 : w.treatyPct = some 15 ∨ w.treatyPct = some 10
  /-- [s12] 원문: "제98조 제1항 제3호에 의한 20% 등의 세율을 적용하여" -/
  f7 : w.appliedPct = some 20
  /-- [s12] 원문: "원천징수 법인세(가산세 포함)에서 기납부세액을 뺀 차액을 추가로 납부하라고 통지하였다" -/
  f8 : w.topUpOnly = true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (3개) -/
structure Assessments (w : World) : Prop where
  /-- [s27] 원문: "룩셈부르크에서 포괄적인 납세의무를 부담하는 룩셈부르크의 거주자에 해당" -/
  a1 : w.liable
  /-- [s42] 원문: "이 사건 배당 등에 대하여 수익적 소유자가 되었다고 보아야 한다" -/
  a2 : ¬ w.obligedToPass
  /-- [s64] 원문: "지주회사’로 보기 어렵고" -/
  a3 : ¬ w.excludedHolding

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : OverTreatyRate w := by
  refine ⟨⟨.luxembourg, hf.f2, ⟨Or.inl ⟨Or.inr hf.f4, hf.f3, fun _ => ha.a2⟩, Or.inl ha.a1⟩, ?_⟩, ?_, hf.f8, ?_⟩
  · rcases hf.f1 with h | h <;> simp [Relief, TreatyExcluded, h, ha.a3, hf.f5]
  · rcases hf.f1 with h | h
    · exact Or.inl h
    · exact Or.inr (Or.inl h)
  · rcases hf.f6 with h | h
    · exact ⟨15, 20, h, hf.f7, by decide⟩
    · exact ⟨10, 20, h, hf.f7, by decide⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    asserted := .dividend
    claimed := some .luxembourg
    recipientState := some .luxembourg
    taxedAs := .recipient
    liable := True
    obligedToPass := False
    excludedHolding := False
    treatyPct := some 15
    appliedPct := some 20
    topUpOnly := true }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_, ?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.DomesticSource.Cases.C2016Du35854
