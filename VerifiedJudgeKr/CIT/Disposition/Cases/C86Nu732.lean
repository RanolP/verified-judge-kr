import VerifiedJudgeKr.CIT.Disposition.Rules

/-!
# 대법원 1987-06-09 선고 86누732 (소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1987-06-09_86누732.md` (sha256 `58ab208f8e3d0ae7…`).
문장 대장: `docs/cit67/ledger/86누732.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Disposition.Cases.C86Nu732

namespace I1

/-!
## 쟁점 86누732-1 — hold-out(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s11] 원문: "실질적으로 사외에 유출되었는지 여부를 따져보지도 아니하고"

**미증명** (court_undetermined): 가수금 계상만으로 사외유출을 추정할 수 없고 과세관청이 증명해야 한다며 파기환송했다. 유출 여부는 결론 나지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "가수금 계정에 계상되어 있고" -/
  f1 : w.booking = some .suspense

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    booking := some .suspense }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.Disposition.Cases.C86Nu732
