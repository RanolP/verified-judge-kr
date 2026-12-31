import VerifiedJudgeKr.Admin.DevCharge.Rules

/-!
# 대법원 2006-09-14 선고 2006두8020 (개발부담금부과처분취소)

원문: precedent-kr `일반행정/대법원/대법원_2006-09-14_2006두8020.md` (sha256 `3446c89a5201de85…`).
문장 대장: `docs/devcharge5/ledger/2006두8020.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.DevCharge.Cases.C2006Du8020

namespace I1

/-!
## 쟁점 2006두8020-1 — 보정용

법원의 결론: 개발부담금 부과 대상 사업의 요건을 갖추지 못했다(또는 부과 대상에서 빠진다)
[s8] 원문: "각 개발사업의 대상 토지 면적 전체를 합한 면적을 기준으로 개발부담금 부과대상에 해당하는지 여부를 판단할 수는 없다"

**미증명** (no_facts): 순환: 다툰 것이 하나의 사업으로 합산할지인데 공동시행이 아니라는 전제는 "각자 개별적으로 개발사업을 시행한 것"이라는 법원의 평가뿐이다. 또 각 사업의 면적, 허가일, 지역을 말하는 구절이 없어 규모 미달을 끌어낼 수 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s7] 원문: "그 사업주체가 다르고" -/
  f1 : w.sameEntity = some false

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ∀ d, w.permitDate = some d → 19930812 ≤ d → ¬ SplitProject w := by
  intro d hd h h2
  have := (h2.2.2 d hd h).1
  rw [hf.f1] at this
  cases this

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    sameEntity := some false }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2006두8020-2 — 보정용

법원의 결론: 처분의 상대방이 납부 의무자다
[s14] 원문: "원고 등은 이 사건 개발행위허가 당시부터 개발부담금 납부의무자인 사업시행자였다"

**미증명** (rule_gap): 순환: 허가 명의만 가진 자의 의무는 개발이익의 실질적 귀속(gainAccrues)으로 정해지는데, 이것이 바로 다툰 평가이고 토지 매수를 전제로 허가받은 사실에서 귀속을 끌어내는 규칙이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "이 사건 각 토지를 매수하는 것을 전제로 하여 개발행위허가를 받아 개발사업을 진행한 것이므로" -/
  f1 : w.position = some .permitHolderOnly

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    position := some .permitHolderOnly }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Admin.DevCharge.Cases.C2006Du8020
