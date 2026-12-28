import VerifiedJudgeKr.Civil.CoOwnership.Rules

/-!
# 대법원 2009-09-10 선고 2009다40219_40226 (공유물분할·지분경정등기절차이행청구)

원문: precedent-kr `민사/대법원/대법원_2009-09-10_2009다40219_40226.md` (sha256 `07c99c10c54bd99c…`).
문장 대장: `docs/coown265/ledger/2009다40219_40226.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.CoOwnership.Cases.C2009Da40219_40226

namespace I1

/-!
## 쟁점 2009다40219_40226-1 — 검증용(사후 검증)

법원의 결론: 공유자(청구인)가 구하는 권리·행위의 효력이 인정되지 않는다
[s12] 원문: "주관적ㆍ추상적인 사정에 터잡아 대금분할을 명한 원심판결에는 공유물분할에 관한 법리를 오해하여 판결에 영향을 미친 위법이 있고"

**미증명** (rule_gap): 순환: 경매분할이 옳은지가 쟁점이어서, 위법(MethodUnlawful)을 증명하려면 현물분할이 곤란하지 않고 가액이 현저히 줄 염려도 없다는 다툰 점의 판단(s13 '현물분할이 적합한 경우에 해당')을 전제로 받아야 한다. 의사 불합치 같은 주관적·추상적 사정만으로는 경매를 명할 수 없다는 법리(s10)는 규칙에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "대금분할을 명하였다" -/
  f1 : w.method = some .auction

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    method := some .auction }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2009다40219_40226-2 — 검증용(사후 검증)

법원의 결론: 공유자(청구인)가 구하는 권리·행위의 효력이 인정된다
[s15] 원문: "피고의 소유로 각 분할함이 상당하므로, 원고의 본소 청구는 이유 있어 이를 인용할 것인바"

**미증명** (no_facts): MethodLawful의 현물분할에는 나눈 결과의 가치가 지분 비율과 맞거나 돈으로 조정했다는 사실이 있어야 하는데, 판결문에는 지분 비율도, 가치가 지분과 맞는다는 말도 없다. '형태 내지 교환가치의 차이는 공유자들의 이해관계에 별다른 영향이 없을 것으로 보이는 점'(s13)은 여러 사정의 하나로 든 것이고 가치가 지분 비율과 맞는다는 인정이 아니다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "이 사건 토지는 오히려 대금분할보다 현물분할이 적합한 경우에 해당하고, 구체적인 분할의 방법은" -/
  f1 : w.method = some .inKind
  /-- [s15] 원문: "선내 ㈀ 부분 955㎡는 원고의 소유로, 위 도면 표시 1, 2, 3, 4, 5, 6, 7, 8, 1의 각 점을 차례로 연결한 선내 ㈁ 부분 744㎡는 피고의 소유로 각 분할함" -/
  f2 : w.leavesClaimantCoOwned = some false

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.method = some .inKind ∧ (w.leavesClaimantCoOwned = some false ∨ w.consentsToRemain = some true) := by
  exact ⟨hf.f1, Or.inl hf.f2⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    method := some .inKind
    leavesClaimantCoOwned := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.CoOwnership.Cases.C2009Da40219_40226
