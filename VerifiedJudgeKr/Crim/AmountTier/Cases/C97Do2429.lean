import VerifiedJudgeKr.Crim.AmountTier.Rules

/-!
# 대법원 1998-05-08 선고 97도2429 (특정범죄가중처벌등에관한법률위반(조세)·조세범처벌법위반)

원문: precedent-kr `형사/대법원/대법원_1998-05-08_97도2429.md` (sha256 `733005b6f9b80c79…`).
문장 대장: `docs/agg3/ledger/97도2429.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.AmountTier.Cases.C97Do2429

namespace I1

/-!
## 쟁점 97도2429-1 — hold-out(사후 검증)

법원의 결론: 가중처벌 조항에 해당하지 않는다
[s12] 원문: "원심의 위와 같은 사실인정과 판단은 정당한 것으로 수긍이 가고"

**미증명** (rule_gap): 순환: 규칙의 '신분 없는 공범은 납세의무자별로 죄가 선다'는 갈래를 쓰려면 피고인이 납세의무자도 행위자도 아닌 공범이라는 것(outsider)이 필요하다. 그런데 검사가 다툰 점이 바로 원천징수의무자가 조세포탈의 주체인가 공범에 불과한가이고(s12의 '원천징수에 있어서의 조세포탈의 주체'), 판결은 원천징수의무자라는 사실에서 공범에 불과하다는 평가를 s9의 법리로 끌어냈다. 규칙에는 원천징수의무자를 공범으로 보는 단계가 없어 이 평가를 사실로 적지 않고는 끌어낼 수 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (8개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "특가법 제8조 제1항 제2호의 적용 하한" -/
  f1 : w.law = .tax
  /-- [s11] 원문: "조세범처벌법 제9조 제1항 제3호 소정의 조세포탈죄" -/
  f2 : w.base = some .taxEvasion
  /-- [s11] 원문: "그 각 포탈세액이 '용등사해'의 경우 금 108,307,584원, '동방불패'의 경우 금 110,707,119원" -/
  f3 : w.acts = [⟨.cash 108307584, .self, none, none, none⟩, ⟨.cash 110707119, .self, none, none, none⟩]
  /-- [s11] 원문: "'용등사해'의 경우 금 108,307,584원, '동방불패'의 경우 금 110,707,119원으로서 특가법 제8조 제1항 제2호의 적용 하한인 금 200,000,000원에 미달" -/
  f4 : w.eachBelow = some 200000000
  /-- [s11] 원문: "'용등사해' 및 '동방불패'라는 영화" -/
  f5 : w.multi = some true
  /-- [s11] 원문: "1992년도에 '용등사해' 및 '동방불패'라는 영화를 홍콩 소재 영화수출회사로부터 수입하였으나" -/
  f6 : w.endedNotBefore = some 19920101
  /-- [s4] 원문: "서울고법 1997. 9. 9. 선고" -/
  f7 : w.lowerOn = some 19970909
  /-- [판결문 전체] 해당 표기가 없다. -/
  f8 : w.endedOn = none

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.outsider = some true → Excluded w := by
  intro ho
  refine ⟨(by unfold DomesticOk; rw [hf.f1]; intro h; cases h), Or.inr (Or.inl ⟨Or.inr (Or.inr (Or.inl ⟨hf.f1, ho⟩)), 200000000, hf.f4, ?_⟩)⟩
  simp only [Applies, hf.f1, hf.f6, hf.f7, hf.f8]
  exact ⟨by decide, by decide, by decide⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base0 with
    law := .tax
    base := some .taxEvasion
    acts := [⟨.cash 108307584, .self, none, none, none⟩, ⟨.cash 110707119, .self, none, none, none⟩]
    eachBelow := some 200000000
    multi := some true
    endedNotBefore := some 19920101
    lowerOn := some 19970909 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base0]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.AmountTier.Cases.C97Do2429
