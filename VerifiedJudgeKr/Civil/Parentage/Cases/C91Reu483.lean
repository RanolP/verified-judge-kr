import VerifiedJudgeKr.Civil.Parentage.Rules

/-!
# 서울고등법원 1991-07-23 선고 91르483 (인지및부양료청구사건)

원문: precedent-kr `가사/하급심/서울고등법원_1991-07-23_91르483.md` (sha256 `4ed1fe1efe3462c8…`).
문장 대장: `docs/parent847/ledger/91르483.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Parentage.Cases.C91Reu483

namespace I1

/-!
## 쟁점 91르483-1 — hold-out(사후 검증)

법원의 결론: 그 소(청구)는 허용되지 않는다
[s43] 원문: "이 사건 인지청구부분은 부적법하여 이를 각하하고"

**미증명** (rule_conflict): 법원은 확정된 친생자관계부존재확인 심판으로는 친생추정이 번복되지 않는다며 인지청구를 각하했다. 규칙은 이 판결을 파기한 91므566에 따라 그 심판이 확정되면 추정의 효력이 사라진다고 보므로 반대 결론이 나온다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s43] 원문: "청구인들의 이 사건 인지청구부분" -/
  f1 : w.suit = some .recognition
  /-- [s21] 원문: "1이 1972.4.24." -/
  f2 : w.marriedOn = some 19720424
  /-- [s22] 원문: "그 혼인중에 동거하면서 청구인들을 각 포태하여" -/
  f3 : w.conception = some .inMarriage
  /-- [s22] 원문: "그 혼인중에 동거하면서 청구인들을 각 포태하여" -/
  f4 : w.living = some .together
  /-- [s34] 원문: "사이에 친생자관계가 존재하지 아니함을 확인한다는 내용의 심판을 선고받고, 위 심판은 1989.5.21.경 확정된 사실은 인정할 수 있으나" -/
  f5 : w.broken = some true

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Presumed w ∧ OpenAction w := by
  exact ⟨presumed_of w hf.f3 (Or.inl hf.f4), Or.inr hf.f1, Or.inr (Or.inr (Or.inr (Or.inl hf.f5)))⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    suit := some .recognition
    marriedOn := some 19720424
    conception := some .inMarriage
    living := some .together
    broken := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Parentage.Cases.C91Reu483
