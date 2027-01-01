import VerifiedJudgeKr.PIT.OneHouse.Rules

/-!
# 대법원 1999-12-10 선고 98두3051 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1999-12-10_98두3051.md` (sha256 `d5fc510eda5887bf…`).
문장 대장: `docs/pit_onehouse/ledger/98두3051.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.OneHouse.Cases.C98Du3051

namespace I1

/-!
## 쟁점 98두3051-1 — 옛 hold-out(사후 검증)

법원의 결론: 1세대1주택으로 비과세한다
[s10] 원문: "위 양도로 인한 소득은 1세대 1주택 및 그 부수토지의 양도로서 비과세대상에 해당한다고 판단한 것은 정당하고"

이 판결이 스스로 세운 법리로 증명함: member_right_before_plan
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 소득세법(1994. 12. 22. 법률 제4803호로 전문 개정되기 전의 것) 제5조 제6호 (자)목" -/
  f1 : w.lawBefore = some 4803
  /-- [m1] 원문: "구 소득세법시행령(1994. 12. 31. 대통령령 제14467호로 전문 개정되기 전의 것) 제15조 제1항" -/
  f2 : w.decreeBefore = some 14467
  /-- [s10] 원문: "원고가 1988. 9. 30.경 이 사건 토지 및 주택을 취득한 후" -/
  f3 : w.acquired = some 19880930
  /-- [s10] 원문: "1995. 2. 10.경 이 사건 토지와 함께 장차 건축시설을 분양받을 수 있는 조합원으로서의 지위를 관리처분계획의 인가 이전에 양도하여" -/
  f4 : w.transfer = some 19950210
  /-- [s10] 원문: "장차 건축시설을 분양받을 수 있는 조합원으로서의 지위를 관리처분계획의 인가 이전에 양도하여" -/
  f5 : w.subject = .memberRight
  /-- [s8] 원문: "양도할 당시 원고는 국내에 다른 주택을 소유하지 아니한 사실" -/
  f6 : w.others = []

theorem holding (w : World) (hf : Findings w) : OneHouse w := by
  refine ⟨by simp [SubjectOk, hf.f5], single_of_alone w (alone_of_nil w hf.f6), 19950210, ?_, ?_⟩
  · exact Or.inl ⟨hf.f4, Or.inr (by simp [Off, hf.f2, hf.f4])⟩
  · simp [PeriodBy, On, Off, HoldBy, plusYears, hf.f2, hf.f3, hf.f4]
    exact Or.inr ⟨19880930, Or.inl rfl, by decide⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 4803
    decreeBefore := some 14467
    acquired := some 19880930
    transfer := some 19950210
    subject := .memberRight }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.OneHouse.Cases.C98Du3051
