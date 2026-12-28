import VerifiedJudgeKr.Civil.ProvisionalCancel.Rules

/-!
# 대법원 1993-07-13 선고 92다33251 (사정변경에의한부동산가압류결정취소)

원문: precedent-kr `민사/대법원/대법원_1993-07-13_92다33251.md` (sha256 `1b8d0d2ed7617b4a…`).
문장 대장: `docs/prov288/ledger/92다33251.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.ProvisionalCancel.Cases.C92Da33251

namespace I1

/-!
## 쟁점 92다33251-1 — 검증용(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 파기환송, 규칙 밖의 이유 등)
[s12] 원문: "과연 참가인이 피신청인에게 변제한 채권이 이 사건 가압류의 피보전권리에 포함되어 있는 것인지의 여부를 가려보았어야 할 것이다"

**미증명** (court_undetermined): 대법원은 참가인이 변제한 채권이 피보전권리에 들어 있는지와 공동보증인의 부담부분을 더 심리하라며 파기환송했다(s12·s18). 피보전권리의 범위에 관한 원심 인정은 증거 없는 인정으로 파기되어 옮기지 않았다. 변제자대위로 피보전권리를 이전받은 보증인이 가압류의 보전이익을 주장할 수 있다는 법리(s15·s16)도 규칙에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s17] 원문: "사정변경에 의한 가압류취소에 관한 법리" -/
  f1 : w.ground = some .changed
  /-- [s9] 원문: "신청인 소유의 이 사건 부동산에 대하여 가압류결정을 한 사실" -/
  f2 : w.measure = some .attachment
  /-- [s9] 원문: "신청인 소유의 이 사건 부동산에 대하여 가압류결정을 한 사실" -/
  f3 : w.form = some .decision
  /-- [s9] 원문: "그 연대보증인인 신청인에 대하여 부산지방법원에 부동산가압류신청을 하자" -/
  f4 : w.applicant = some .debtor

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    ground := some .changed
    measure := some .attachment
    form := some .decision
    applicant := some .debtor }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.ProvisionalCancel.Cases.C92Da33251
