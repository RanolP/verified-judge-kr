import VerifiedJudgeKr.Admin.DevCharge.Rules

/-!
# 대법원 2016-01-28 선고 2013두2938 (개발부담금환급거부취소)

원문: precedent-kr `일반행정/대법원/대법원_2016-01-28_2013두2938.md` (sha256 `4d41554ef7cd5dbf…`).
문장 대장: `docs/devcharge5/ledger/2013두2938.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.DevCharge.Cases.C2013Du2938

namespace I1

/-!
## 쟁점 2013두2938-1 — 검증용(사후 검증)

법원의 결론: 그 쟁점의 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s25] 원문: "이 사건 부과처분 후에 납부된 학교용지부담금에 해당하는 개발부담금의 환급을 거절한 부분은 항고소송의 대상이 되는 행정처분에 해당한다"

**미증명** (court_undetermined): 법원이 판단한 것은 환급 거부행위가 항고소송의 대상인 처분인가(신청권)이고, 소를 각하한 원심을 파기했을 뿐 이 비용을 공제할지는 본안으로 남겼다. 부과처분 후 납부한 학교용지부담금을 마땅히 공제받아야 할 개발비용이라고 말한 구절(s23)은 신청권을 인정하는 이유로 든 일반적 설명이다. 신청권과 부과처분 후 납부한 부담금의 처리는 규칙에도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "추가로 학교용지부담금 185,292,000원을 납부한" -/
  f1 : w.costKind = some .levy
  /-- [s10] 원문: "추가로 학교용지부담금 185,292,000원을 납부한" -/
  f2 : w.spent = some true
  /-- [s10] 원문: "원고가 피고로부터 학교용지부담금 납부고지를 받고 2009. 12. 27.부터" -/
  f3 : w.demanded = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    costKind := some .levy
    spent := some true
    demanded := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.DevCharge.Cases.C2013Du2938
