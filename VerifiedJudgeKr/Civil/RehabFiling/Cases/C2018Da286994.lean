import VerifiedJudgeKr.Civil.RehabFiling.Rules

/-!
# 대법원 2021-01-28 선고 2018다286994 (부당이득금)

원문: precedent-kr `민사/대법원/대법원_2021-01-28_2018다286994.md` (sha256 `48df56d002bde6e7…`).
문장 대장: `docs/rehab152/ledger/2018다286994.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.RehabFiling.Cases.C2018Da286994

namespace I1

/-!
## 쟁점 2018다286994-1 — 검증용(사후 검증)

법원의 결론: 이 쟁점의 결론을 내지 않았다
[s33] 원문: "그 재판 결과에 따라 정해져야 하고"

**미증명** (court_undetermined): 이 판결은 조사확정재판이 적법한지 판단하지 않았다. 회생담보권의 존부와 범위는 계속 중인 조사확정재판의 결과에 따라 정해져야 한다고 하고, 이를 살피지 않은 원심을 파기환송했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "채무자 회생 및 파산에 관한 법률" -/
  f1 : w.act = .drba
  /-- [s16] 원문: "2012. 12. 28. 서울중앙지방법원 2012회합238호로 회생절차개시결정이 내려졌다" -/
  f2 : w.commence = some 20121228
  /-- [s18] 원문: "서울중앙지방법원은 2013. 6. 4. 윤일문화의 회생계획을 인가하는 결정을 하였는데" -/
  f3 : w.confirmed = some true
  /-- [s17] 원문: "윤일문화의 관리인이 이의하자" -/
  f4 : w.objected = some true
  /-- [s17] 원문: "회생담보권 조사확정재판을 신청하여 그 절차가 진행되었다" -/
  f5 : w.route = some .determination

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := .drba
    commence := some 20121228
    confirmed := some true
    objected := some true
    route := some .determination }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.RehabFiling.Cases.C2018Da286994
