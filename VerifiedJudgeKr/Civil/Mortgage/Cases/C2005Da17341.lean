import VerifiedJudgeKr.Civil.Mortgage.Rules

/-!
# 대법원 2006-01-26 선고 2005다17341 (근저당권말소)

원문: precedent-kr `민사/대법원/대법원_2006-01-26_2005다17341.md` (sha256 `9b6d9f7f60e052ed…`).
문장 대장: `docs/mort360/ledger/2005다17341.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Mortgage.Cases.C2005Da17341

namespace I1

/-!
## 쟁점 2005다17341-1 — 보정용

법원의 결론: 제364조의 제3취득자가 아니다
[s10] 원문: "이러한 원심판결에는 민법 제364조에서 규정한 제3취득자의 범위 또는 민법 제469조에서 규정한 제3자의 변제의 범위에 관한 법리를 오해한 나머지 판결 결과에 영향을 미친 위법이 있다"

이 판결이 스스로 세운 법리로 증명함: acquirer_junior
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "후순위근저당권자인 원고" -/
  f1 : w.party = some .junior
  /-- [s10] 원문: "이 사건 근저당권의 채권최고액" -/
  f2 : w.kind = some .keun

theorem holding (w : World) (hf : Findings w) : ¬ AcquirerStanding w := by
  simp [AcquirerStanding, hf.f1]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    kind := some .keun
    party := some .junior }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Mortgage.Cases.C2005Da17341
