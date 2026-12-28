import VerifiedJudgeKr.Admin.DevCharge.Rules

/-!
# 대법원 1993-10-08 선고 93누10996 (개발부담금부과처분취소)

원문: precedent-kr `일반행정/대법원/대법원_1993-10-08_93누10996.md` (sha256 `83ffcd543681eddf…`).
문장 대장: `docs/devcharge5/ledger/93누10996.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.DevCharge.Cases.C93Nu10996

namespace I1

/-!
## 쟁점 93누10996-1 — 보정용

법원의 결론: 그 쟁점의 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s9] 원문: "그 소명시기에 관한 법리를 오해한 위법이 있다고 할 것이니"

**미증명** (court_undetermined): 소송에서도 매입가격을 소명할 수 있다고 하여 원심을 파기했을 뿐, 원고가 주장한 매입가격 612,270,000원이 인정되는지는 말하지 않고 다시 심리하게 했다. 가격이 소명되면 매입가액으로 산정한다는 것만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 개발이익환수에관한법률(1993.6.11.법률 제4563호로 개정되기 전의것) 제10조 제3항" -/
  f1 : w.priceRegime = some .y1989

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.priceShown = some true → ActualPriceBase w := by
  intro h
  simp [ActualPriceBase, h, hf.f1]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    priceRegime := some .y1989 }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.DevCharge.Cases.C93Nu10996
