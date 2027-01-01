import VerifiedJudgeKr.NTS.SecondaryLiability.Rules

/-!
# 대법원 1989-02-14 선고 88누1653 (납세의무자지정처분취소)

원문: precedent-kr `세무/대법원/대법원_1989-02-14_88누1653.md` (sha256 `5d8ebfa90e64c7f2…`).
문장 대장: `docs/nts39/ledger/88누1653.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.SecondaryLiability.Cases.C88Nu1653

namespace I1

/-!
## 쟁점 88누1653-1 — hold-out(사후 검증)

법원의 결론: 제2차 납세의무를 지지 않는다
[s15] 원문: "국세기본법 제41조 소정의 사업양수인으로 볼 수 없다고 판단한 것도 옳고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "전세여객자동차운송사업면허권(면허대수 21대)과 노후차 8대를 대금 370,000,000원에 양도받음에 있어 같은 소외회사의 채무 가운데 같은 회사에 의하여 확인된 제세공과금과 근로자의 인건비를 원고가 위 대금의 범위 내에서 직접 지급하되 나머지 채무는 같은 소외회사가 그대로 책임지기로 하였고 같은 소외회사의 운전기사, 안내원, 사무원 등 도합 46명의 종업원 가운데 운전기사 5명과 안내원 1명만을 원고가 신규채용의 형식으로 인수했을 뿐인 사실" -/
  f1 : w.takenOnly = some [.license, .vehicle, .someDebts, .staff]

theorem holding (w : World) (hf : Findings w) : ¬ Liable41 w := by
  exact not_liable41_of_part_only w ⟨_, hf.f1, by decide, by decide, by decide⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    takenOnly := some [.license, .vehicle, .someDebts, .staff] }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.SecondaryLiability.Cases.C88Nu1653
