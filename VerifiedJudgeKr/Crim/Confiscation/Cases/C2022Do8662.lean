import VerifiedJudgeKr.Crim.Confiscation.Rules

/-!
# 대법원 2022-11-17 선고 2022도8662 (사기)

원문: precedent-kr `형사/대법원/대법원_2022-11-17_2022도8662.md` (sha256 `8b2e9e516da15891…`).
문장 대장: `docs/confisc48/ledger/2022도8662.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.Confiscation.Cases.C2022Do8662

namespace I1

/-!
## 쟁점 2022도8662-1 — 검증용(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s32] 원문: "법리를 오해함으로써 필요한 심리를 다하지 않아 판결에 영향을 미친 잘못이 있다"

**미증명** (court_undetermined): 공소가 제기되지 않은 범죄사실로는 몰수할 수 없다는 법리(s27, s29)는 밝혔으나, 이 사건 압수현금이 공소제기된 피해자에 대한 사기와 관련된 것인지는 원심이 밝히지 않았다며(s31) 심리미진으로 환송했다. 근거 조항인 부패재산몰수법 제6조도 Basis에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s16] 원문: "5만 원권 2,686매(압수된 증제1호)와 1만 원권 200매(압수된 증제2호)" -/
  f1 : w.asset = some .tangible
  /-- [s16] 원문: "등이 압수되었다" -/
  f2 : w.state = some .present

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    asset := some .tangible
    state := some .present }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.Confiscation.Cases.C2022Do8662
