import VerifiedJudgeKr.NTS.GoodFaith.Rules

/-!
# 대법원 1996-01-23 선고 95누13746 (재산세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1996-01-23_95누13746.md` (sha256 `601a27d4e67e4045…`).
문장 대장: `docs/nts15/ledger/95누13746.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.GoodFaith.Cases.C95Nu13746

namespace I1

/-!
## 쟁점 95누13746-1 — hold-out(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s25] 원문: "심리·판단하였어야 할 것임에도"

**미증명** (court_undetermined): 보건사회부장관의 비과세 공고를 과세관청의 견해표명으로 볼 수 있는지와 교육세 포함 여부를 더 심리하라며 파기환송했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "1986. 10. 20. "의료취약지 병원설립운영자 신청공고"를 같은 달 29. 서울신문에 게재하여" -/
  f1 : w.reliedActs = [.announcement]

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    reliedActs := [.announcement] }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.GoodFaith.Cases.C95Nu13746
