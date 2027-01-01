import VerifiedJudgeKr.Gift.Valuation.Rules

/-!
# 대법원 2013-06-13 선고 2013두1850 (증여세 부과처분 취소)

원문: precedent-kr `세무/대법원/대법원_2013-06-13_2013두1850.md` (sha256 `eb98122839328a7a…`).
문장 대장: `docs/inh60/ledger/2013두1850.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.Valuation.Cases.C2013Du1850

namespace I1

/-!
## 쟁점 2013두1850-1 — 보정용

법원의 결론: 과세관청의 평가방법이 적법하다
[s15] 원문: "이 사건 증여재산에 관하여 증여일인 2008. 4. 3.에 공동근저당권이 설정되었으므로 다른 특별한 사정이 없는 한 이 사건 증여재산이 담보하는 채권액, 즉 이 사건 제1부동산과 제2부동산이 담보하는 채권액 중 증여일 현재의 각 부동산 가액으로 안분하여 계산한 금액을 상증세법 시행령 제63조 제1항 제3호 소정의 ‘평가기준일 현재 당해 재산이 담보하는 채권액’으로 볼 수 있다"

이 판결이 스스로 세운 법리로 증명함: pledge_same_day
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세 및 증여세법(2010. 1. 1. 법률 제9916호로 개정되기 전의 것) 제60조" -/
  f1 : w.act = some .ietga
  /-- [s15] 원문: "증여일인 2008. 4. 3." -/
  f2 : w.cause = .gift
  /-- [s15] 원문: "증여일인 2008. 4. 3." -/
  f3 : w.baseDate = 20080403
  /-- [s14] 원문: "소외 1은 2008. 4. 3. 주식회사 미래상호저축은행으로부터 35억 원을 대출받으면서 이 사건 제1부동산과 제2부동산을 공동근저당의 목적물로 하여 이들 부동산에 관하여 그 명의로 채권최고액 45억 5,000만 원의 근저당권설정등기를 마쳐 주었다" -/
  f4 : w.pledge = some (.setOn 20080403)
  /-- [s14] 원문: "이 사건 제1부동산과 제2부동산을 공동근저당의 목적물로 하여" -/
  f5 : w.jointPledge = true

theorem holding (w : World) (hf : Findings w) : w.special ≠ some true → ApportionedClaimApplies w := by
  intro hs
  have hn : NewLaw w := by simp [NewLaw, hf.f1]
  exact ⟨hn, ⟨Or.inr ⟨hn, Or.inr (by rw [hf.f3]; decide)⟩, _, hf.f4, Or.inr ⟨hf.f3.symm, hf.f2, hn, hs⟩⟩, hf.f5⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .ietga
    cause := .gift
    baseDate := 20080403
    pledge := some (.setOn 20080403)
    jointPledge := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.Valuation.Cases.C2013Du1850
