import VerifiedJudgeKr.PIT.OneHouse.Rules

/-!
# 대법원 1996-10-25 선고 95누14039 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1996-10-25_95누14039.md` (sha256 `2992d5020bbce412…`).
문장 대장: `docs/pit_onehouse/ledger/95누14039.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.OneHouse.Cases.C95Nu14039

namespace I1

/-!
## 쟁점 95누14039-1 — 두 번째 hold-out(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s10] 원문: "원심으로서는 위와 같은 비과세 관행이 존재하는지를 심리하여 원고의 이 사건 아파트의 양도가 양도소득세의 비과세대상에 해당하는지 여부를 판단하여야 할 것인데도 이에 나아가지 아니하고"

**미증명** (court_undetermined): 대법원은 취득 당시 원고가 거주자였다고 보고, 양도 당시 비거주자여도 1세대1주택이면 비과세하는 관행이 있는지를 심리하지 않았다는 이유로 파기환송했다. 비과세 여부의 결론을 내지 않았다. 거주자·비거주자 여부와 비과세 관행은 World의 어휘에도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 소득세법(1994. 12. 22. 법률 제4803호로 전문 개정되기 전의 것) 제1조 제1항 제1호, 제5조 제6호 (자)목" -/
  f1 : w.lawBefore = some 4803
  /-- [m1] 원문: "구 소득세법시행령(1994. 12. 31. 대통령령 제14467호로 전문 개정되기 전의 것) 제2조 제1항, 제15조 제1항" -/
  f2 : w.decreeBefore = some 14467
  /-- [s7] 원문: "1994. 1. 5. 이 사건 아파트를 양도한 사실" -/
  f3 : w.transfer = some 19940105
  /-- [s8] 원문: "1984. 6. 29. 대금을 청산하고 이 사건 아파트를 취득한 후로는" -/
  f4 : w.acquired = some 19840629
  /-- [s8] 원문: "원고는 이 사건 아파트를 분양받아 대금을 납입해 오던 도중" -/
  f5 : w.subject = .house ∧ w.apartment = true ∧ w.rebuilt = false

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 4803
    decreeBefore := some 14467
    transfer := some 19940105
    acquired := some 19840629
    apartment := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.OneHouse.Cases.C95Nu14039
