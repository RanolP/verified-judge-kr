import VerifiedJudgeKr.Crim.AmountTier.Rules

/-!
# 대법원 2009-09-24 선고 2008도9213 (특정경제범죄가중처벌등에관한법률위반(배임))

원문: precedent-kr `형사/대법원/대법원_2009-09-24_2008도9213.md` (sha256 `50f643a56855d8fd…`).
문장 대장: `docs/agg3/ledger/2008도9213.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.AmountTier.Cases.C2008Do9213

namespace I1

/-!
## 쟁점 2008도9213-1 — 보정용

법원의 결론: 가중처벌 조항에 해당하지 않는다
[s10] 원문: "특정경제범죄 가중처벌 등에 관한 법률 위반(배임)죄가 적용되는 50억 원 또는 5억 원 이상이라고 인정하기에 부족하며"

**미증명** (no_facts): 순환: 이득액을 5억 원 이상으로 산정할 수 있는지가 다툰 점이어서 '구체적으로 확정할 수 없는'이라는 평가(unascertainable)를 전제로 받지 않았다. 재료로 계산하는 길도 없다. 산식(s10)에 드는 아파트 시가와 피해은행에 설정해 주기로 한 근저당권의 채권최고액이 적혀 있지 않고, Gain에는 이 산식(약속한 담보가치 가운데 상실된 부분)이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "특정경제범죄 가중처벌 등에 관한 법률 위반(배임)죄" -/
  f1 : w.law = .property
  /-- [s10] 원문: "형법상의 배임죄에는 해당하나" -/
  f2 : w.base = some .breach
  /-- [s10] 원문: "공소외인 주식회사에게 1순위 근저당권을 설정하여 줌으로써" -/
  f3 : w.multi = some false
  /-- [s10] 원문: "피해은행으로 하여금" -/
  f4 : w.victimsDiffer = some false
  /-- [s10] 원문: "구체적으로 확정할 수 없는 손해 등을 입게 하였으므로" -/
  f5 : w.exhaustive = false
  /-- [s4] 원문: "2008. 9. 24. 선고" -/
  f6 : w.lowerOn = some 20080924

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.unascertainable → Excluded w := by
  intro h
  exact ⟨by simp [DomesticOk, hf.f1], Or.inr (Or.inr (Or.inl ⟨hf.f5, h⟩))⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base0 with
    law := .property
    base := some .breach
    multi := some false
    victimsDiffer := some false
    lowerOn := some 20080924 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base0]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.AmountTier.Cases.C2008Do9213
