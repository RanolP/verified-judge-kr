import VerifiedJudgeKr.Crim.AmountTier.Rules

/-!
# 대법원 2022-06-30 선고 2022도3771 (농수산물의원산지표시에관한법률위반·특정경제범죄가중처벌등에관한법률위반(사기)(피고인1에대한예비적죄명:사기)·사기)

원문: precedent-kr `형사/대법원/대법원_2022-06-30_2022도3771.md` (sha256 `89a969f168cc0a9e…`).
문장 대장: `docs/agg3/ledger/2022도3771.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.AmountTier.Cases.C2022Do3771

namespace I1

/-!
## 쟁점 2022도3771-1 — 검증용(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s39] 원문: "편취액의 산정에 관한 법리를 오해하여 필요한 심리를 다하지 않음으로써 판결에 영향을 미친 잘못이 있다"

**미증명** (court_undetermined): 피해자별 이득액이 50억 원을 넘는다는 증명이 부족하고 사기의 피해자가 누구인지도 의문이라고 하면서, 심리 미진을 이유로 파기환송했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s23] 원문: "「특정경제범죄 가중처벌 등에 관한 법률」 제3조의 이득액" -/
  f1 : w.law = .property
  /-- [s42] 원문: "「특정경제범죄 가중처벌 등에 관한 법률」위반(사기) 부분" -/
  f2 : w.base = some .fraud
  /-- [s4] 원문: "서울고법 2022. 2. 10. 선고" -/
  f3 : w.lowerOn = some 20220210

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base0 with
    base := some .fraud
    lowerOn := some 20220210 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base0]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.AmountTier.Cases.C2022Do3771
