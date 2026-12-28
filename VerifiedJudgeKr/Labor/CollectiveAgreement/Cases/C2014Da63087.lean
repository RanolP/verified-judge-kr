import VerifiedJudgeKr.Labor.CollectiveAgreement.Rules

/-!
# 대법원 2017-06-19 선고 2014다63087 (택시부가세환급금)

원문: precedent-kr `민사/대법원/대법원_2017-06-19_2014다63087.md` (sha256 `cfb58652ef5d88d5…`).
문장 대장: `docs/cba32/ledger/2014다63087.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.CollectiveAgreement.Cases.C2014Da63087

namespace I1

/-!
## 쟁점 2014다63087-1 — 검증용(사후 검증)

법원의 결론: 그 조항이 더는 근로관계를 규율하지 않는다
[s46] 원문: "1995년도 또는 1996년도 임금협정의 효력이 그 후에 새로 체결된 노사합의의 효력발생일 이후에도 그대로 미친다고 보기 어렵다"

**미증명** (other): 순환: 1995·1996년 임금협정의 효력이 2005. 6. 노사합의로 끊겼는지가 바로 다툰 점이다(원심은 유지된다고 보았고 s46·s47에서 뒤집혔다). s45의 사실은 부가가치세 경감세액을 별도의 수당으로 주기로 합의했다는 데까지이고, 종전 조항이 바뀌었다(after = replaced)는 것은 법원의 평가라 전제로 받지 않았다. 종전 협정의 실효를 인정한 구절도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "1995년도 임금협정을 체결하면서 그 부칙에 ‘부가가치세 경감세액 중 직접수혜분은 임금에 포함하여 계산하였고" -/
  f1 : w.clause = some .wage

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ∃ c, w.clause = some c ∧ Individual c := by
  exact ⟨_, hf.f1, Or.inl rfl⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    clause := some .wage }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Labor.CollectiveAgreement.Cases.C2014Da63087
