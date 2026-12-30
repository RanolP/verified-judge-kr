import VerifiedJudgeKr.Admin.DevCharge.Rules

/-!
# 부산지방법원 2005-04-28 선고 2004구합2920 (주택건설사업계획승인조건상채무부존재확인)

원문: precedent-kr `일반행정/하급심/부산지방법원_2005-04-28_2004구합2920.md` (sha256 `ba11ea11e448c2f1…`).
문장 대장: `docs/devcharge5/ledger/2004구합2920.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.DevCharge.Cases.C2004GuHap2920

namespace I1

/-!
## 쟁점 2004구합2920-1 — 검증용(사후 검증)

법원의 결론: 그 쟁점의 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s25] 원문: "이 사건 소는 더 나아가 살필 것 없이 부적법하다"

**미증명** (court_undetermined): 확인의 이익이 없다고 소를 각하했다. 다툰 것도 학교용지부담금 부과가 아니라 주택건설사업계획 승인조건(학교용지 확보)에 따른 채무였고, 분양받은 사람에게 부과할 수 있는지는 판단하지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "1996. 12. 31. 피고로부터 부산 북구 구포동 882 외 19필지" -/
  f1 : w.schoolApproval = some 19961231
  /-- [s11] 원문: "세대수(13개동 1,176세대)" -/
  f2 : w.households = some 1176

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    schoolApproval := some 19961231
    households := some 1176 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.DevCharge.Cases.C2004GuHap2920
