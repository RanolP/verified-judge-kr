import VerifiedJudgeKr.LocalTax.Acquisition.Rules

/-!
# 대법원 2019-10-31 선고 2016두42487 (취득세경정청구거부처분취소)

원문: precedent-kr `세무/대법원/대법원_2019-10-31_2016두42487.md` (sha256 `53b4ac382b2f1eaa…`).
문장 대장: `docs/acq7/ledger/2016두42487.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Acquisition.Cases.C2016Du42487

namespace I1

/-!
## 쟁점 2016두42487-1 — 검증용(사후 검증)

법원의 결론: 다툼이 된 행위로 취득세 납세의무가 성립한다
[s12] 원문: "법리를 오해한 잘못이 없다"

**미증명** (rule_gap): 다툼은 지목변경 간주취득세에 구 지방세특례제한법 제54조 제1항의 경감(관광단지개발 사업시행자)을 적용하는지인데 감면 규칙이 없다. 성립만 따로 보더라도 원고 앞 신탁등기와 지목변경 당시의 소유를 직접 말하는 인정사실 문장이 없고, "납세의무자인 원고"는 결론을 전제한 말이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "이 사건 각 토지의 지목변경으로 인한 가액증가에 따라" -/
  f1 : w.subject = .landCategory

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    subject := .landCategory }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.Acquisition.Cases.C2016Du42487
