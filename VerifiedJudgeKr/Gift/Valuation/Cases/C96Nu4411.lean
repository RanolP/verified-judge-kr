import VerifiedJudgeKr.Gift.Valuation.Rules

/-!
# 대법원 1996-08-23 선고 96누4411 (증여세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1996-08-23_96누4411.md` (sha256 `e231b2b8dbc6cea6…`).
문장 대장: `docs/inh60/ledger/96누4411.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.Valuation.Cases.C96Nu4411

namespace I1

/-!
## 쟁점 96누4411-1 — hold-out(사후 검증)

법원의 결론: 과세관청의 평가방법이 위법하다
[s9] 원문: "이 사건 각 부과처분을 위법하다고 판단한 것은 정당하고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세법(1993. 12. 31. 법률 제4662호로 개정되기 전의 것) 제9조 제1항" -/
  f1 : w.act = some .old
  /-- [s9] 원문: "이 사건 각 토지의 증여일인 1993. 4. 24." -/
  f2 : w.cause = .gift
  /-- [s9] 원문: "이 사건 각 토지의 증여일인 1993. 4. 24." -/
  f3 : w.baseDate = 19930424
  /-- [s9] 원문: "이 사건 각 토지" -/
  f4 : w.asset = .land
  /-- [s9] 원문: "1992년도 개별공시지가에 의하여 평가한 가액을 증여세 과세가액으로 삼은 이 사건 각 부과처분" -/
  f5 : w.method = .supplementary

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s8] 원문: "이 사건에 있어서와 같이 개별공시지가가 납세자에게 유리하게 낮아진 경우에는 당연히 증여 이후 고시된 당해 연도의 개별공시지가를 기준으로 하여 증여토지의 가액을 평가하여야 한다" -/
  a1 : ¬ w.suppApplied

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ Lawful w := by
  exact not_lawful_supp_of_misapplied hf.f5 ha.a1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .old
    cause := .gift
    baseDate := 19930424
    asset := .land
    method := .supplementary }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl, rfl, rfl, rfl, rfl⟩, ⟨?_⟩⟩
  intro h
  exact h

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.Valuation.Cases.C96Nu4411
