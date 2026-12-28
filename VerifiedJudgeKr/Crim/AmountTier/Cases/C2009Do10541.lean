import VerifiedJudgeKr.Crim.AmountTier.Rules

/-!
# 대법원 2011-01-13 선고 2009도10541 (특정경제범죄가중처벌등에관한법률위반(배임))

원문: precedent-kr `형사/대법원/대법원_2011-01-13_2009도10541.md` (sha256 `8bf885387cf7b507…`).
문장 대장: `docs/agg3/ledger/2009도10541.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.AmountTier.Cases.C2009Do10541

namespace I1

/-!
## 쟁점 2009도10541-1 — 보정용

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s20] 원문: "더 나아가 심리하여 위와 같이 재산상 이득액을 산정한 후 그 이득액이 5억 원 이상이 되는지 여부에 따라 특정경제범죄 가중처벌 등에 관한 법률 제3조의 적용 여부를 판단하여야 하는데도"

**미증명** (court_undetermined): 대법원은 이득액 산정이 잘못됐다고 하면서, 이 사건 부동산의 담보가치와 범행 뒤의 잔존 담보가치를 더 심리해 이득액이 5억 원 이상인지 판단하라고 환송했다. 공동담보로 제공된 익산 소재 부동산의 가액도 판결문에 없어 안분액을 계산할 수 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s20] 원문: "특정경제범죄 가중처벌 등에 관한 법률 제3조의 적용 여부" -/
  f1 : w.law = .property
  /-- [s17] 원문: "피고인의 이 사건 배임행위" -/
  f2 : w.base = some .breach
  /-- [s16] 원문: "피고인은 2005. 9. 30. 이 사건 부동산 외에 피고인 소유의 익산 소재 부동산도 공동담보로 제공하여" -/
  f3 : w.endedOn = some 20050930
  /-- [s4] 원문: "광주고법 2009. 9. 18. 선고" -/
  f4 : w.lowerOn = some 20090918

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base0 with
    law := .property
    base := some .breach
    endedOn := some 20050930
    lowerOn := some 20090918 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base0]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.AmountTier.Cases.C2009Do10541
