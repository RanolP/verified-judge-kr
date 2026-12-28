import VerifiedJudgeKr.Crim.AmountTier.Rules

/-!
# 대법원 2015-12-23 선고 2014도11042 (공문서변조·변조공문서행사·사문서변조·변조사문서행사·특정경제범죄가중처벌등에관한법률위반(횡령)[인정된죄명:특정경제범죄가중처벌등에관한법률위반(배임)]·특정경제범죄가중처벌등에관한법률위반(배임)·특정범죄가중처벌등에관한법률위반(허위세금계산서교부등)·범죄수익은닉의규제및처벌등에관한법률위반)

원문: precedent-kr `형사/대법원/대법원_2015-12-23_2014도11042.md` (sha256 `0f8ba5720adcfd9e…`).
문장 대장: `docs/agg3/ledger/2014도11042.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.AmountTier.Cases.C2014Do11042

namespace I1

/-!
## 쟁점 2014도11042-1 — 검증용(사후 검증)

법원의 결론: 가중처벌 조항에 해당한다
[s10] 원문: "특정경제범죄 가중처벌 등에 관한 법률 위반(배임)의 공소사실을 유죄로 인정한 것은 정당하고"

**미증명** (no_facts): 물품대금과 매입대금, 그 차액(이득액)의 액수, 행위일, 행위의 수와 죄수, 적용한 호를 말하는 구절이 없다. s19의 1,145,639,000원은 범죄수익은닉 공소사실의 액수이고 배임의 이득액이라고 한 구절이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s22] 원문: "특정경제범죄 가중처벌 등에 관한 법률 위반(배임)죄" -/
  f1 : w.law = .property
  /-- [s10] 원문: "특정경제범죄 가중처벌 등에 관한 법률 위반(배임)의 공소사실" -/
  f2 : w.base = some .breach
  /-- [s4] 원문: "광주고법 2014. 8. 14. 선고" -/
  f3 : w.lowerOn = some 20140814
  /-- [판결문 전체] 해당 표기가 없다. -/
  f4 : w.endedOn = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f5 : w.endedNotBefore = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f6 : w.citedOldBefore = none

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s10] 원문: "공소사실을 유죄로 인정한 것은 정당하고" -/
  a1 : w.baseCrime

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : w.baseCrime ∧ Covered w := by
  exact ⟨ha.a1, by simp [Covered, hf.f1, hf.f2]⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base0 with
    base := some .breach
    lowerOn := some 20140814
    baseCrime := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base0]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.AmountTier.Cases.C2014Do11042
