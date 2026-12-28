import VerifiedJudgeKr.Civil.RehabFiling.Rules

/-!
# 대법원 2025-09-04 선고 2025다211196 (구상금)

원문: precedent-kr `민사/대법원/대법원_2025-09-04_2025다211196.md` (sha256 `e75a7db7a26a13df…`).
문장 대장: `docs/rehab152/ledger/2025다211196.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.RehabFiling.Cases.C2025Da211196

namespace I1

/-!
## 쟁점 2025다211196-1 — 검증용(사후 검증)

법원의 결론: 채권 확정 절차(소·수계)가 부적법하거나 이익이 없다
[s25] 원문: "특별조사기일 이전에 미리 한 이 사건 소송수계신청은 부적법하다"

**미증명** (no_facts): 기간 안의 수계신청이 아니라는 것(¬ InWindow)까지는 나온다. 신청 때 이의채권이 되지 않았다는 사실은 objected로 옮길 수 없고(some false는 이의 없이 확정되었다는 뜻이다), 치유(Cured)를 부정할 구절(상대방의 태도, 가혹함)이 판결문에 없어 RouteBase 전체를 부정하지 못한다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (8개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "채무자 회생 및 파산에 관한 법률" -/
  f1 : w.act = .drba
  /-- [s17] 원문: "2024. 9. 5. 서울회생법원 2024회합100110호로 피고 주식회사 ◇◇◇에 대하여 회생절차개시결정이 이루어진 사실" -/
  f2 : w.commence = some 20240905
  /-- [s17] 원문: "① 원고는 피고 주식회사 ◇◇◇을 상대로 구상금의 지급을 구하고 있는 사실, ② 원심 변론종결 전인 2024. 9. 5. 서울회생법원 2024회합100110호로 피고 주식회사 ◇◇◇에 대하여 회생절차개시결정이 이루어진 사실" -/
  f3 : w.suitPending = some true
  /-- [s24] 원문: "신고기간을 2024. 9. 27.부터 2024. 10. 10.까지로 정하고" -/
  f4 : w.filingEnd = some 20241010
  /-- [s24] 원문: "최초의 신고기간 내에 이 사건 소로 구하는 구상금 채권을 회생채권으로 신고하지 않은 사실" -/
  f5 : w.filedInPeriod = some false
  /-- [s24] 원문: "특별조사기일을 2025. 8. 19.로 정한 사실" -/
  f6 : w.examEnd = some 20250819
  /-- [s23] 원문: "이 사건 소송수계신청을 하였다" -/
  f7 : w.route = some .takeover
  /-- [s23] 원문: "2025. 5. 30. 이 법원에 이 사건 소송수계신청을 하였다" -/
  f8 : w.routeOn = some 20250530

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ¬ InWindow w := by
  simp only [InWindow, hf.f6, hf.f8, Before, WithinMonth]
  rintro ⟨h | ⟨h, _⟩, _⟩ <;> revert h <;> decide

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := .drba
    commence := some 20240905
    suitPending := some true
    filingEnd := some 20241010
    filedInPeriod := some false
    examEnd := some 20250819
    route := some .takeover
    routeOn := some 20250530 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.RehabFiling.Cases.C2025Da211196
