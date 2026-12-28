import VerifiedJudgeKr.Civil.RehabFiling.Rules

/-!
# 대법원 2015-10-15 선고 2015다1826 (어음금·부당이득금반환)

원문: precedent-kr `민사/대법원/대법원_2015-10-15_2015다1826_1833.md` (sha256 `adb4356db9c9f438…`).
문장 대장: `docs/rehab152/ledger/2015다1826.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.RehabFiling.Cases.C2015Da1826

namespace I1

/-!
## 쟁점 2015다1826-1 — 검증용(사후 검증)

법원의 결론: 채권 확정 절차(소·수계)가 부적법하거나 이익이 없다
[s22] 원문: "특별조사기일 이전에 미리 한 이 사건 소송수계신청은 부적법하다고 할 것이다"

**미증명** (no_facts): 기간 안의 수계신청이 아니라는 것(¬ InWindow)까지는 나온다. 신청할 때 이의채권이 되지 않았다는 것은 objected로 옮길 수 없고(some false는 이의 없이 확정되었다는 뜻이다), 치유(Cured)를 부정할 구절(상대방의 태도, 가혹함)이 판결문에 없어 RouteBase 전체를 부정하지 못한다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (10개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "채무자 회생 및 파산에 관한 법률" -/
  f1 : w.act = .drba
  /-- [s12] 원문: "2014. 8. 28. 대전지방법원 2004회합5009호로 피고에 대하여 회생절차 개시결정" -/
  f2 : w.commence = some 20140828
  /-- [s12] 원문: "② 원심의 변론종결 전인 2014. 8. 28. 대전지방법원 2004회합5009호로 피고에 대하여 회생절차 개시결정" -/
  f3 : w.suitPending = some true
  /-- [s21] 원문: "신고기간을 2014. 9. 18.부터 2014. 10. 10.까지로 정한 사실" -/
  f4 : w.filingEnd = some 20141010
  /-- [s21] 원문: "2015. 1. 20. 이 사건 본소로써 구하는 채권을 회생채권으로 하여 추후보완 신고를 한 사실" -/
  f5 : w.filedOn = some 20150120
  /-- [s20] 원문: "이 사건 소송수계신청을 하였다" -/
  f6 : w.route = some .takeover
  /-- [s20] 원문: "2015. 2. 17. 이 법원에 이 사건 소송수계신청을 하였다" -/
  f7 : w.routeOn = some 20150217
  /-- [s21] 원문: "이 사건 소송수계신청을 할 때까지 추후보완 신고된 원고의 위 채권을 조사하기 위한 특별조사기일이 열리지 아니한 사실" -/
  f8 : w.routeInWindow = some false
  /-- [s21] 원문: "이 사건 소송수계신청을 할 때까지 추후보완 신고된 원고의 위 채권을 조사하기 위한 특별조사기일이 열리지 아니한 사실" -/
  f9 : w.routeBeforeExam = some true
  /-- [판결문 전체] 해당 표기가 없다. -/
  f10 : w.examEnd = none

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ¬ InWindow w := by
  simp [InWindow, hf.f8, hf.f10]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := .drba
    commence := some 20140828
    suitPending := some true
    filingEnd := some 20141010
    filedOn := some 20150120
    route := some .takeover
    routeOn := some 20150217
    routeInWindow := some false
    routeBeforeExam := some true
    examEnd := none }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.RehabFiling.Cases.C2015Da1826
