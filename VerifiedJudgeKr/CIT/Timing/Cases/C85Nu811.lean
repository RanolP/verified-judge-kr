import VerifiedJudgeKr.CIT.Timing.Rules

/-!
# 대법원 1989-12-26 선고 85누811 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1989-12-26_85누811.md` (sha256 `b4382ee1d108188b…`).
문장 대장: `docs/cit40/ledger/85누811.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Timing.Cases.C85Nu811

namespace I2

/-!
## 쟁점 85누811-2 — hold-out(사후 검증)

법원의 결론: 결론을 내지 않았다

**미증명** (court_undetermined): 대납액이 당연히 1981 사업연도 손금은 아니라며 원심을 파기했을 뿐 처분의 귀속 판단에 대한 결론은 내지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "1981. 사업연도(1981.1.1.부터 1981.12.31.까지)" -/
  f1 : w.yStart = some 19810101
  /-- [s9] 원문: "1981. 사업연도(1981.1.1.부터 1981.12.31.까지)" -/
  f2 : w.yEnd = some 19811231

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    yStart := some 19810101
    yEnd := some 19811231 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.CIT.Timing.Cases.C85Nu811
