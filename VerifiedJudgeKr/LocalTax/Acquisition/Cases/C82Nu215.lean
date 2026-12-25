import VerifiedJudgeKr.LocalTax.Acquisition.Rules

/-!
# 대법원 1983-06-28 선고 82누215 (취득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1983-06-28_82누215.md` (sha256 `1ea27ce3462c0aec…`).
문장 대장: `docs/acq7/ledger/82누215.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Acquisition.Cases.C82Nu215

namespace I1

/-!
## 쟁점 82누215-1 — hold-out(사후 검증)

법원의 결론: 성립하지 않는다
[s12] 원문: "원고가 이를 원시취득 하였음을 전제로 한 피고의 이 사건 부과처분은 위법이라고 할 것이므로"

**미증명** (other): 다툼은 공사비를 댄 원고가 시설을 원시취득하는지이다. ¬builder·vestsInState는 협약 해석에 의한 판단이 곧 결론이라 전제로 받지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "지하도시설물 건설공사" -/
  f1 : w.subject = .newBuilding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    subject := .newBuilding }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.Acquisition.Cases.C82Nu215
