import VerifiedJudgeKr.Crim.AmountTier.Rules

/-!
# 대법원 2000-03-24 선고 2000도28 (특정경제범죄가중처벌등에관한법률위반(배임))

원문: precedent-kr `형사/대법원/대법원_2000-03-24_2000도28.md` (sha256 `6fb01346eb3dacf1…`).
문장 대장: `docs/agg3/ledger/2000도28.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.AmountTier.Cases.C2000Do28

namespace I1

/-!
## 쟁점 2000도28-1 — 보정용

법원의 결론: 가중처벌 조항에 해당한다
[s12] 원문: "특정경제범죄가중처벌등에관한법률위반(배임)죄로 의율한 원심의 조치는 타당하다"

**미증명** (no_facts): 대출금 액수("판시 금원"이라고만 함)와 대출일을 말하는 구절이 없고 제3조의 몇 호를 적용했는지도 적지 않아 AmountIs와 Applies를 세울 수 없다. 포괄일죄 여부도 다툰 점이라 singleIntent·sameMethod를 전제로 받지 않았다(받으면 순환).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "특정경제범죄가중처벌등에관한법률위반(배임)죄로 의율한" -/
  f1 : w.law = .property
  /-- [s9] 원문: "판시 업무상배임죄" -/
  f2 : w.base = some .breach
  /-- [s4] 원문: "1999. 12. 14. 선고" -/
  f3 : w.lowerOn = some 19991214
  /-- [s12] 원문: "이 사건 부실대출행위를 포괄일죄로 보아" -/
  f4 : w.multi = some true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "피고인에게 판시 업무상배임죄의 범의가 인정된다고 본 원심의 조처를 수긍할 수 있고" -/
  a1 : w.baseCrime

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : Covered w := by
  simp [Covered, hf.f1, hf.f2]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base0 with
    law := .property
    base := some .breach
    lowerOn := some 19991214
    multi := some true
    baseCrime := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base0]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.AmountTier.Cases.C2000Do28
