import VerifiedJudgeKr.Crim.FinalJudgment.Rules

/-!
# 대법원 1983-10-25 선고 83도2366 (특정범죄가중처벌등에관한법률위반·방위세법위반)

원문: precedent-kr `형사/대법원/대법원_1983-10-25_83도2366.md` (sha256 `385f85c567270657…`).
문장 대장: `docs/jeop326/ledger/83도2366.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.FinalJudgment.Cases.C83Do2366

namespace I1

/-!
## 쟁점 83도2366-1 — 보정용

법원의 결론: 다툰 면소 사유가 없다(확정판결의 효력이 미치지 않는다 등)
[s9] 원문: "외국판결은 우리나라에서는 기판력이 없다고 할 것이므로 여기에 일사부재리의 원칙이 적용될리 없다"

**미증명** (no_facts): 선행 처분이 있었다는 사실을 법원이 인정한 구절이 없다. s8·s9는 "소론과 같이 … 확정판결을 받았다 하여도"라는 가정이고 s10의 "위 외국판결"도 그것을 가리킨다. 그래서 w.prior = some .foreign를 인정사실로 받지 않고, 그 처분이 있었다고 해도 면소 사유가 아니라는 조건문만 부분 증명했다.
-/

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World)  : w.prior = some .foreign → ¬ FinalBar w := by
  intro h
  exact not_finalBar_of_no_force w (by simp [HasFinalForce, h])

#assert_no_extra_axioms partial_holding

end I1

end VJK.Crim.FinalJudgment.Cases.C83Do2366
