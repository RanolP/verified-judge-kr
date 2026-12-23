import VerifiedJudgeKr.NTS.Limitation.Rules

/-!
# 대법원 2006-08-24 선고 2004두3625 (상속세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2006-08-24_2004두3625.md` (sha256 `c582b3c2bb9b9449…`).
문장 대장: `docs/nts26/ledger/2004두3625.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Limitation.Cases.C2004Du3625

namespace I1

/-!
## 쟁점 2004두3625-1 — 보정용

법원의 결론: 부과제척기간 안의 처분이다(쟁송 특례에 따른 처분 포함)
[s12] 원문: "위와 같은 원심의 사실인정과 판단은 정당한 것으로 수긍이 가고"

**미증명** (no_facts): 기산일을 정할 상속세 신고기한의 날짜를 말하는 구절이 없다. 판결문에는 상속개시일(1993. 11. 13.)과 소외 1의 신고일(1994. 5. 12.)만 있고, 신고기한이 언제인지, 그 신고가 기한 안이었는지는 적혀 있지 않다(신고기한을 상속개시일에서 계산하는 규칙은 Rules에 없다). '부과권 제척기간 내인 2002. 3. 11.'은 결론 자체여서 전제로 받지 않았다. 처분의 본세·가산세 구분(levy)도 이 쟁점에 관해 특정되어 있지 않다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "2002. 3. 11. 원고에게 제4차 경정처분을 한 사실" -/
  f1 : w.assessed = 20020311
  /-- [s8] 원문: "피고는 원고를 비롯한 상속인들에게 이 사건 상속세 부과처분을 하면서" -/
  f2 : w.tax = .inheritance
  /-- [s8] 원문: "원고를 비롯한 상속인들에게 이 사건 상속세 부과처분을 하면서" -/
  f3 : w.liable = .taxpayer

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    tax := .inheritance
    assessed := 20020311 }

theorem consistent : Findings model := by
  exact ⟨rfl, rfl, rfl⟩

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Limitation.Cases.C2004Du3625
