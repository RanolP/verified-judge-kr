import VerifiedJudgeKr.Gift.Valuation.Rules

/-!
# 대법원 1984-11-27 선고 84누322 (방위세부과처분취소ㆍ상속세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1984-11-27_84누322.md` (sha256 `ee0507ff9b60a7b1…`).
문장 대장: `docs/inh60/ledger/84누322.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.Valuation.Cases.C84Nu322

namespace I2

/-!
## 쟁점 84누322-2 — hold-out(사후 검증)

법원의 결론: 과세관청의 평가방법이 위법하다
[s28] 원문: "배율방법에 의하여 평가한 가액을 가지고 이 사건 상속재산가액을 평정한 피고 조치가 위법하다고 본 원심판단은 결론에 있어서 정당하며"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [m2] 원문: "구 상속세법 (1981.12.31.법률 제3474호로 개정되기 전의것) 제9조 제1항" -/
  f1 : w.act = some .old
  /-- [s27] 원문: "이 사건 상속재산을 평가하였는바" -/
  f2 : w.cause = .inheritance
  /-- [s27] 원문: "배율방법에 의하여 평가한 가액으로 이 사건 상속재산을 평가하였는바" -/
  f3 : w.method = .supplementary

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s27] 원문: "상속개시 당시의 시가를 산정하기에 어렵지 아니하였던 사정이 엿보이므로" -/
  a1 : ¬ HardToAssess w

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ Lawful w := by
  refine not_lawful_supp_of_market hf.f3 ha.a1 ?_
  intro hd
  have hn := hd.1
  simp [NewLaw, hf.f1] at hn

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .old
    cause := .inheritance
    method := .supplementary
    evidence := [{ kind := .appraisal, amount := 1, date := none, own := true, asOf := some 20000101 }]
    sound := fun _ => True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl, rfl, rfl⟩, ⟨?_⟩⟩
  intro h
  exact h { kind := .appraisal, amount := 1, date := none, own := true, asOf := some 20000101 } (List.mem_singleton.mpr rfl) (.general _ rfl trivial (Or.inl ⟨rfl, rfl⟩))

#assert_no_extra_axioms consistent

end I2

end VJK.Gift.Valuation.Cases.C84Nu322
