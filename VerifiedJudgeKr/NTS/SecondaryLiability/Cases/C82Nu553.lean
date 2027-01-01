import VerifiedJudgeKr.NTS.SecondaryLiability.Rules

/-!
# 대법원 1983-04-12 선고 82누553 (법인의제2차납세의무자지정처분취소)

원문: precedent-kr `세무/대법원/대법원_1983-04-12_82누553.md` (sha256 `d8ce38a4dc824a9b…`).
문장 대장: `docs/nts39/ledger/82누553.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.SecondaryLiability.Cases.C82Nu553

namespace I1

/-!
## 쟁점 82누553-1 — hold-out(사후 검증)

법원의 결론: 제2차 납세의무를 지지 않는다
[s13] 원문: "원심의 위 인정 판단은 정당하고 거기에 소론의 채증법칙 위반이나, 제2차 납세의무있는 사업양수에 관한 법리를 오해한 위법이 있다고는 할 수 없고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "전기공사업면허에 한정된 것이고 달리 사업장이나 시설, 인원 등을 인수하는 내용이 포함되지 아니한 사실" -/
  f1 : w.takenOnly = some [.license]

theorem holding (w : World) (hf : Findings w) : ¬ Liable41 w := by
  exact not_liable41_of_part_only w ⟨_, hf.f1, by decide, by decide, by decide⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    takenOnly := some [.license] }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.SecondaryLiability.Cases.C82Nu553
