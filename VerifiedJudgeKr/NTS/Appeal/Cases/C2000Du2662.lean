import VerifiedJudgeKr.NTS.Appeal.Rules

/-!
# 대법원 2001-09-18 선고 2000두2662 (취득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2001-09-18_2000두2662.md` (sha256 `e5e0ace9c2453eb8…`).
문장 대장: `docs/nts55/ledger/2000두2662.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Appeal.Cases.C2000Du2662

namespace I1

/-!
## 쟁점 2000두2662-1 — 보정용

법원의 결론: 전심·기간 요건을 갖추어 적법하다(다투어진 요건만 판단한 쟁점은 그 요건을 갖추었다)
[s10] 원문: "이 사건 소는 적법한 것이라고 하여야 할 것이다"

이 판결이 스스로 세운 법리로 증명함: local_optional, objection_only
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s6] 원문: "이 사건 취득세 및 농어촌특별세 부과처분" -/
  f1 : w.tax = .localTax
  /-- [s6] 원문: "같은 해 5월 6일 이의신청을 하여" -/
  f2 : (w.claim .objection).made = true
  /-- [s6] 원문: "같은 해 5월 6일 이의신청을 하여" -/
  f3 : (w.claim .objection).filed = some 19980506
  /-- [s6] 원문: "같은 해 7월 4일 이의신청에 대한 결정의 통지를 받은 뒤" -/
  f4 : (w.claim .objection).notice = some 19980704
  /-- [s6] 원문: "같은 해 8월 25일 이 사건 소를 제기하였고" -/
  f5 : w.suitFiled = some 19980825
  /-- [판결문 전체] 해당 표기가 없다. -/
  f6 : w.suitAmended = none

theorem holding (w : World) (hf : Findings w) : Lawful w := by
  have ho : Optional w := ⟨hf.f1, 19980825, hf.f5, by decide, by decide⟩
  refine lawful_intro w (exhaustOk_of_optional w ho) (Or.inr ⟨ho, 19980825, .filed _ hf.f6 hf.f5, ?_⟩)
  exact .decision .objection 19980704 19980506 hf.f2 (fun h => nomatch h) (noticed_self w hf.f4)
    (hsaWithin_of_le w _ _ (by decide)) hf.f3 (by decide)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    tax := .localTax
    claim := fun s => match s with
      | .objection => { made := true, filed := some 19980506, notice := some 19980704 }
      | _ => {}
    suitFiled := some 19980825 }

theorem consistent : Findings model := by
  exact ⟨rfl, rfl, rfl, rfl, rfl, rfl⟩

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Appeal.Cases.C2000Du2662
