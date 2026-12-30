import VerifiedJudgeKr.Crim.AmountTier.Rules

/-!
# 대법원 2008-03-27 선고 2007도7561 (특정범죄가중처벌등에관한법률위반(조세)·공문서위조·위조공문서행사)

원문: precedent-kr `형사/대법원/대법원_2008-03-27_2007도7561.md` (sha256 `07d7bbc73ad6cd38…`).
문장 대장: `docs/agg3/ledger/2007도7561.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.AmountTier.Cases.C2007Do7561

namespace I1

/-!
## 쟁점 2007도7561-1 — 보정용

법원의 결론: 가중처벌 조항에 해당하지 않는다
[s10] 원문: "특정범죄 가중처벌 등에 관한 법률 제8조 제1항 소정의 조세포탈죄에 해당하지 아니하고"

이 판결이 스스로 세운 법리로 증명함: local_tax
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "특정범죄 가중처벌 등에 관한 법률 제8조 제1항" -/
  f1 : w.law = .tax
  /-- [s10] 원문: "이 사건 담배소비세 등 지방세포탈의 점" -/
  f2 : w.base = some .localTax
  /-- [s4] 원문: "서울고법 2007. 8. 16. 선고" -/
  f3 : w.lowerOn = some 20070816

theorem holding (w : World) (hf : Findings w) : Excluded w := by
  refine ⟨by simp [DomesticOk, hf.f1], Or.inr (Or.inr (Or.inr (Or.inr ⟨Or.inr ⟨hf.f1, hf.f2⟩, Or.inr ⟨20070816, hf.f3, ?_⟩⟩)))⟩
  simp only [coveredFrom, hf.f1, hf.f2]
  decide

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base0 with
    law := .tax
    base := some .localTax
    lowerOn := some 20070816 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base0]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.AmountTier.Cases.C2007Do7561
