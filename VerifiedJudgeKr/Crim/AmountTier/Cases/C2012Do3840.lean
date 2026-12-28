import VerifiedJudgeKr.Crim.AmountTier.Rules

/-!
# 대법원 2012-09-13 선고 2012도3840 (특정경제범죄가중처벌 등에 관한 법률 위반(배임))

원문: precedent-kr `형사/대법원/대법원_2012-09-13_2012도3840.md` (sha256 `424a3582edf7f58c…`).
문장 대장: `docs/agg3/ledger/2012도3840.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.AmountTier.Cases.C2012Do3840

namespace I1

/-!
## 쟁점 2012도3840-1 — 보정용

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s54] 원문: "배임죄에 있어서 손해액 및 이득액 산정에 관한 법리를 오해하고 논리와 경험칙에 반하여 자유심증주의의 한계를 벗어난 위법이 있다"

**미증명** (court_undetermined): 원심이 토지 전체 매매대금의 산술평균액을 종중 토지의 적정매매가격으로 본 것을 단정할 수 없다고 하여 파기환송했을 뿐, 이득액이 얼마인지, 산정할 수 없는지, 제3조에 해당하는지는 말하지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s54] 원문: "특경법 제3조 제1항 제2호로 의율하였으므로" -/
  f1 : w.law = .property
  /-- [s53] 원문: "이 사건 배임행위로 인한 손해액 및 이득액을 인정하고" -/
  f2 : w.base = some .breach
  /-- [s4] 원문: "2012. 3. 16. 선고" -/
  f3 : w.lowerOn = some 20120316

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base0 with
    law := .property
    base := some .breach
    lowerOn := some 20120316 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base0]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.AmountTier.Cases.C2012Do3840
