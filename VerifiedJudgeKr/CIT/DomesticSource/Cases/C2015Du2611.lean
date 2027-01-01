import VerifiedJudgeKr.CIT.DomesticSource.Rules

/-!
# 대법원 2016-12-15 선고 2015두2611 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2016-12-15_2015두2611.md` (sha256 `b929a3dbc191da6d…`).
원심: 서울고등법원 2015-05-27 선고 2014누1712, precedent-kr `세무/하급심/서울고등법원_2015-05-27_2014누1712.md` (sha256 `d7b8dbc7a99525ad…`).
제1심: 서울행정법원 2014-01-14 선고 2012구합35214, precedent-kr `세무/하급심/서울행정법원_2014-01-14_2012구합35214.md` (sha256 `1a81799b7397acf5…`).
문장 대장: `docs/cit93/ledger/2015두2611.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.DomesticSource.Cases.C2015Du2611

namespace I1

/-!
## 쟁점 2015두2611-1 — 검증용(사후 검증)

법원의 결론: 과세(원천징수 포함)가 적법하다
[s40] 원문: "원심의 이러한 판단은 정당하고"

이 판결이 스스로 세운 법리로 증명함: substance
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s38] 원문: "「대한민국과 벨지움국 간의 소득에 대한 조세의 이중과세회피 및 탈세방지를 위한 협약」" -/
  f1 : w.claimed = some .belgium
  /-- [제1심 서울행정법원 2014-01-14 선고 2012구합35214 · b32] 원문: "피고는 2012. 2. 13. 구 법인세법(2006. 12. 30. 법률 제8141호로 개정되기 전의 것, 이하 같다) 제93조 제7호에 따라 원고 1 회사에게 2004 사업연도 법인세 64,475,216,970원(가산세 24,781,175,538원 포함)을, 원고 2 회사에게 2004 사업연도 법인세 39,576,704,740원(가산세 14,450,233,570원 포함)을 각 부과하였다"
  상급심에서 파기·배척되지 않음: 원심(a13)이 제1심의 처분 경위를 그대로 인용했고(당심에서 고친 부분에 처분 경위는 없음), 대법원은 다투어진 귀속 판단을 수긍하고 상고를 모두 기각했다(s40, s5). 원고 1·2 회사는 명의 양도인 소외 13 회사(SH)가 아니라 그 뒤의 론스타펀드 구성원이다(b14-b16). -/
  f3 : w.taxedAs = .owner

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (4개) -/
structure Assessments (w : World) : Prop where
  /-- [s38] 원문: "SH는 형식상 주체가 되는 데 그쳤던 점" -/
  a1 : w.nominalLacksControl
  /-- [s38] 원문: "론스타펀드III의 임원이나 그 지배관리하에 있던 국내 자산관리회사의 임원 등이 주도적으로 담당" -/
  a2 : w.otherControls
  /-- [s38] 원문: "오로지 한·벨 조세조약을 적용받아 국내에서 양도소득세를 회피하기 위한 목적에서 비롯된 도관회사" -/
  a3 : w.avoidancePurpose
  /-- [s14] 원문: "미국 델라웨어주 법률에 의하여 설립된 유한파트너쉽으로서" -/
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

end VJK.CIT.DomesticSource.Cases.C2015Du2611
