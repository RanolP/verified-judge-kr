import VerifiedJudgeKr.Civil.TortLimitation.Rules

/-!
# 대법원 2011-11-10 선고 2011다54686 (손해배상(기))

원문: precedent-kr `민사/대법원/대법원_2011-11-10_2011다54686.md` (sha256 `c648ea66a63449e4…`).
문장 대장: `docs/tort766/ledger/2011다54686.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.TortLimitation.Cases.C2011Da54686

namespace I2

/-!
## 쟁점 2011다54686-2 — 보정용

법원의 결론: 시효가 완성되지 않았거나 시효 항변이 받아들여지지 않는다
[s22] 원문: "원심의 위와 같은 판단은 정당하고, 거기에 소멸시효 중단사유에 관한 법리오해 등의 위법이 없다"

**미증명** (rule_gap): 법원의 결론은 2007. 9. 21. 지급명령 신청이 2007. 11. 13. 각하되었으나 6개월 안인 2008. 3. 18. 소를 제기했으므로 민법 제170조 제2항에 따라 최초 지급명령 신청 때 시효가 중단되었다는 것이다. 규칙은 각하된 재판상 청구와 6월 내 재청구(제170조)를 담고 있지 않고(rules_notes.md '규칙이 다루지 않는 것'), World에는 행사일이 claimDate 한 칸뿐이어서 각하된 지급명령 신청일과 그 뒤 소 제기일을 함께 옮길 수 없다. 지급명령 신청일을 claimDate로 적으면 제170조 제2항의 법적 효과를 인정사실에 숨기는 것이 되고, 소 제기일을 적으면 기산일부터 3년(2007. 9. 24.)이 지난 뒤여서 규칙이 반대 결론을 낸다. 그래서 claimDate는 옮기지 않았다. 지급명령 신청일(2007. 9. 21.) 현재 단기 시효기간이 지나지 않았다는 부분만 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "원고의 2000. 2. 21. 자 강간으로 인한 손해배상청구권" -/
  f1 : w.basis = .tort

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s13] 원문: "원고의 이 사건 손해배상청구는 간통과 무고죄에 대한 무죄판결이 확정된 때에야 비로소 사실상 가능하게 되었다고 보아야 하며, 그 결과 원고의 2000. 2. 21. 자 강간으로 인한 손해배상청구권은 무죄판결이 확정된 2004. 9. 24.부터 소멸시효가 진행된다" -/
  a1 : ∀ k, w.knewOn k → 20040924 ≤ k

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ ShortRunOut w 20070921 := by
  intro ⟨_, k, hk, hlt⟩
  exact Nat.lt_irrefl _ (Nat.lt_of_lt_of_le hlt (le_addYears_of_le (ha.a1 k hk) (by decide)))

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    knewOn := fun d => d = 20040924 }

theorem consistent : Findings model ∧ Assessments model := by
  exact ⟨⟨rfl⟩, ⟨fun k hk => Nat.le_of_eq (Eq.symm hk)⟩⟩

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.TortLimitation.Cases.C2011Da54686
