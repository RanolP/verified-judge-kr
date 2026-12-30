import VerifiedJudgeKr.Civil.ProvisionalCancel.Rules

/-!
# 서울민사지방법원 1994-02-17 선고 93카단60050 (가압류결정취소신청사건)

원문: precedent-kr `민사/하급심/서울민사지방법원_1994-02-17_93카단60050.md` (sha256 `840bf8095fca13b4…`).
문장 대장: `docs/prov288/ledger/93카단60050.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.ProvisionalCancel.Cases.C93KaDan60050

namespace I1

/-!
## 쟁점 93카단60050-1 — 검증용(사후 검증)

법원의 결론: 신청인이 든 취소사유가 있다
[s12] 원문: "위 가압류결정의 취소를 구하는 신청인의 신청을 받아들여"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "피신청인은 당원이 정한 제소기간 내에 본안소송을 제기하지 아니한 것으로 봄이 상당하고" -/
  f1 : w.ground = some .order
  /-- [s10] 원문: "위 제소명령은 1993.6.25. 피신청인에게 송달되었으며" -/
  f2 : w.orderServed = some 19930625
  /-- [s10] 원문: "제소기간은 위 송달일로부터 7일이다" -/
  f3 : w.orderDays = some 7
  /-- [s10] 원문: "피신청인이 1993.6.30. 신청인을 상대로 하여 위 가압류사건의 본안소송으로" -/
  f4 : w.suitOn = some 19930630
  /-- [s10] 원문: "변론기일에 2회 불출석하여 1993.10.8.에 소취하간주되었다" -/
  f5 : w.suitState = some .deemedWithdrawn
  /-- [m1] 원문: "민사소송법 제705조" -/
  f6 : w.citedAct = some .procedure
  /-- [s10] 원문: "1993.10.8.에 소취하간주되었다" -/
  f7 : w.asOf = some 19931008

theorem holding (w : World) (hf : Findings w) : CancelGround w := by
  simp only [CancelGround, hf.f1]
  exact Or.inr ⟨hf.f6, Or.inr (Or.inl ⟨_, hf.f7, by simp only [PastOrder, hf.f2, hf.f3]; decide⟩),
    Or.inl (by simp [NoLiveSuit, hf.f5])⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    ground := some .order
    orderServed := some 19930625
    orderDays := some 7
    suitOn := some 19930630
    suitState := some .deemedWithdrawn
    citedAct := some .procedure
    asOf := some 19931008 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.ProvisionalCancel.Cases.C93KaDan60050
