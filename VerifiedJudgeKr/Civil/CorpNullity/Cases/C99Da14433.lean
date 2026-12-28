import VerifiedJudgeKr.Civil.CorpNullity.Rules

/-!
# 대법원 1999-12-10 선고 99다14433 (주식명의개서)

원문: precedent-kr `민사/대법원/대법원_1999-12-10_99다14433.md` (sha256 `2de56d34af590bdb…`).
문장 대장: `docs/corpnull429/ledger/99다14433.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.CorpNullity.Cases.C99Da14433

namespace I1

/-!
## 쟁점 99다14433-1 — 검증용(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s26] 원문: "단지 그 변제기 내에 변제되지 않았다고 하여 이 사건 주식이 원고 회사에 확정적으로 이전되었다고 볼 수는 없다"

**미증명** (court_undetermined): 담보 목적의 양도이므로 정산절차를 마쳐야 확정적으로 이전되고 차용금채무가 변제되었으면 양수인이 권리를 잃는데, 변제충당 여부를 심리하지 않았다고 하여 파기환송했다. 원고들이 명의개서를 구할 수 있는지는 결론이 나지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "피고 회사는 1989. 9. 11. 골프장업 등의 사업을 하는 것을 목적으로 설립된 회사" -/
  f1 : w.baseOn = some 19890911
  /-- [s10] 원문: "모두 기명주식으로서 주권이 발행되지 아니하였다" -/
  f2 : w.certIssued = some false
  /-- [s11] 원문: "합계 11,600주 중에서 10,200주를 양도하는 계약을 체결하였다" -/
  f3 : w.transferMade = some true
  /-- [s11] 원문: "1994. 8. 초순경 원고 회사와 사이에" -/
  f4 : w.era = some .transferAfter

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    baseOn := some 19890911
    certIssued := some false
    transferMade := some true
    era := some .transferAfter }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.CorpNullity.Cases.C99Da14433
