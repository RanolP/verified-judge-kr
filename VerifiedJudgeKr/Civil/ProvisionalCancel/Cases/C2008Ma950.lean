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

이 판결이 스스로 세운 법리로 증명함: merged, merged_revocation
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s33] 원문: "그에 따라 이 사건 가압류는 본압류로 이행되었다" -/
  f1 : w.stage = some .mergedRevoked
  /-- [s37] 원문: "재항고인은 위 강제경매개시결정 취소결정에 대하여 즉시항고를 제기하였고, 항고심은 2009. 12. 30. 제1심결정을 취소하고 신청인의 이의신청을 기각하였으며" -/
  f2 : w.revocation = some .overturned

theorem holding (w : World) (hf : Findings w) : NoInterest w := by
  simp [NoInterest, hf.f1, hf.f2]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    stage := some .mergedRevoked
    revocation := some .overturned }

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
