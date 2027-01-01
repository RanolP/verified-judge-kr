import VerifiedJudgeKr.NTS.GoodFaith.Rules

/-!
# 대법원 1995-10-12 선고 95누9815 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1995-10-12_95누9815.md` (sha256 `c8c60cdf35988de2…`).
문장 대장: `docs/nts15/ledger/95누9815.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.GoodFaith.Cases.C95Nu9815

namespace I1

/-!
## 쟁점 95누9815-1 — hold-out(사후 검증)

법원의 결론: 원칙 위반이 아니다
[s13] 원문: "이 사건 부과처분이 신의성실의 원칙에 위배되거나"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "면세사업자용 사업자등록증을 교부하고 수차에 걸쳐 이를 검열한 사실이 있다거나 원고의 사업개시 이후 부가가치세를 과세하지 아니하였다는" -/
  f1 : w.reliedActs = [.bizRegistration, .omission]

theorem holding (w : World) (hf : Findings w) : ¬ AuthorityBreach w := by
  exact no_authority_of_ministerial w (by simp [hf.f1, Act.ministerial])

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    reliedActs := [.bizRegistration, .omission] }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 95누9815-2 — hold-out(사후 검증)

법원의 결론: 원칙 위반이 아니다
[s13] 원문: "비과세관행이 성립하였다고 볼 수 없다고 판단한 것은 기록에 비추어 정당하고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "면세사업자용 사업자등록증을 교부하고 수차에 걸쳐 이를 검열한 사실이 있다거나 원고의 사업개시 이후 부가가치세를 과세하지 아니하였다는" -/
  f1 : w.practiceGrounds = [.bizRegistration, .nonTaxation]

theorem holding (w : World) (hf : Findings w) : ¬ PracticeBreach w := by
  exact no_practice_of_omission w (by simp [hf.f1])

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    practiceGrounds := [.bizRegistration, .nonTaxation] }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.NTS.GoodFaith.Cases.C95Nu9815
