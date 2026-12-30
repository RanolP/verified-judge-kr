import VerifiedJudgeKr.Crim.AmountTier.Rules

/-!
# 서울고등법원 2009-03-26 선고 2009노86 (특정경제범죄가중처벌등에관한법률위반(횡령)(인정된죄명:횡령)·사기)

원문: precedent-kr `형사/하급심/서울고등법원_2009-03-26_2009노86.md` (sha256 `e671e09a43584581…`).
문장 대장: `docs/agg3/ledger/2009노86.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.AmountTier.Cases.C2009No86

namespace I1

/-!
## 쟁점 2009노86-1 — 보정용

법원의 결론: 가중처벌 조항에 해당하지 않는다
[s38] 원문: "그 이득액이 각각 5억 원에 이르지 못하고, 달리 이 사건 각 횡령 범행으로 인한 피고인의 이득액이 각각 5억 원 이상이 됨을 인정할 증거가 없으므로, 원심의 판단은 정당한 것으로 수긍이 가고"

이 판결이 스스로 세운 법리로 증명함: pledge
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [m2] 원문: "특정경제범죄 가중처벌 등에 관한 법률 제3조 제1항" -/
  f1 : w.law = .property
  /-- [m3] 원문: "형법 제355조 제1항" -/
  f2 : w.base = some .embezzlement
  /-- [s29] 원문: "위 기계들에 의하여 담보되는 피담보채권액인 미화 380,000불(위 공소 사실 기재 대출일인 2005. 11. 8.경 1달러 당 외국환매매기준율인 1050.10원으로 환산하면 399,038,000원이다)" -/
  f3 : w.acts = [⟨.pledge 399038000, .self, none, none, none⟩]
  /-- [s38] 원문: "피해자 회사들의 기계들에 의하여 담보되는 피담보채권액은 미화 380,000불로써" -/
  f4 : w.exhaustive = true
  /-- [s29] 원문: "대출일인 2005. 11. 8.경" -/
  f5 : w.endedOn = some 20051108
  /-- [s5] 원문: "서울남부지법 2008. 12. 19. 선고 2008고합424 판결" -/
  f6 : w.lowerOn = some 20081219

theorem holding (w : World) (hf : Findings w) : Excluded w := by
  refine ⟨by simp [DomesticOk, hf.f1], Or.inr (Or.inr (Or.inr (Or.inl ⟨by simp [hf.f1], hf.f4, ?_, ?_⟩)))⟩
  · simp only [hf.f3]; decide
  · have hs : sumActs (countedActs w) = 399038000 := by simp only [countedActs, coveredFrom, hf.f1, hf.f2, hf.f3]; decide
    rw [hs]
    simp only [Applies, hf.f1, hf.f5, hf.f6]
    exact ⟨by decide, by decide⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base0 with
    law := .property
    base := some .embezzlement
    acts := [⟨.pledge 399038000, .self, none, none, none⟩]
    exhaustive := true
    endedOn := some 20051108
    lowerOn := some 20081219 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base0]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.AmountTier.Cases.C2009No86
