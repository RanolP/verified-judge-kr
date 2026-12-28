import VerifiedJudgeKr.Civil.ProvisionalCancel.Rules

/-!
# 대법원 2014-11-18 선고 2014마1379 (가압류취소)

원문: precedent-kr `민사/대법원/대법원_2014-11-18_2014마1379.md` (sha256 `7d10cb8a8c9c8417…`).
문장 대장: `docs/prov288/ledger/2014마1379.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.ProvisionalCancel.Cases.C2014Ma1379

namespace I1

/-!
## 쟁점 2014마1379-1 — 보정용

법원의 결론: 신청인이 든 취소사유가 있다
[s20] 원문: "이는 이 사건 가압류결정을 취소할 사정변경에 해당한다고 봄이 상당하다"

**미증명** (rule_gap): [순환] 피보전권리의 부존재가 분명해졌는지(claimExtinguished)가 바로 다툰 점이라 s20의 판단을 전제로 받지 않았다. 법원이 근거로 든 사실(신청외인이 실제 임차인임을 전제로 한 판결, 신청외인의 별도 가압류, 상대방이 임차인으로서 권리를 행사하지 않은 점)을 옮길 어휘가 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s18] 원문: "재항고인은 사정변경 등을 이유로 이 사건 가압류취소 신청을 하였고" -/
  f1 : w.ground = some .changed
  /-- [s10] 원문: "이 사건 가압류결정을 하였으며" -/
  f2 : w.measure = some .attachment
  /-- [s10] 원문: "이 사건 가압류결정을 하였으며" -/
  f3 : w.form = some .decision

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    ground := some .changed
    measure := some .attachment
    form := some .decision }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.ProvisionalCancel.Cases.C2014Ma1379
