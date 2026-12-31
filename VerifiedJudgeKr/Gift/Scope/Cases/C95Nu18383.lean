import VerifiedJudgeKr.Gift.Scope.Rules

/-!
# 대법원 1997-03-20 선고 95누18383 (증여세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1997-03-20_95누18383.md` (sha256 `82384d5a3649c266…`).
문장 대장: `docs/gift2/ledger/95누18383.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.ScopeLedger.Cases.C95Nu18383

namespace I1

/-!
## 쟁점 95누18383-1 — hold-out(사후 검증)

법원의 결론: 과세할 수 없다
[s14] 원문: "이에 대한 증여세 납부의무도 있다 할 수 없다"

이 판결이 스스로 세운 법리로 증명함: good_faith, no_permit_void, void_gift
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "원고가 매매계약을 체결한 후 토지거래허가가 나지 아니하자 증여를 원인으로 한 소유권이전등기를 함으로써" -/
  f1 : w.saleWithoutPermit

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s19] 원문: "뒤늦게 다툰다는 것만으로 심한 배신행위를 하였다고 할 수도 없을 것이다" -/
  a1 : ¬ w.graveBetrayal

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : NotChargeable w := by
  exact Or.inr (Or.inl (Or.inr (Or.inl ⟨hf.f1, ha.a1⟩)))

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    saleWithoutPermit := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.ScopeLedger.Cases.C95Nu18383
