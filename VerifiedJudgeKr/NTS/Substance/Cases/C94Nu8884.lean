import VerifiedJudgeKr.NTS.Substance.Rules

/-!
# 대법원 1995-11-10 선고 94누8884 (종합소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1995-11-10_94누8884.md` (sha256 `b033a7d10d2fc948…`).
문장 대장: `docs/nts14/ledger/94누8884.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Substance.Cases.C94Nu8884

namespace I1

/-!
## 쟁점 94누8884-1 — hold-out(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s12] 원문: "심리를 다하지 아니하여"

**미증명** (court_undetermined): 원고의 출자액과 탈퇴하며 받은 재산의 가액이 확정되지 않아 과세할 부분을 정할 수 없다. 옛 값(unlawful)과 다르게 결론 없음으로 적었다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "1989. 3. 4." -/
  f1 : w.date = some 19890304

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    date := some 19890304 }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Substance.Cases.C94Nu8884
