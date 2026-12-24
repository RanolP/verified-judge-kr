import VerifiedJudgeKr.NTS.Audit.Rules

/-!
# 대법원 2019-01-31 선고 2018두53849 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2019-01-31_2018두53849.md` (sha256 `a2a456ecf43e1f65…`).
문장 대장: `docs/nts81/ledger/2018두53849.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS81.Cases.C2018Du53849

namespace I3

/-!
## 쟁점 2018두53849-3 — 검증용(사후 검증)

법원의 결론: 주장된 사유로는 위법하지 않다
[s28] 원문: "원심의 위와 같은 판단에 세무조사의 절차상 하자 등에 대한 심리를 다하지 아니하거나 법리를 오해한 잘못이 없다"

**미증명** (other): 다툼은 비정기조사 선정사유('명백한 자료')가 있었는지다. 근거는 그 사유가 인정된다는 원심 판단 하나(s24)뿐이어서 전제(selHeld .clearMaterial)로 받으면 결론과 같아진다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s26] 원문: "세무조사기간 중" -/
  f1 : w.laterFormalAudit = true
  /-- [s24] 원문: "객관성과 합리성이 충분히 뒷받침되는 자료에 의해" -/
  f2 : w.selectionRaised = some [.clearMaterial]

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    laterFormalAudit := true
    selectionRaised := some [.clearMaterial] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

namespace I4

/-!
## 쟁점 2018두53849-4 — 검증용(사후 검증)

법원의 결론: 주장된 사유로는 위법하지 않다
[s28] 원문: "원심의 위와 같은 판단에 세무조사의 절차상 하자 등에 대한 심리를 다하지 아니하거나 법리를 오해한 잘못이 없다"

**미증명** (rule_gap): 사전통지 생략(법 제81조의7① 단서)의 적법 요건을 규칙에 두지 않았다. 판단 근거도 '증거인멸이 우려되는 상황'이라는 원심 판단(s25)이 곧 단서 요건이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s26] 원문: "세무조사기간 중" -/
  f1 : w.laterFormalAudit = true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    laterFormalAudit := true }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I4

end VJK.NTS81.Cases.C2018Du53849
