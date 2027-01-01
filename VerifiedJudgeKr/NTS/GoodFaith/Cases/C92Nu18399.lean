import VerifiedJudgeKr.NTS.GoodFaith.Rules

/-!
# 대법원 1993-05-11 선고 92누18399 (양도소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1993-05-11_92누18399.md` (sha256 `22312137763921db…`).
문장 대장: `docs/nts15/ledger/92누18399.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.GoodFaith.Cases.C92Nu18399

namespace I1

/-!
## 쟁점 92누18399-1 — hold-out(사후 검증)

법원의 결론: 원칙 위반이 아니다
[s10] 원문: "조세법률주의 또는 법률불소급의 원칙에 위배된다고 할 수 없다는 이유로 이를 배척하였는바"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "원고에게 이 사건 양도소득세와 방위세를 부과한" -/
  f1 : w.tax = some .transferGain
  /-- [s10] 원문: "원고가 1987.7.23.과 같은해 8. 23. 이 사건 각 토지에 대한 자신의 소유지분을 양도한" -/
  f2 : ∀ c : Date, w.eventDate = some c → 19870723 ≤ c ∧ c ≤ 19870823
  /-- [s10] 원문: "1981.1.1. 부터 시행되어" -/
  f3 : w.effectiveFrom = some 19810101
  /-- [s10] 원문: "1989.8.1. 대통령령 제12767호로 폐지된 것" -/
  f4 : w.repealedOn = some 19890801

theorem holding (w : World) (hf : Findings w) : ¬ RetroBreach w ∧ ¬ RepealedRuleBreach w := by
  refine ⟨no_retro_of_order w (fun c e hc he => ?_), no_repealed_of_dates w 19890801 hf.f4 (fun c hc => ?_)⟩
  · simp [completion, hf.f1, Tax.kind] at hc
    rw [hf.f3] at he
    cases he
    exact Nat.le_trans (by decide) (hf.f2 c hc).1
  · simp [completion, hf.f1, Tax.kind] at hc
    exact Nat.lt_of_le_of_lt (hf.f2 c hc).2 (by decide)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    tax := some .transferGain
    eventDate := some 19870723
    effectiveFrom := some 19810101
    repealedOn := some 19890801 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.GoodFaith.Cases.C92Nu18399
