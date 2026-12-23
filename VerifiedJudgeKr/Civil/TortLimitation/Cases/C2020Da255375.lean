import VerifiedJudgeKr.Civil.TortLimitation.Rules

/-!
# 대법원 2022-05-12 선고 2020다255375 (손해배상(기)·손해배상(기))

원문: precedent-kr `민사/대법원/대법원_2022-05-12_2020다255375_255382.md` (sha256 `a168f9fa4d6b4db1…`).
문장 대장: `docs/tort766/ledger/2020다255375.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.TortLimitation.Cases.C2020Da255375

namespace I1

/-!
## 쟁점 2020다255375-1 — 검증용(사후 검증)

법원의 결론: 시효가 완성되지 않았거나 시효 항변이 받아들여지지 않는다
[s24] 원문: "이러한 원심의 판단에는 단기소멸시효의 기산점에 관한 법리를 오해하여 판결에 영향을 미친 잘못이 있다"

**미증명** (no_facts): 판결문에 이 사건 소 제기일을 말하는 구절이 없다(s19는 원심이 '그때부터 3년을 도과한 후에 제기되었다'고 본 것을 소개할 뿐 날짜가 없다). ¬ ShortLapsed는 권리행사일이 안 날부터 3년 안이라는 것을 요건으로 하므로 증명할 수 없다. 대법원도 기산점만 고쳐 환송했고 시효 완성 여부의 최종 결론은 내지 않았다. 2016. 8. 22.까지는 단기 시효기간이 지나지 않는다는 부분만 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s23] 원문: "불법행위에 해당하는 상법 제389조 제3항, 제210조에 따른 손해배상청구권" -/
  f1 : w.basis = .tort

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s23] 원문: "원고로서는 위 형사판결이 확정된 때에 비로소 손해의 발생, 위법한 가해행위의 존재, 가해행위와 손해 발생 사이의 상당인과관계 등 불법행위에 해당하는 상법 제389조 제3항, 제210조에 따른 손해배상청구권의 요건사실을 현실적·구체적으로 인식하였다고 볼 수 있다" -/
  a1 : ∀ k, w.knewOn k → 20130822 ≤ k

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : ∀ c, c ≤ 20160822 → ¬ ShortRunOut w c := by
  intro c hc ⟨_, k, hk, hlt⟩
  exact Nat.lt_irrefl _ (Nat.lt_of_lt_of_le hlt (Nat.le_trans hc (le_addYears_of_le (ha.a1 k hk) (by decide))))

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    knewOn := fun d => d = 20130822 }

theorem consistent : Findings model ∧ Assessments model := by
  exact ⟨⟨rfl⟩, ⟨fun k (hk : k = 20130822) => by subst hk; decide⟩⟩

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.TortLimitation.Cases.C2020Da255375
