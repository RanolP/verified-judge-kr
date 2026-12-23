import VerifiedJudgeKr.Gift.NomineeTrust.Rules

/-!
# 대법원 2017-03-22 선고 2014두42117 (증여세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2017-03-22_2014두42117.md` (sha256 `1d96d4229eaf51e6…`).
문장 대장: `docs/gift45/ledger/2014두42117.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.NomineeTrust.Cases.C2014Du42117

namespace I1

/-!
## 쟁점 2014두42117-1 — 검증용(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s11] 원문: "원심은 2003년분 이후의 주식이 2002년분 주식의 매도대금으로 다시 취득된 것인지 등을 심리하지 아니한 채"

**미증명** (court_undetermined): 대법원은 2003년분 이후의 주식이 2002년분 주식의 매도대금으로 재취득된 주식에 '해당할 여지가 있다'고만 하고(s10), 이를 심리하지 않았다는 이유로 파기환송했다(s11, s12). 다시 과세할 수 없는지는 결론을 내지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "수십 종류의 상장주식을 여러 차례 매수·매도하여 주식투자를 한 사실" -/
  f1 : w.asset = .share
  /-- [s9] 원문: "각 원고 명의로 명의개서가 된 사실" -/
  f2 : w.record = .shareRegister

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    asset := .share
    record := .shareRegister }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.NomineeTrust.Cases.C2014Du42117
