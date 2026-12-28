import VerifiedJudgeKr.Crim.AmountTier.Rules

/-!
# 대법원 2000-02-25 선고 99도4305 (살인미수교사·특정경제범죄가중처벌등에관한법률위반(사기)·폭력행위등처벌에관한법률위반·사기·위증·변호사법위반·폭력행위등처벌에관한법률위반(인정된죄명:공갈))

원문: precedent-kr `형사/대법원/대법원_2000-02-25_99도4305.md` (sha256 `ac74bcc20aaf4a98…`).
문장 대장: `docs/agg3/ledger/99도4305.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.AmountTier.Cases.C99Do4305

namespace I1

/-!
## 쟁점 99도4305-1 — 보정용

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s34] 원문: "특별한 사정이 있는지의 여부를 좀 더 심리하고"

**미증명** (court_undetermined): 합자회사 지분의 이득액을 양도가액(6억 원)으로 볼 수 없는 특별한 사정이 있는지, 그에 따라 공소시효가 완성되었는지를 환송심의 심리에 맡겼다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s33] 원문: "특정경제범죄가중처벌등에관한법률 제3조 소정의 이득액" -/
  f1 : w.law = .property
  /-- [s43] 원문: "특정경제범죄가중처벌등에관한법률위반(사기)죄" -/
  f2 : w.base = some .fraud
  /-- [s4] 원문: "광주고법 1999. 9. 2. 선고" -/
  f3 : w.lowerOn = some 19990902

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base0 with
    base := some .fraud
    lowerOn := some 19990902 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base0]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.AmountTier.Cases.C99Do4305
