import VerifiedJudgeKr.NTS.Limitation.Rules

/-!
# 대법원 2001-09-14 선고 2000두406 (증여세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2001-09-14_2000두406.md` (sha256 `9a60fade5adea2ae…`).
문장 대장: `docs/nts26/ledger/2000두406.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Limitation.Cases.C2000Du406

namespace I1

/-!
## 쟁점 2000두406-1 — 보정용

법원의 결론: 부과제척기간 안의 처분이다(쟁송 특례에 따른 처분 포함)
[s13] 원문: "같은 취지의 원심판결은 정당하고"

**미증명** (no_facts): 기간 안의 처분(Within w)을 끌어낼 날짜가 판결문에 없다. 증여세 신고기한(기산일)과 이 사건 처분일을 말하는 구절이 없고, 원고의 부동산 취득일 1990. 10. 24.만 있다. 신고서를 제출하지 않았다는 인정사실 구절도 없다(제2주장 부분은 10년 단서 규정과 부칙의 내용, 소급입법이 아니라는 법리만 말한다). 증여세라는 점만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s17] 원문: "증여세 과세표준과 세액의 계산명세서도 첨부한 사실" -/
  f1 : w.tax = .gift

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : IG w := by
  exact Or.inr hf.f1

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    tax := .gift }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Limitation.Cases.C2000Du406
