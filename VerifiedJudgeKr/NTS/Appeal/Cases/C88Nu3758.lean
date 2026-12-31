import VerifiedJudgeKr.NTS.Appeal.Rules

/-!
# 대법원 1988-09-27 선고 88누3758 (양도소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1988-09-27_88누3758.md` (sha256 `018aae935642c724…`).
문장 대장: `docs/nts55/ledger/88누3758.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Appeal.Cases.C88Nu3758

namespace I1

/-!
## 쟁점 88누3758-1 — hold-out(사후 검증)

법원의 결론: 전심·기간 요건을 갖추어 적법하다(다투어진 요건만 판단한 쟁점은 그 요건을 갖추었다)
[s15] 원문: "그 결정을 심사청구에 대한 기각결정으로 보아 어차피 이사건 행정소송이 그 전심절차를 적법히 거쳤다고 판단한 것은 정당하고"

이 판결이 스스로 세운 법리로 증명함: evidence_dismissal
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "원고의 심사청구에 대하여 국세청장이" -/
  f1 : w.tax = .national
  /-- [s15] 원문: "원고의 심사청구에 대하여 국세청장이" -/
  f2 : (w.claim .review).made = true
  /-- [s15] 원문: "그 심사청구를 각하한 결정을 한 것" -/
  f3 : ∃ d, (w.claim .review).decided = some d
  /-- [s15] 원문: "이 사건 비과세농지에 관한 판시 서류 등의 보정을 명하고 이에 응하지 아니하였다 하여 그 심사청구를 각하한 결정을 한 것" -/
  f4 : (w.claim .review).dismissed = some .evidenceUnsubmitted

theorem holding (w : World) (hf : Findings w) : TreatedAsRejected w .review := by
  exact ⟨hf.f1, hf.f2, hf.f4⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    claim := fun s => match s with
      | .review => { made := true, decided := some 19860101, dismissed := some .evidenceUnsubmitted }
      | _ => {} }

theorem consistent : Findings model := by
  exact ⟨rfl, rfl, ⟨_, rfl⟩, rfl⟩

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Appeal.Cases.C88Nu3758
