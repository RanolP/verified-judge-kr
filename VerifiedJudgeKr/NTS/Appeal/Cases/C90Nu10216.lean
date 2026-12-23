import VerifiedJudgeKr.NTS.Appeal.Rules

/-!
# 대법원 1991-12-24 선고 90누10216 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1991-12-24_90누10216.md` (sha256 `1da1e05f2a924a8d…`).
문장 대장: `docs/nts55/ledger/90누10216.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Appeal.Cases.C90Nu10216

namespace I1

/-!
## 쟁점 90누10216-1 — hold-out(사후 검증)

법원의 결론: 전심·기간 요건을 갖추어 적법하다(다투어진 요건만 판단한 쟁점은 그 요건을 갖추었다)
[s27] 원문: "원고회사가 전심절차를 거치지 아니하였다고 잘못 인정한 것이거나 조세조송의 전심절차에 대한 법리를 오해한 위법이 있다"

**미증명** (vocab_gap): 법원은 과세처분 전에 한 소득금액변동통지에 대한 심사청구·심판청구를 해석하여 이 사건 과세처분에 대한 전심절차로 보았다. 어느 청구가 '그 처분'에 대한 것인지의 해석과, 처분 전에 제기된 청구가 뒤따른 처분에 대한 전심절차가 된다는 법리(88누11292)는 World 어휘와 규칙에 없다(rules_notes도 규칙 밖이라고 적는다). 청구를 한 것으로 받더라도 Exhausted에 필요한 처분 통지일, 심사결정 통지일, 심판결정에 관한 구절이 판결문에 없다(심사청구일 자체도 없고 1989. 4. 9. 기각, 같은 해 6. 3. 심판청구만 나온다).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "원고회사에 대하여 그 소득금액변동통지를 하고, 이어서 1989. 4. 1. 이 사건 세금의 부과처분을 하였다" -/
  f1 : w.tax = .national
  /-- [s8] 원문: "1989. 4. 1. 이 사건 세금의 부과처분을 하였다" -/
  f2 : w.dispDate = some 19890401

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s26] 원문: "거기에는 필연적으로 뒤따르게 될 과세처분을 예견하여 그 취소를 구하는 취지가 포함되어 있다고 보는 것이 합리적이지" -/
  a1 : (w.claim .review).made = true
  /-- [s24] 원문: "원고회사가 위와 같이 불복하여 한 심판청구는 위 과세처분의 취소를 구한 것이라고 볼 수 있을 것이다" -/
  a2 : (w.claim .tribunal).made = true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    dispDate := some 19890401
    claim := fun s => match s with
      | .objection => {}
      | _ => { made := true } }

theorem consistent : Findings model ∧ Assessments model := by
  exact ⟨⟨rfl, rfl⟩, ⟨rfl, rfl⟩⟩

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Appeal.Cases.C90Nu10216
