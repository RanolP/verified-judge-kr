import VerifiedJudgeKr.Crim.AmountTier.Rules

/-!
# 대법원 2013-05-09 선고 2013도2857 (특정경제범죄가중처벌등에 관한 법률 위반(횡령)·사기·횡령)

원문: precedent-kr `형사/대법원/대법원_2013-05-09_2013도2857.md` (sha256 `31fa495d9d0db516…`).
문장 대장: `docs/agg3/ledger/2013도2857.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.AmountTier.Cases.C2013Do2857

namespace I1

/-!
## 쟁점 2013도2857-1 — 보정용

법원의 결론: 가중처벌 조항에 해당하지 않는다
[s23] 원문: "이 사건에서 피고인의 이득액은 5억 원 미만이므로 위 공소사실에 대하여 더 이상"

**미증명** (no_facts): 여러 부동산에 "각 채권최고액 266,000,000원"을 설정했다는 구절뿐이고, 한 채무의 공동담보라는 구절이 없다. 부동산마다 따로인 채무로 읽으면 5억 원을 넘어 결론이 바뀐다. 5억 원 미만이라는 s23은 다툰 액수의 결론이라 근거로 쓰면 순환이다. 한 채무의 공동담보이면 가중처벌에 해당하지 않는다는 것만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s22] 원문: "특경가법 제3조 제1항의 적용과 관련하여" -/
  f1 : w.law = .property
  /-- [s16] 원문: "형법 제355조 제1항을 적용하여 특경가법 위반(횡령)의 죄책을 인정하였고, 원심도 제1심의 위와 같은 판단을 유지하였다" -/
  f2 : w.base = some .embezzlement
  /-- [s12] 원문: "위 각 부동산에 관하여 각 채권최고액 266,000,000원, 근저당권자 와부농업협동조합으로 하는 근저당권설정등기를 각 마쳤는데" -/
  f4 : w.exhaustive = true
  /-- [s12] 원문: "2005. 6. 10. 피해자로부터 승낙을 받지 아니하고 임의로" -/
  f5 : w.endedOn = some 20050610
  /-- [s4] 원문: "서울고법 2013. 2. 8. 선고 2012노2856 판결" -/
  f6 : w.lowerOn = some 20130208

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : (∃ s, 0 ≤ s ∧ s ≤ 266000000 ∧ w.acts = [⟨.pledge s, .self, none, none, none⟩]) → Excluded w := by
  rintro ⟨s, h0, hle, h3⟩
  have hs : sumActs (countedActs w) = s + 0 := by simp only [countedActs, h3]; rfl
  have e0 : s + 0 = s := by unfold Won at *; omega
  refine ⟨by simp [DomesticOk, hf.f1], Or.inr (Or.inr (Or.inr (Or.inl ⟨by simp [hf.f1], hf.f4, ?_, ?_⟩)))⟩
  · intro x hx
    rw [h3] at hx
    simp at hx
    subst hx
    exact h0
  · rw [hs, e0]
    simp only [Applies, hf.f1, hf.f5, hf.f6]
    refine ⟨by decide, ?_⟩
    have h1 : ¬ ((5000000000 : Int) ≤ s) := by unfold Won at *; omega
    have h2 : ¬ ((500000000 : Int) ≤ s) := by unfold Won at *; omega
    have hv : lightest .property 20050610 20130208 s = Version.bracket ⟨19901231, [⟨1, 5000000000, 2, 5⟩, ⟨2, 500000000, 1, 3⟩]⟩ s := rfl
    rw [hv]
    simp [Version.bracket, List.find?, h1, h2]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base0 with
    law := .property
    base := some .embezzlement
    acts := [⟨.pledge 266000000, .self, none, none, none⟩]
    exhaustive := true
    endedOn := some 20050610
    lowerOn := some 20130208 }

theorem consistent : Findings model := by
  exact ⟨rfl, rfl, rfl, rfl, rfl⟩

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.AmountTier.Cases.C2013Do2857
