import VerifiedJudgeKr.Civil.Brokerage.Rules

/-!
# 대법원 2015-01-29 선고 2012다74342 (손해배상(기))

원문: precedent-kr `민사/대법원/대법원_2015-01-29_2012다74342.md` (sha256 `dc97e4fad645bd0f…`).
문장 대장: `docs/broker33/ledger/2012다74342.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Brokerage.Cases.C2012Da74342

namespace I1

/-!
## 쟁점 2012다74342-1 — 검증용(사후 검증)

법원의 결론: 주의의무 위반이 없다
[s11] 원문: "피고들에게 이 사건 조합의 설립 여부에 관한 설명의무 위반이 있다고 할 수 없다"

**미증명** (rule_gap): 의뢰인이 조합의 설립인가가 없음을 이미 알았거나 알 수 있었다는 이유로 설명의무 위반을 부정했는데, 규칙에는 의뢰인이 이미 안 사항에 관한 예외가 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s7] 원문: "조합원으로 가입하는 계약을 중개함에 있어" -/
  f1 : w.dealRole = some .intermediary
  /-- [s10] 원문: "이 사건 조합과 가입계약을 맺으면서" -/
  f2 : w.clientSide = some .acquirer

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    dealRole := some .intermediary
    clientSide := some .acquirer }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2012다74342-2 — 검증용(사후 검증)

법원의 결론: 주의의무 위반이 없다
[s12] 원문: "그에 따른 영향까지 설명하여야 할 의무가 있다고는 볼 수 없다"

**미증명** (vocab_gap): 순환: 정비예정구역에 포함되었는지와 그 영향이 설명할 사항인지가 바로 쟁점이라 ¬ dutyItem을 전제로 받을 수 없다. 이 사항을 공법상 이용제한(restriction)으로 옮기면 규칙은 설명할 사항이라고 보아 법원과 어긋나고, 아직 구역이 지정되지 않은 단계의 계획을 가리키는 어휘가 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s7] 원문: "조합원으로 가입하는 계약을 중개함에 있어" -/
  f1 : w.dealRole = some .intermediary
  /-- [s10] 원문: "이 사건 조합과 가입계약을 맺으면서" -/
  f2 : w.clientSide = some .acquirer

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    dealRole := some .intermediary
    clientSide := some .acquirer }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 2012다74342-3 — 검증용(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s13] 원문: "고지할 의무를 부담하는지 여부와 그러한 의무를 위반하였는지 여부를 판단하였어야 한다"

**미증명** (court_undetermined): 조합 설립이나 사업이 무산될 위험을 확인·조사하여 고지할 의무와 그 위반은 원심이 심리하지 않았다며 파기환송했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s7] 원문: "조합원으로 가입하는 계약을 중개함에 있어" -/
  f1 : w.dealRole = some .intermediary
  /-- [s10] 원문: "이 사건 조합과 가입계약을 맺으면서" -/
  f2 : w.clientSide = some .acquirer

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    dealRole := some .intermediary
    clientSide := some .acquirer }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.Civil.Brokerage.Cases.C2012Da74342
