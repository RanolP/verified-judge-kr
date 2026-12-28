import VerifiedJudgeKr.Civil.Brokerage.Rules

/-!
# 대법원 1991-04-23 선고 90도1287 (부동산중개업법위반,주택건설촉진법위반)

원문: precedent-kr `형사/대법원/대법원_1991-04-23_90도1287.md` (sha256 `372e25d19f35e2ca…`).
문장 대장: `docs/broker33/ledger/90도1287.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Brokerage.Cases.C90Do1287

namespace I1

/-!
## 쟁점 90도1287-1 — hold-out(사후 검증)

법원의 결론: 금지행위에 해당하지 않는다(죄가 성립하지 않는다)
[s23] 원문: "부동산중개업법 제3조 제2호 소정의 중개대상물인 건물에 해당한다고 보기 어렵다"

**미증명** (no_facts): 판결문이 부동산중개업법의 어느 조항 위반으로 공소가 제기되었는지 말하지 않아 죄의 요건을 펼칠 수 없다. 입주권이 중개대상물이 아니라는 점만 끌어낼 수 있다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s22] 원문: "아파트에 대한 추첨기일에 신청을 하여 당첨이 되면 아파트의 분양예정자로 선정될 수 있는 지위" -/
  f1 : w.object = some .chance
  /-- [s22] 원문: "피고인들이 매매나 전대의 중개를 한 입주권" -/
  f2 : w.dealRole = some .intermediary

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ¬ ObjectOk w ∧ ¬ BrokerageAct w := by
  have h : ¬ ObjectOk w := not_objectOk_of w hf.f1 (by simp [Obj.Covered])
  exact ⟨h, not_brokerageAct_of_object w h⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    object := some .chance
    dealRole := some .intermediary }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 90도1287-2 — hold-out(사후 검증)

법원의 결론: 금지행위에 해당하지 않는다(죄가 성립하지 않는다)
[s28] 원문: "전매 등 권리의 변동이 제한된 부동산에 해당하지 않는다고 판단한 조치에 수긍이 가고"

**미증명** (rule_gap): 법령에 따라 전매 등 권리의 변동이 제한된 부동산의 매매를 중개하는 등의 행위(판결문 표기 제15조 제6항)가 규칙의 죄 목록에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s27] 원문: "전매를 중개한 입주권" -/
  f1 : w.dealRole = some .intermediary

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    dealRole := some .intermediary }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.Brokerage.Cases.C90Do1287
