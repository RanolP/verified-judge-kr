import VerifiedJudgeKr.VAT.Supply.Rules

/-!
# 대법원 2023-05-18 선고 2018두33005 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2023-05-18_2018두33005.md` (sha256 `606d76afc1f58080…`).
문장 대장: `docs/vat6/ledger/2018두33005.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.Supply.Cases.C2018Du33005

namespace I3

/-!
## 쟁점 2018두33005-3 — 검증용(사후 검증)

법원의 결론: 과세되는 재화의 공급이다
[s37] 원문: "부가가치세법상 사업의 포괄적 양도에 관한 법리를 오해하는 등의 잘못이 없다"

**미증명** (rule_gap): 다툼은 사업의 포괄적 양도인지다. 대법원은 원심의 '판시와 같은 이유'만 들어 승계·미승계 사실이 없다. 사업양도가 아니라고 끌어낼 사실이 없고 그 판단을 전제로 받으면 곧 결론이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "방송사업 등을 영위하는 내국법인 사업자" -/
  f1 : w.business = some .otherTaxable
  /-- [s36] 원문: "국내 라이선스를 주식회사 엠비씨플레이비에 양도한 것" -/
  f2 : w.object = some .intangible
  /-- [s36] 원문: "엠비씨플레이비에 양도한 것" -/
  f3 : w.cause = some .transfer
  /-- [s36] 원문: "원고가 멕시코 본사로부터 취득한" -/
  f4 : w.actor = some .supplier

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Transferred w := by
  exact ⟨hf.f4, _, hf.f3, trivial⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    business := some .otherTaxable
    object := some .intangible
    cause := some .transfer
    actor := some .supplier }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

namespace I4

/-!
## 쟁점 2018두33005-4 — 검증용(사후 검증)

법원의 결론: 재화의 공급이 아니다
[s46] 원문: "원고가 이 사건 상업시설을 공급하였음을 전제로 이 사건 금원에 대해 부가가치세를 부과한 부분은 위법하다"

이 판결이 스스로 세운 법리로 증명함: trustee_supplier
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s43] 원문: "한국토지신탁은 민주산업개발 주식회사(이하 ‘민주산업개발’이라 한다)에 이 사건 상업시설을 일괄매각하였고" -/
  f1 : w.actor = some .trustee
  /-- [s46] 원문: "2009년 제1기" -/
  f2 : w.date < 20180101

theorem holding (w : World) (hf : Findings w) : ¬ Supplied w := by
  exact not_supplied_of_actor hf.f1 (by decide) (fun _ => hf.f2)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    actor := some .trustee
    date := 20090101 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I4

end VJK.VAT.Supply.Cases.C2018Du33005
