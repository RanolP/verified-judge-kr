import VerifiedJudgeKr.PIT.OneHouse.Rules

/-!
# 대법원 1999-02-23 선고 98두17463 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1999-02-23_98두17463.md` (sha256 `c254be0915623b2b…`).
문장 대장: `docs/pit_onehouse/ledger/98두17463.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.OneHouse.Cases.C98Du17463

namespace I1

/-!
## 쟁점 98두17463-1 — 옛 hold-out(사후 검증)

법원의 결론: 비과세하지 않는다(과세)
[s9] 원문: "이 사건 주택의 양도가 1세대 1주택의 양도라는 원고의 주장을 배척하였는바, 원심의 이러한 판단은 결국 앞서 본 법리와 같은 취지라고 보이므로"

**미증명** (no_facts): 이 판결문은 법률상 배우자가 있으면 부부 일방만으로 1세대를 구성할 수 없다는 법리와 원심 판단의 수긍만 적었다. 원고에게 양도 당시 법률상 배우자가 있었다는 사실, 그 배우자가 다른 주택을 가졌다는 사실, 양도일·취득일·거주기간을 인정한 구절이 없어 ¬ OneHouse w(양도일 현재 1주택 아님 또는 기간 불충족)의 전제가 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 소득세법(1994. 12. 22. 법률 제4803호로 전문 개정되기 전의 것) 제5조 제6호 (자)목" -/
  f1 : w.lawBefore = some 4803
  /-- [m1] 원문: "구 소득세법시행령(1994. 12. 31. 대통령령 제14467호로 전문 개정되기 전의 것) 제15조 제1항" -/
  f2 : w.decreeBefore = some 14467

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 4803
    decreeBefore := some 14467 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.OneHouse.Cases.C98Du17463
