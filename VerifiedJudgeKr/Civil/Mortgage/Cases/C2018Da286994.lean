import VerifiedJudgeKr.Civil.Mortgage.Rules

/-!
# 대법원 2021-01-28 선고 2018다286994 (부당이득금)

원문: precedent-kr `민사/대법원/대법원_2021-01-28_2018다286994.md` (sha256 `48df56d002bde6e7…`).
문장 대장: `docs/mort360/ledger/2018다286994.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Mortgage.Cases.C2018Da286994

namespace I1

/-!
## 쟁점 2018다286994-1 — 검증용(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s36] 원문: "새롭게 발생한 채권이 포함되어 있지 않은지 등에 관하여 살펴보지 아니한 채 피고의 회생담보권을 그대로 인정하여 위와 같이 판단하였다"

**미증명** (court_undetermined): 회생담보권 조사확정재판의 결과와 회생절차개시결정 뒤 새로 생긴 채권이 배당금에 포함되었는지를 심리하지 않았다는 이유로 파기환송하였다. 개시결정으로 확정된 점만 증명된다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s16] 원문: "윤일문화에 대하여 2012. 12. 28. 서울중앙지방법원 2012회합238호로 회생절차개시결정이 내려졌다" -/
  f1 : w.event .reorganization = some 20121228
  /-- [s13] 원문: "채권최고액 3억 원의 근저당권" -/
  f2 : w.maxAmount = some 300000000
  /-- [s13] 원문: "채권최고액 3억 원의 근저당권" -/
  f3 : w.kind = some .keun

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ¬ w.reorgKeepsOpen → Fixes w .reorganization := by
  exact fun hn => ⟨Or.inl ⟨_, hf.f1⟩, hn⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    event := fun c => if c = .reorganization then some 20121228 else none
    maxAmount := some 300000000
    kind := some .keun }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Mortgage.Cases.C2018Da286994
