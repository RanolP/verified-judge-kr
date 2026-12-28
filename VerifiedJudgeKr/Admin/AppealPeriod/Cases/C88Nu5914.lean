import VerifiedJudgeKr.Admin.AppealPeriod.Rules

/-!
# 대법원 1989-04-11 선고 88누5914 (등록세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1989-04-11_88누5914.md` (sha256 `c4a26306fee4aec5…`).
문장 대장: `docs/admappeal27/ledger/88누5914.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.AppealPeriod.Cases.C88Nu5914

namespace I1

/-!
## 쟁점 88누5914-1 — 보정용

법원의 결론: 심판청구가 청구기간 안에 있었다(또는 기간이 지나지 않았다)
[s23] 원문: "적법한 청구기간 내에 제기된 것이라고 할 것이다"

**미증명** (other): 순환: 다툰 점은 행정심판법의 오고지 조항이 구 지방세법의 심사청구에도 적용되는가다. 규칙은 다른 법률이 정한 불복절차에 그 조항이 적용되는지를 정하지 않으므로, 증명하려면 적용된다는 이 법원의 판단(w.toldApplies)을 전제로 받아야 하는데 그것이 곧 다툰 점의 결론이다. 그것을 조건으로 둔 날짜 계산만 부분 증명한다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s21] 원문: "1986.3.25. 제기한 위 심사청구는" -/
  f1 : w.filed = some 19860325
  /-- [s21] 원문: "통지서를 받은 날로부터 60일 이내에 심사청구를 할 수 있다는 취지가 기재되어 있으며 위 통지서는 1986.1.27.에 원고에게 도달되었음이 명백하므로" -/
  f2 : w.notice = some (.toldUntil 19860328)
  /-- [s24] 원문: "구 지방세법상의 심사청구" -/
  f3 : w.procedure = some .other

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.toldApplies → TimelyKnown w := by
  intro h
  exact ⟨19860325, Or.inl hf.f1, Or.inr (Or.inl ⟨Or.inr ⟨hf.f3, h⟩, Or.inr ⟨19860328, hf.f2, by decide⟩⟩)⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    filed := some 19860325
    notice := some (.toldUntil 19860328)
    procedure := some .other }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.AppealPeriod.Cases.C88Nu5914
