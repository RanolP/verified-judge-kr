import VerifiedJudgeKr.NTS.Appeal.Rules

/-!
# 대법원 1990-10-23 선고 90누5108 (증여세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1990-10-23_90누5108.md` (sha256 `208b76b3ad336bed…`).
문장 대장: `docs/nts55/ledger/90누5108.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Appeal.Cases.C90Nu5108

namespace I1

/-!
## 쟁점 90누5108-1 — hold-out(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s9] 원문: "원심은 심리를 다하지 못하였다는 비난을 면할 수 없고"

**미증명** (court_undetermined): 대법원은 심사결정 통지 수령일(원심 인정 1988.12.16.)을 소장 기재만으로 인정한 것이 심리미진이라고 하여 파기환송했을 뿐, 심판청구가 청구기간을 지켰는지와 소의 적법 여부를 스스로 정하지 않았다. 통지 수령일이 인정사실로 남지 않아 ClaimTimely w .tribunal도 ClaimLate w .tribunal도 끌어낼 수 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s7] 원문: "국세청장으로부터 이를 기각한다는 결정의 통지를 받고" -/
  f1 : w.tax = .national
  /-- [s7] 원문: "원고가 이 사건 과세처분에 대한 심사청구를 하여" -/
  f2 : (w.claim .review).made = true
  /-- [s7] 원문: "1989.2.15.에야 이에 대하여 국세심판소에 심판청구를 한 사실" -/
  f3 : (w.claim .tribunal).made = true
  /-- [s7] 원문: "1989.2.15.에야 이에 대하여 국세심판소에 심판청구를 한 사실" -/
  f4 : (w.claim .tribunal).filed = some 19890215

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    claim := fun s => match s with
      | .review => { made := true }
      | .tribunal => { made := true, filed := some 19890215 }
      | _ => {} }

theorem consistent : Findings model := by
  exact ⟨rfl, rfl, rfl, rfl⟩

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Appeal.Cases.C90Nu5108
