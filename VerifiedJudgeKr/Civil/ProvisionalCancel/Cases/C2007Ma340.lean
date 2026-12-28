import VerifiedJudgeKr.Civil.ProvisionalCancel.Rules

/-!
# 대법원 2007-07-26 선고 2007마340 (가압류취소)

원문: precedent-kr `민사/대법원/대법원_2007-07-26_2007마340.md` (sha256 `31441222190d0e44…`).
문장 대장: `docs/prov288/ledger/2007마340.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.ProvisionalCancel.Cases.C2007Ma340

namespace I1

/-!
## 쟁점 2007마340-1 — 보정용

법원의 결론: 신청인이 든 취소사유가 있다
[s30] 원문: "이 사건 가압류를 그대로 존속시켜 놓을 수 없는 사정변경이 발생하였으므로 이 사건 가압류결정은 취소되어야 하는바"

**미증명** (vocab_gap): 순환: 등기 미비, 채무자의 사망, 상속포기가 본집행을 하지 못할 장애인지(obstacle)가 바로 다툰 점이라 s29의 "장애가 있었다고 볼 수 없다"를 전제로 받지 않았다. 등기가 보완된 1999년 5월 이후 집행을 개시할 수 있었다는 사실과 승계집행문으로 집행할 수 있다는 법리를 옮길 어휘가 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s30] 원문: "사정변경이 발생하였으므로 이 사건 가압류결정은 취소되어야 하는바" -/
  f1 : w.ground = some .changed
  /-- [s12] 원문: "재항고인이 위와 같이 위 본안소송에서 승소판결을 받고 그 판결이 확정되었음에도 아직까지 그 본집행을 하지 않고 있는 사실" -/
  f2 : w.circumstance = some .titleUnused
  /-- [s11] 원문: "부동산가압류 신청을 하고 위 군산지원이 1993. 5. 3. 이를 인용하는 결정을 한 사실" -/
  f3 : w.measure = some .attachment
  /-- [s11] 원문: "부동산가압류 신청을 하고 위 군산지원이 1993. 5. 3. 이를 인용하는 결정을 한 사실" -/
  f4 : w.form = some .decision

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    ground := some .changed
    circumstance := some .titleUnused
    measure := some .attachment
    form := some .decision }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.ProvisionalCancel.Cases.C2007Ma340
