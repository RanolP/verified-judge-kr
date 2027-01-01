import VerifiedJudgeKr.CIT.DomesticSource.Rules

/-!
# 대법원 2017-12-28 선고 2017두59253 (법인세원천징수처분등취소)

원문: precedent-kr `세무/대법원/대법원_2017-12-28_2017두59253.md` (sha256 `7c5e166260d85fa2…`).
문장 대장: `docs/cit93/ledger/2017두59253.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.DomesticSource.Cases.C2017Du59253

namespace I1

/-!
## 쟁점 2017두59253-1 — 검증용(사후 검증)

법원의 결론: 과세(원천징수 포함)가 적법하다
[s29] 원문: "원심의 위와 같은 판단에 상고이유 주장과 같이 실질귀속자의 판단 요건"

이 판결이 스스로 세운 법리로 증명함: substance
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s21] 원문: "대한민국과 벨기에 간의 소득에 대한 조세의 이중과세회피 및 탈세방지를 위한 협약" -/
  f1 : w.claimed = some .belgium
  /-- [s22] 원문: "에스씨에이가 조세회피 목적을 위한 도관회사로서 이 사건 배당소득의 수익적 소유자에 해당하지 않는 것으로 보아 이 사건 배당소득에 대하여 한·벨 조세조약 제한세율의 적용을 부인하고 각 사업연도의 법인세법상 원천징수세율 25% 또는 20%를 적용하여 원천징수 신고납부한 세액과의 차액에 대하여 2008 내지 2011 사업연도 귀속 원천징수분 법인세 합계 103,187,781,960원(가산세 포함)을 경정·고지하는 이 사건 처분을 하였다" -/
  f3 : w.taxedAs = .owner

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (4개) -/
structure Assessments (w : World) : Prop where
  /-- [s28] 원문: "형식적 역할 외에 다른 사업목적이나 활동을 한 정황이 없고" -/
  a1 : w.nominalLacksControl
  /-- [s26] 원문: "그 투자자금은 이 사건 상위투자자들의 자금으로 조달되었고" -/
  a2 : w.otherControls
  /-- [s25] 원문: "과세면제 혜택을 받을 목적으로" -/
  a3 : w.avoidancePurpose
  /-- [s13] 원문: "미국 델라웨어(Delaware)주 법률에 의하여 설립되어" -/
  a4 : w.ownerState = some .us ∨ w.ownerState = some .other

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ Shielded w ∧ ProperTaxpayer w := by
  refine ⟨not_shielded_of_states (s := .belgium) hf.f1 (Or.inr ⟨⟨ha.a1, ha.a2, ha.a3⟩, by simp [hf.f3]⟩) (Or.inl ?_), ?_⟩
  · rcases ha.a4 with h | h <;> simp [h]
  · simp only [ProperTaxpayer, hf.f3]
    exact ⟨ha.a1, ha.a2, ha.a3⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    claimed := some .belgium
    ownerState := some .us
    taxedAs := .owner
    nominalLacksControl := True
    otherControls := True
    avoidancePurpose := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_, ?_, ?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2017두59253-2 — 검증용(사후 검증)

법원의 결론: 과세(원천징수 포함)가 적법하지 않다
[s54] 원문: "원심의 위와 같은 판단에 상고이유 주장과 같이"

이 판결이 스스로 세운 법리로 증명함: substance, transparent_resident
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s21] 원문: "배당을 실시하였다" -/
  f1 : w.asserted = .dividend
  /-- [s41] 원문: "대한민국과 미합중국 간의 소득에 관한 조세의 이중과세회피와 탈세방지 및 국제무역과 투자의 증진을 위한 협약(이하 ‘한·미 조세조약’이라고 한다)" -/
  f2 : w.claimed = some .us
  /-- [s22] 원문: "에스씨에이가 조세회피 목적을 위한 도관회사로서 이 사건 배당소득의 수익적 소유자에 해당하지 않는 것으로 보아 이 사건 배당소득에 대하여 한·벨 조세조약 제한세율의 적용을 부인하고 각 사업연도의 법인세법상 원천징수세율 25% 또는 20%를 적용하여 원천징수 신고납부한 세액과의 차액에 대하여 2008 내지 2011 사업연도 귀속 원천징수분 법인세 합계 103,187,781,960원(가산세 포함)을 경정·고지하는 이 사건 처분을 하였다" -/
  f4 : w.taxedAs = .owner

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (5개) -/
structure Assessments (w : World) : Prop where
  /-- [s28] 원문: "형식적 역할 외에 다른 사업목적이나 활동을 한 정황이 없고" -/
  a1 : w.nominalLacksControl
  /-- [s26] 원문: "그 투자자금은 이 사건 상위투자자들의 자금으로 조달되었고" -/
  a2 : w.otherControls
  /-- [s25] 원문: "과세면제 혜택을 받을 목적으로" -/
  a3 : w.avoidancePurpose
  /-- [s53] 원문: "미국에서 납세의무를 부담한다고 봄이 타당하므로" -/
  a4 : w.liable
  /-- [s53] 원문: "이 사건 최종투자자들은 모두 미국 거주자" -/
  a5 : w.ownerState = some .us

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Shielded w := by
  refine ⟨.us, hf.f2, ⟨Or.inr ⟨⟨ha.a1, ha.a2, ha.a3⟩, ha.a5⟩, Or.inl ha.a4⟩, ?_⟩
  simp [Relief, TreatyExcluded, hf.f1]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    asserted := .dividend
    claimed := some .us
    ownerState := some .us
    taxedAs := .owner
    nominalLacksControl := True
    otherControls := True
    avoidancePurpose := True
    liable := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_, ?_, ?_, ?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.CIT.DomesticSource.Cases.C2017Du59253
