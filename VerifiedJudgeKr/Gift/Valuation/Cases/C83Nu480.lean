import VerifiedJudgeKr.Gift.Valuation.Rules

/-!
# 대법원 1984-01-31 선고 83누480 (상속세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1984-01-31_83누480.md` (sha256 `1f60be035c12b71b…`).
문장 대장: `docs/inh60/ledger/83누480.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.Valuation.Cases.C83Nu480

namespace I1

/-!
## 쟁점 83누480-1 — hold-out(사후 검증)

법원의 결론: 과세관청의 평가방법이 적법하다
[s12] 원문: "과세시가표준액에 의할 것이 아니라고 판단한 조치는 정당하며"

**미증명** (no_facts): 과세관청이 어떤 가액으로 평가했는지(평가방법, 시가로 본 가액)를 말하는 구절이 없다. 원고가 상고인이고 원심이 '시가에 의하여야' 한다고 한 데서 미루어 짐작할 수 있을 뿐이어서 w.method, w.used를 전제로 둘 수 없다. 감정가액이 객관적 교환가치를 적정하게 반영한다는 판단 구절도 없다. 법원이 말한 것은 시가 산정이 어렵지 않았다는 판단(a1)까지다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "상속세법 제9조" -/
  f1 : w.act = some .old
  /-- [s12] 원문: "이 사건 부동산(원심판결 첨부 상속재산가액표(1) 내지 (4) 기재부동산)은 상속개시 당시" -/
  f2 : w.cause = .inheritance
  /-- [s12] 원문: "한국감정원이 1981.2.8 위 부동산에 대하여 인근시가, 입지조건, 토지상황 및 효용성 등을 참작하여 상속개시 당시의 싯가를 276,161,200원이라고 평가한바 있다는 것이므로" -/
  f3 : ∃ e, e ∈ w.evidence ∧ e.kind = .appraisal ∧ e.own = true ∧ e.asOf = some w.baseDate ∧ e.amount = 276161200

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s12] 원문: "이 사건 부동산의 상속개시 당시의 시가는 산정하기에 어렵지 아니하였다고 하겠으니" -/
  a1 : ¬ HardToAssess w

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .old
    cause := .inheritance
    evidence := [{ kind := .appraisal, amount := 276161200, date := none, own := true, asOf := some 20000101 }]
    sound := fun _ => True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl, rfl, ⟨_, List.mem_singleton.mpr rfl, rfl, rfl, rfl, rfl⟩⟩, ⟨?_⟩⟩
  intro h
  exact h { kind := .appraisal, amount := 276161200, date := none, own := true, asOf := some 20000101 } (List.mem_singleton.mpr rfl) (.general _ rfl trivial (Or.inl ⟨rfl, rfl⟩))

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.Valuation.Cases.C83Nu480
