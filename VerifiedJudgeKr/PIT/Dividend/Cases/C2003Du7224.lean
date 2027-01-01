import VerifiedJudgeKr.PIT.Dividend.Rules

/-!
# 대법원 2004-08-20 선고 2003두7224 (종합소득세경정청구거부처분취소)

원문: precedent-kr `세무/대법원/대법원_2004-08-20_2003두7224.md` (sha256 `a1118132941cac29…`).
문장 대장: `docs/pit17/ledger/2003두7224.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Dividend.Cases.C2003Du7224

namespace I1

/-!
## 쟁점 2003두7224-1 — 보정용

법원의 결론: 과세(쟁점에 관한 처분·원심)를 지지한다
[s13] 원문: "원심의 위와 같은 사실인정과 판단은 정당한 것으로 수긍할 수 있고"

이 판결이 스스로 세운 법리로 증명함: treasury_restricted
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "원고는 보통주 8,265,264주와 우선주 143,440주를 소유하고 있었던" -/
  f1 : w.holder = true
  /-- [s11] 원문: "자산재평가적립금 중에서 13,370,358,000원을 자본전입하기로" -/
  f2 : w.event = some .capitalization
  /-- [s11] 원문: "대상은 상법상 자기주식취득이 제한됨에 따라 신주발행된 주식 전부를 원고 등 일반주주들에게만 무상으로 교부하고, 대상이 보유하고 있는 자기주식에 대하여는 신주를 교부하지 아니한" -/
  f3 : w.treasuryHeld = true
  /-- [s11] 원문: "자산재평가적립금 중에서 13,370,358,000원을 자본전입" -/
  f4 : w.source = some .revaluationUnspecified
  /-- [s11] 원문: "원고가 보통주 6,612,211주" -/
  f5 : w.allotted = some 6612211
  /-- [s11] 원문: "원고는 보통주 3,652,926주" -/
  f6 : w.proRata = some 3652926
  /-- [s11] 원문: "1999. 3. 31.경" -/
  f7 : w.date = some 19990331

theorem holding (w : World) (hf : Findings w) : DeemedDividend w := by
  exact .treasury .revaluationUnspecified hf.f1 hf.f2 hf.f3 hf.f4 (Or.inr (Or.inr (Or.inl rfl))) (Or.inl ⟨_, _, hf.f5, hf.f6, by decide⟩) (Or.inl ⟨_, hf.f7, by decide⟩)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    holder := true
    event := some .capitalization
    treasuryHeld := true
    source := some .revaluationUnspecified
    allotted := some 6612211
    proRata := some 3652926
    date := some 19990331 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Dividend.Cases.C2003Du7224
