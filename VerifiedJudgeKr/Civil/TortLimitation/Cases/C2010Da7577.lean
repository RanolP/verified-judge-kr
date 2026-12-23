import VerifiedJudgeKr.Civil.TortLimitation.Rules

/-!
# 대법원 2010-05-27 선고 2010다7577 (손해배상(기))

원문: precedent-kr `민사/대법원/대법원_2010-05-27_2010다7577.md` (sha256 `de20c42d37417427…`).
문장 대장: `docs/tort766/ledger/2010다7577.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.TortLimitation.Cases.C2010Da7577

namespace I1

/-!
## 쟁점 2010다7577-1 — 보정용

법원의 결론: 시효가 완성되지 않았거나 시효 항변이 받아들여지지 않는다
[s24] 원문: "이 사건 손해배상청구권에 대하여는 민법 제766조 제1항의 단기소멸시효가 완성되지 아니하였다고 할 것이다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s24] 원문: "이 사건 소가 앞서 본 2006. 7. 26.부터 3년 내인 2008. 7. 7.에 제기된" -/
  f1 : w.claimDate = some 20080707
  /-- [s21] 원문: "피고에 대하여 이 사건 불법행위로 인한 455억 7,600만 원의 손해배상책임을 인정하면서" -/
  f2 : w.basis = .tort

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s20] 원문: "원고로서는 빨라도 2006. 7. 26. 위 형사사건의 항소심에서 피고의 공모를 인정하여 유죄판결을 한 때에 이르러서야 비로소 피고가 배임 및 상호저축은행법 위반의 공범자로서 이 사건 불법행위의 가해자임을 현실적이고 구체적으로 인식하였다고 봄이 상당하다" -/
  a1 : ∀ k, w.knewOn k → 20060726 ≤ k

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ ShortLapsed w := by
  exact not_short_of_knew w 20080707 hf.f1 (fun k hk => le_addYears_of_le (ha.a1 k hk) (by decide))

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    claimDate := some 20080707
    knewOn := fun d => d = 20060726 }

theorem consistent : Findings model ∧ Assessments model := by
  exact ⟨⟨rfl, rfl⟩, ⟨fun k hk => Nat.le_of_eq (Eq.symm hk)⟩⟩

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.TortLimitation.Cases.C2010Da7577
