import VerifiedJudgeKr.PIT.TimingTransfer.Rules

/-!
# 대법원 2011-06-24 선고 2008두20871 (종합소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2011-06-24_2008두20871.md` (sha256 `fe0fbb080b0e790d…`).
원심: 대구고등법원 2008-10-17 선고 2008누243, precedent-kr `세무/하급심/대구고등법원_2008-10-17_2008누243.md` (sha256 `4393aa0e0bb51c8a…`).
문장 대장: `docs/pit39/ledger/2008두20871.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.TimingTransfer.Cases.C2008Du20871

namespace I1

/-!
## 쟁점 2008두20871-1 — 이전 시험(사후 검증)

법원의 결론: 처분(귀속 판단)이 적법하다
[s13] 원문: "이 사건 이자소득의 수입시기에 관한 원심의 판단은 정당한 것으로 수긍할 수 있다"

이 판결이 스스로 세운 법리로 증명함: provisionalDividend
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "나머지 406,992,900원은 이자의 변제에 각 충당된 사실" -/
  f1 : w.item = Item.loanInterest
  /-- [s12] 원문: "2004. 11. 19. 소외 2의 부동산에 대한 강제집행절차에서 이 사건 대여원리금 중 461,345,781원(이하 ‘쟁점배당금’이라 한다)을 배당받았으며" -/
  f2 : w.received = some 20041119
  /-- [원심 대구고등법원 2008-10-17 선고 2008누243 · a28] 원문: "2004년 귀속 종합소득세를 당초의 14,559,590원에서 189,748,400원"
  상급심에서 파기·배척되지 않음: 처분의 경위로 당사자 사이에 다툼 없는 사실(a11). 상고이유는 수입시기의 법리와 구상금채권 충당만 다투었고 상고가 기각되었다 -/
  f3 : w.year = some 2004
  /-- [원심 대구고등법원 2008-10-17 선고 2008누243 · a28] 원문: "2003년까지의 변제금액 1,745,647,119원의 전액 및 2004년 변제금액 461,345,781원 중 54,352,881원 합계 18억 원(1,745,647,119원 ＋ 54,352,881원)을 쟁점대여금의 원금 변제에 충당하고, 2004년 나머지 406,992,900원과"
  상급심에서 파기·배척되지 않음: 처분의 경위로 당사자 사이에 다툼 없는 사실(a11). 상고이유는 수입시기의 법리와 구상금채권 충당만 다투었고 상고가 기각되었다 -/
  f4 : w.interestSetAside = true
  /-- [s12] 원문: "이를 집행권원으로 하여 2004. 11. 19. 소외 2의 부동산에 대한 강제집행절차에서 이 사건 대여원리금 중 461,345,781원(이하 ‘쟁점배당금’이라 한다)을 배당받았으며" -/
  f5 : w.byProvisionalExec = true
  /-- [원심 대구고등법원 2008-10-17 선고 2008누243 · a58] 원문: "피고가 쟁점배당금 중 이자에 해당하는 금액을 2004년의 귀속소득으로 본 것"
  상급심에서 파기·배척되지 않음: 처분의 경위로 당사자 사이에 다툼 없는 사실(a11). 상고이유는 수입시기의 법리와 구상금채권 충당만 다투었고 상고가 기각되었다 -/
  f6 : w.disp = true

theorem holding (w : World) (hf : Findings w) : Upheld w := by
  exact Or.inl ⟨hf.f6, 20041119, .provisionalDividend _ hf.f1 hf.f4 hf.f5 hf.f2 (by decide), hf.f3⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    item := Item.loanInterest
    received := some 20041119
    year := some 2004
    interestSetAside := true
    byProvisionalExec := true
    disp := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.TimingTransfer.Cases.C2008Du20871
