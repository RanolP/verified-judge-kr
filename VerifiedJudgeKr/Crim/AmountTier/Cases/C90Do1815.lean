import VerifiedJudgeKr.Crim.AmountTier.Rules

/-!
# 대법원 1990-10-16 선고 90도1815 (특정경제범죄가중처벌등에관한법률위반,폭력행위등처벌에관한법률위반,공갈)

원문: precedent-kr `형사/대법원/대법원_1990-10-16_90도1815.md` (sha256 `196422f895663457…`).
문장 대장: `docs/agg3/ledger/90도1815.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.AmountTier.Cases.C90Do1815

namespace I1

/-!
## 쟁점 90도1815-1 — hold-out(사후 검증)

법원의 결론: 가중처벌 조항에 해당한다
[s19] 원문: "특정경제범죄가중처벌등에관한법률위반(공갈)죄에 관한 법리오해가 있다고 주장하는 것이어서 이유 없다"

**미증명** (rule_gap): 순환: 다툰 점이 이득액(약정한 3,300평으로 정하는지, 뒤에 줄어든 면허 면적을 고려하는지)이다. 약정한 면적의 권리를 '취득한 것'으로 적는 순간 그 답을 전제로 받게 되고, 약정한 이익은 뒤의 사정변경·실현 여부·조건과 관계없이 기수시기의 가액으로 본다는 법리(s14, s15, s18)는 규칙에 없다. 범행일을 직접 말하는 구절도 없다(1987. 9. 29.은 평당가격의 기준일로만 나온다). 대법원은 몇 호인지도 적지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [m3] 원문: "특정경제범죄가중처벌등에관한법률 제3조 제1항" -/
  f1 : w.law = .property
  /-- [s14] 원문: "공갈범행" -/
  f2 : w.base = some .extortion
  /-- [s5] 원문: "1990.6.2. 선고" -/
  f3 : w.lowerOn = some 19900602

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s10] 원문: "원심의 사실인정을 수긍할 수 있고" -/
  a1 : w.baseCrime

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : w.baseCrime ∧ Covered w := by
  exact ⟨ha.a1, by simp [Covered, hf.f1, hf.f2]⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base0 with
    law := .property
    base := some .extortion
    lowerOn := some 19900602
    baseCrime := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base0]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.AmountTier.Cases.C90Do1815
