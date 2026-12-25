import VerifiedJudgeKr.NTS.Substance.Rules

/-!
# 대법원 2007-09-06 선고 2006두18522 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2007-09-06_2006두18522.md` (sha256 `31fa16f21daf0aaa…`).
문장 대장: `docs/nts14/ledger/2006두18522.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Substance.Cases.C2006Du18522

namespace I4

/-!
## 쟁점 2006두18522-4 — 보정용

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s21] 원문: "아무런 심리·판단을 하지 아니한 채"

**미증명** (court_undetermined): 광고용역 매출이 이중으로 과세표준에 들어갔는지를 원심이 판단하지 않았다는 이유로 파기환송했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s17] 원문: "디지틀조선애드는 계약주체가 변경되지 아니한 기존 광고주에게 광고대행용역을 제공하고" -/
  f1 : .behind ∈ w.operated
  /-- [s17] 원문: "원고 명의로 세금계산서를 발행한 사실" -/
  f2 : .holder ∈ w.titled
  /-- [s17] 원문: "일정액의 매체사용료를 디지틀조선애드로부터 지급받으면서" -/
  f3 : .holder ∈ w.received

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    operated := [.behind],
    titled := [.holder],
    received := [.holder] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I4

end VJK.NTS.Substance.Cases.C2006Du18522
