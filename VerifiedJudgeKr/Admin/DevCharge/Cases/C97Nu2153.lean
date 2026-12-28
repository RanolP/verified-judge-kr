import VerifiedJudgeKr.Admin.DevCharge.Rules

/-!
# 대법원 1998-11-13 선고 97누2153 (개발부담금부과처분취소)

원문: precedent-kr `일반행정/대법원/대법원_1998-11-13_97누2153.md` (sha256 `cdbe1121bfc2357a…`).
문장 대장: `docs/devcharge5/ledger/97누2153.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.DevCharge.Cases.C97Nu2153

namespace I1

/-!
## 쟁점 97누2153-1 — 검증용(사후 검증)

법원의 결론: 개발부담금 부과 대상 사업의 요건을 갖췄다(또는 다툰 요건을 갖췄다)
[s9] 원문: "개발부담금의 부과대상이 된다고 할 것인바"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "그 건축으로 인하여 이 사건 토지의 지목이 사실상 대(垈)로 변경되었다면" -/
  f1 : w.kind = some .landCategory
  /-- [s9] 원문: "원고가 1993. 11. 6. 건축법상의 건축허가를 받아" -/
  f2 : w.permitDate = some 19931106
  /-- [s9] 원문: "이 사건 토지상에 창고를 건축하여" -/
  f3 : w.built = some true
  /-- [s9] 원문: "그 건축으로 인하여 이 사건 토지의 지목이 사실상 대(垈)로 변경되었다면" -/
  f4 : w.categoryChanged = some true

theorem holding (w : World) (hf : Findings w) : KindMet w := by
  simp only [KindMet, hf.f1]
  refine ⟨hf.f3, hf.f4, ?_⟩
  intro d hd
  rw [hf.f2] at hd
  cases hd
  decide

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    kind := some .landCategory
    permitDate := some 19931106
    built := some true
    categoryChanged := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 97누2153-2 — 검증용(사후 검증)

법원의 결론: 처분(또는 원심)이 삼은 부과 종료 시점이 옳다
[s14] 원문: "부과종료시점이 그 사용검사일인 1994. 1. 24.이라고 판단한 것은 정당하고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "부과종료시점이 그 사용검사일인 1994. 1. 24.이라고" -/
  f1 : w.assumedEnd = some .approval
  /-- [s9] 원문: "1994. 1. 24. 사용검사를 받았고" -/
  f2 : w.projectEnd = some 19940124
  /-- [s14] 원문: "임시사용승인을 받은 바 없이 사용검사만을 받은" -/
  f3 : w.tempUseEarlier = some false

theorem holding (w : World) (hf : Findings w) : ¬ EndsEarlyBy w .tempUse := by
  simp [EndsEarlyBy, hf.f3]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    assumedEnd := some .approval
    projectEnd := some 19940124
    tempUseEarlier := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Admin.DevCharge.Cases.C97Nu2153
