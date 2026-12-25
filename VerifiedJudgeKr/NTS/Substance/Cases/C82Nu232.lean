import VerifiedJudgeKr.NTS.Substance.Rules

/-!
# 대법원 1983-02-22 선고 82누232 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1983-02-22_82누232.md` (sha256 `b16863f0c4e7021f…`).
문장 대장: `docs/nts14/ledger/82누232.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Substance.Cases.C82Nu232

namespace I1

/-!
## 쟁점 82누232-1 — hold-out(사후 검증)

법원의 결론: 과세처분이 위법하다
[s9] 원문: "위법한 처분이라 하여 이를 취소하였는 바"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "원고들은 댓가나 이익을 받은 바도 없었던" -/
  f1 : w.noConsideration
  /-- [s9] 원문: "1976.12.6" -/
  f2 : w.date = some 19761206
  /-- [s9] 원문: "원고 명의로 소유권이전등기를 한" -/
  f3 : .holder ∈ w.titled

theorem holding (w : World) (hf : Findings w) : NoConsiderationNotTransfer w := by
  exact hf.f1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    titled := [.holder],
    noConsideration := True,
    date := some 19761206 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Substance.Cases.C82Nu232
