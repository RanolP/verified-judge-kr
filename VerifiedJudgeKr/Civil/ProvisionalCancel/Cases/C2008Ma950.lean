import VerifiedJudgeKr.Civil.ProvisionalCancel.Rules

/-!
# 대법원 2010-11-30 선고 2008마950 (가압류취소)

원문: precedent-kr `민사/대법원/대법원_2010-11-30_2008마950.md` (sha256 `193b65d1fd99804f…`).
문장 대장: `docs/prov288/ledger/2008마950.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.ProvisionalCancel.Cases.C2008Ma950

namespace I1

/-!
## 쟁점 2008마950-1 — 보정용

법원의 결론: 취소를 구할 이익이 없다
[s44] 원문: "위 본집행이 유효하게 진행되는 이상 신청인은 이 사건 가압류의 취소를 구할 수 없는 것이다"

**미증명** (vocab_gap): 순환. 본압류로 이행되었다는 사실(s33)은 있으나 stage의 merged는 본집행이 유효하게 진행 중일 것까지 뜻하고, 경매개시결정이 취소됐던 일로 바로 그 점이 다투어졌다(s21, s35). 유효하게 진행된다는 것은 이 법원의 결론(s44)이다. 취소결정이 즉시항고로 취소되어 확정됐다는 사실(s37, s39)에서 끌어내야 하는데 그것을 적을 어휘가 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s31] 원문: "이 사건 가압류의 취소를 구하는" -/
  f1 : w.measure = some .attachment
  /-- [s31] 원문: "이 사건 가압류의 취소를 구하는 이 사건 신청을 제기하였고" -/
  f2 : w.remedy = some .cancel

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.stage = some .merged → NoInterest w := by
  intro h
  simp [NoInterest, h]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    measure := some .attachment
    remedy := some .cancel }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2008마950-2 — 보정용

법원의 결론: 신청인이 든 취소사유가 없다
[s44] 원문: "본집행을 하지 않았음을 전제로 하는 가압류취소 사유는 원심 단계에서 이미 소멸하였다"

**미증명** (rule_gap): 취소신청 뒤라도 항고심 단계에서 본집행에 착수했으면(s33, s43) 본집행을 하지 않았다는 취소사유가 소멸한다는 법리가 규칙에 없다. titleUnused는 다른 사정(obstacle)이 있을 때만 취소사유를 부정하고, 본집행 착수를 적을 필드도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s31] 원문: "사정변경을 이유로 이 사건 가압류의 취소를 구하는" -/
  f1 : w.ground = some .changed
  /-- [s31] 원문: "이 사건 가압류의 취소를 구하는" -/
  f2 : w.measure = some .attachment

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    ground := some .changed
    measure := some .attachment }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.ProvisionalCancel.Cases.C2008Ma950
