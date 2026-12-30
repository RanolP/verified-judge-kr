import VerifiedJudgeKr.Civil.RehabFiling.Rules

/-!
# 대법원 2013-05-24 선고 2012다31789 (구상금)

원문: precedent-kr `민사/대법원/대법원_2013-05-24_2012다31789.md` (sha256 `b5245c9c3f0ca790…`).
문장 대장: `docs/rehab152/ledger/2012다31789.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.RehabFiling.Cases.C2012Da31789

namespace I1

/-!
## 쟁점 2012다31789-1 — 보정용

법원의 결론: 채권 확정 절차(소·수계)가 부적법하거나 이익이 없다
[s13] 원문: "이 사건 소는 부적법하게 되었다고 할 것이다"

**미증명** (no_facts): 기간 안의 수계신청이 아니라는 것(¬ InWindow)까지는 나온다. 그러나 Rules의 RouteBase는 2025다215725 법리의 치유(Cured)를 인정하므로, 상대방(원고)이 수계신청에 이의하지 않았는지(opponentRelied), 실권이 가혹한지(harsh)를 부정하는 구절이 있어야 하는데 판결문은 이를 말하지 않는다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (9개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "채무자 회생 및 파산에 관한 법률" -/
  f1 : w.act = .drba
  /-- [s12] 원문: "2009. 7. 23. 10:00에 피고이던 채무자 주식회사 대우로지스틱스에 대하여 회생절차 개시결정이 내려진 사실" -/
  f2 : w.commence = some 20090723
  /-- [s12] 원문: "원고는 2009. 6. 17. 이 사건 소를 제기하였고, 2009. 7. 23. 10:00에 피고이던 채무자 주식회사 대우로지스틱스에 대하여 회생절차 개시결정이 내려진 사실, 원고는 회생채권 신고기간 내인 2009. 9. 4. 회생법원에 이 사건 소로써 구하는 채권을 회생채권으로 신고한 사실" -/
  f3 : w.suitPending = some true
  /-- [s12] 원문: "회생채권 신고기간 내인 2009. 9. 4." -/
  f4 : w.filedOn = some 20090904
  /-- [s12] 원문: "회생채권 신고기간 내인 2009. 9. 4." -/
  f5 : w.filedInPeriod = some true
  /-- [s12] 원문: "채권조사기간 내에 위 회생채권에 대하여 이의를 한 사실" -/
  f6 : w.objected = some true
  /-- [s12] 원문: "그 채권조사기간의 말일은 2009. 10. 16.인 사실" -/
  f7 : w.examEnd = some 20091016
  /-- [s12] 원문: "소송절차 수계신청서를 이 사건 제1심법원에 제출한 사실" -/
  f8 : w.route = some .takeover
  /-- [s12] 원문: "2009. 8. 26. 소송절차 수계신청서를 이 사건 제1심법원에 제출한 사실" -/
  f9 : w.routeOn = some 20090826

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ¬ InWindow w := by
  simp only [InWindow, hf.f7, hf.f9, Before, WithinMonth]
  rintro ⟨h | ⟨h, _⟩, _⟩ <;> revert h <;> decide

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := .drba
    commence := some 20090723
    suitPending := some true
    filedOn := some 20090904
    filedInPeriod := some true
    objected := some true
    examEnd := some 20091016
    route := some .takeover
    routeOn := some 20090826 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.RehabFiling.Cases.C2012Da31789
