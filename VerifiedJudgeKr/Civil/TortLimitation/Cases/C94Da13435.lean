import VerifiedJudgeKr.Civil.TortLimitation.Rules

/-!
# 대법원 1995-06-30 선고 94다13435 (토지소유권이전등기)

원문: precedent-kr `민사/대법원/대법원_1995-06-30_94다13435.md` (sha256 `64c155308ad4267a…`).
문장 대장: `docs/tort766/ledger/94다13435.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.TortLimitation.Cases.C94Da13435

namespace I2

/-!
## 쟁점 94다13435-2 — hold-out(사후 검증)

법원의 결론: 시효가 완성되지 않았거나 시효 항변이 받아들여지지 않는다
[s11] 원문: "피고가 당초 목적한 학교설립 허가가 거부된 때에 불법행위가 성립됨을 전제로 하는 위 주장은 받아들일 수 없다"

이 판결이 스스로 세운 법리로 증명함: repurchase_loss
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "1990.11.15. 예비적청구로서 이 사건 손해배상청구소송을 추가하여" -/
  f1 : w.claimDate = some 19901115
  /-- [s9] 원문: "소유권이전등기절차를 경료하여 준 1987.1.19. 무렵" -/
  f2 : ∃ x, w.repurchaseLostOn = some x ∧ 19870101 ≤ x ∧ x ≤ 19870131

theorem holding (w : World) (hf : Findings w) : LongInTime w := by
  obtain ⟨x, hx, h1, _⟩ := hf.f2
  refine ⟨19901115, hf.f1, not_longDone_of_unrealized (n := x) (fun e he => .repurchase _ hx he) ?_⟩
  exact Nat.le_trans (le_addYears_of_le (n := 5) h1 (by decide)) (Nat.add_le_add_left (Nat.mul_le_mul_right _ (five_le_longYears w)) _)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    claimDate := some 19901115
    repurchaseLostOn := some 19870119 }

theorem consistent : Findings model := by
  exact ⟨rfl, ⟨19870119, rfl, by decide, by decide⟩⟩

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 94다13435-3 — hold-out(사후 검증)

법원의 결론: 시효가 완성되지 않았거나 시효 항변이 받아들여지지 않는다
[s15] 원문: "원심의 이와 같은 판단은 앞서 설시한 법리에 따른 것으로 옳다고 여겨지고"

**미증명** (rule_gap): 법원은 (1) 매도 당시 손해발생 사실을 알았다고 보기 어렵고, (2) 그렇지 않더라도 1989.10.23. 제기한 환매권에 기한 소유권이전등기청구의 소가 기본적 권리관계에 관한 재판상 청구로서 시효를 중단시켰다고 보았다(s15). (1)은 안 날을 정하지 않아 손해배상청구를 추가한 1990.11.15.까지 3년이 지나지 않았다는 것을 끌어낼 수 없다(입증책임에 따른 판단이다). (2)의 법리(기본적 권리관계에 관한 이행청구도 민법 제168조 제1호의 재판상 청구에 포함된다)는 규칙에 없다. Interrupted는 승인과 최고만 다루고, claimDate는 이 청구권 자체를 행사한 날이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "1990.11.15. 예비적청구로서 이 사건 손해배상청구소송을 추가하여" -/
  f1 : w.claimDate = some 19901115

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s15] 원문: "그것만으로 이 사건 손해발생 사실을 알았다고 보기 어렵고" -/
  a1 : ¬ w.knewOn 19870119

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    claimDate := some 19901115 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.Civil.TortLimitation.Cases.C94Da13435
