import VerifiedJudgeKr.Crim.Confiscation.Rules

/-!
# 대법원 1999-05-11 선고 99도963 (특정범죄가중처벌등에관한법률위반(알선수재))

원문: precedent-kr `형사/대법원/대법원_1999-05-11_99도963.md` (sha256 `2504ad53d310ef59…`).
문장 대장: `docs/confisc48/ledger/99도963.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.Confiscation.Cases.C99Do963

namespace I1

/-!
## 쟁점 99도963-1 — 보정용

법원의 결론: 이 피고인에게 이 몫의 몰수·추징을 할 수 있다(필요적이면 해야 한다)
[s13] 원문: "금 65,000,000원 전액을 피고인 1로부터 추징한 조치에 논하는 바와 같은 추징에 대한 법리오해나 심리미진 등의 위법이 있다고 할 수 없다"

**미증명** (vocab_gap): 근거 조항이 특정범죄가중처벌등에관한법률 제13조이고(s11, m1) Basis에 없다. 알선수재로 받은 금품을 말하는 Link도 없다. 또 건넨 돈이 받은 취지에 따른 것인지 독자적인 판단으로 쓴 것인지가 바로 다툼이므로 "독자적인 판단에 따라 경비로서 사용한 것에 불과하다"(s13)에서 flow = spentOwn을 받으면 순환이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "피고인 1에 대한 제1심 판시 제4.의 가. 기재 범죄사실을 유죄로 인정한 조치는 정당하고" -/
  f1 : w.crimeFact = some .convicted
  /-- [s13] 원문: "그 교제비 명목으로 2회에 걸쳐 합계 금 65,000,000원을 교부받아" -/
  f2 : w.side = some .taker
  /-- [s13] 원문: "2회에 걸쳐 합계 금 65,000,000원을 교부받아" -/
  f3 : w.total = some 65000000

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    crimeFact := some .convicted
    side := some .taker
    total := some 65000000 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.Confiscation.Cases.C99Do963
