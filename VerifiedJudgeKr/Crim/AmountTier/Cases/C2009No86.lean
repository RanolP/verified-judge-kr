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

**미증명** (rule_gap): 한 번의 담보제공으로 두 피해자 회사에 대한 횡령죄가 각각 성립하고 상상적 경합이 되는 사안이다. Separate는 피해자마다 따로 한 행위(separateActs = some true)를 요구하고 AmountIs는 하나의 죄를 요구해, 한 행위로 여러 피해자를 해친 상상적 경합이 어느 쪽에도 들지 않는다. 피해자별 이득액의 상한을 전체 피담보채권액에서 끌어내는 규칙도 없다. "각각 5억 원에 이르지 못"한다는 것은 다툰 액수에 대한 결론이라 eachBelow로 받지 않았다(받으면 순환).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [m2] 원문: "특정경제범죄 가중처벌 등에 관한 법률 제3조 제1항" -/
  f1 : w.law = .property
  /-- [m3] 원문: "형법 제355조 제1항" -/
  f2 : w.base = some .embezzlement
  /-- [s29] 원문: "위 기계들에 의하여 담보되는 피담보채권액인 미화 380,000불(위 공소 사실 기재 대출일인 2005. 11. 8.경 1달러 당 외국환매매기준율인 1050.10원으로 환산하면 399,038,000원이다)" -/
  f3 : ∃ m p, w.acts = [⟨.mortgage m p 399038000, .self, none, none, none⟩]
  /-- [s38] 원문: "피해자 회사들의 기계들에 의하여 담보되는" -/
  f4 : w.victimsDiffer = some true
  /-- [s29] 원문: "대출일인 2005. 11. 8.경" -/
  f5 : w.endedOn = some 20051108
  /-- [s5] 원문: "서울남부지법 2008. 12. 19. 선고 2008고합424 판결" -/
  f6 : w.lowerOn = some 20081219

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : sumActs w.acts ≤ 399038000 ∧ ∀ a, a ≤ 399038000 → Applies w a none := by
  obtain ⟨m, p, h3⟩ := hf.f3
  have key : ∀ x : Int, max 0 (min x 399038000) + 0 ≤ 399038000 := by intro x; omega
  refine ⟨by rw [h3]; exact key (m - p), ?_⟩
  intro a hle
  simp only [Applies, hf.f1, hf.f5, hf.f6]
  refine ⟨by decide, ?_⟩
  have h1 : ¬ ((5000000000 : Int) ≤ a) := by unfold Won at *; omega
  have h2 : ¬ ((500000000 : Int) ≤ a) := by unfold Won at *; omega
  have hv : lightest .property 20051108 20081219 a = Version.bracket ⟨19901231, [⟨1, 5000000000, 2, 5⟩, ⟨2, 500000000, 1, 3⟩]⟩ a := rfl
  rw [hv]
  simp [Version.bracket, List.find?, h1, h2]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base0 with
    law := .property
    base := some .embezzlement
    acts := [⟨.mortgage 690800000 0 399038000, .self, none, none, none⟩]
    victimsDiffer := some true
    endedOn := some 20051108
    lowerOn := some 20081219 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base0]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.AmountTier.Cases.C2009No86
