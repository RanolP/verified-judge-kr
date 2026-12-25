import VerifiedJudgeKr.Civil.Lease.Rules

/-!
# 대법원 2012-07-26 선고 2012다45689 (배당이의)

원문: precedent-kr `민사/대법원/대법원_2012-07-26_2012다45689.md` (sha256 `7ba8837925d7a646…`).
문장 대장: `docs/lease3/ledger/2012다45689.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Lease.Cases.C2012Da45689

namespace I1

/-!
## 쟁점 2012다45689-1 — 보정용

법원의 결론: 임차인이 그 권리(대항력·우선변제권·최우선변제권)를 주장할 수 있다
[s16] 원문: "원심의 위와 같은 판단은 정당하고"

**미증명** (rule_gap): 법원은 임차주택과 별도로 대지 일부만 경매되고 그 대지가 타인(원고)에게 양도된 뒤여도 임차인이 대지 환가대금에서 우선변제받을 수 있다고 했다. 규칙은 대지만의 경매를 담고 있지 않다(rules_notes '규칙에 없는 것'). 또 PriRequisites에 필요한 상대방의 종류(담보물권자·채권자·일반채권자)와 권리 취득일, 인도일·주민등록일·확정일자의 날짜가 판결문에 없다. 원고는 '토지를 취득한' 사람으로만 적혀 있다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "소외 1과 피고들 사이의 임대차계약 체결" -/
  f1 : w.leased = true
  /-- [s15] 원문: "피고들이 이 사건 주택에 대한 대항력과 확정일자를 갖춘 이후에" -/
  f2 : w.premises = .dwelling
  /-- [s15] 원문: "피고들이 이 사건 주택에 대한 대항력과 확정일자를 갖춘 이후에" -/
  f3 : ∃ f : Nat, w.fixedDate = some f

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s10] 원문: "소외 1에게 이 사건 건물에 관한 적법한 임대권한이 있었다고 판단하였다" -/
  a1 : w.lessorAuthorized
  /-- [s15] 원문: "피고들이 이 사건 주택에 대한 대항력과 확정일자를 갖춘 이후에 원고가 여러 필지의 임차주택 대지 중 한 필지인 이 사건 토지를 취득" -/
  a2 : Perfected w

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : LeaseCovered w ∧ Perfected w ∧ ¬ NoTitle w := by
  exact ⟨⟨hf.f1, Or.inl hf.f2⟩, ha.a2, fun h => h.2 ha.a1⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    delivered := some 20020101
    registered := some 20020101
    fixedDate := some 20020101 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl, rfl, ⟨20020101, rfl⟩⟩, ⟨by simp [model, World.base], ⟨20020101, 20020101, 20020101, rfl, rfl, Nat.le_refl _, Nat.le_refl _⟩⟩⟩

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Lease.Cases.C2012Da45689
