import VerifiedJudgeKr.VAT.Supply.Rules

/-!
# 대법원 1996-04-26 선고 94누15752 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1996-04-26_94누15752.md` (sha256 `dd3732bed3f95884…`).
문장 대장: `docs/vat6/ledger/94누15752.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.Supply.Cases.C94Nu15752

namespace I1

/-!
## 쟁점 94누15752-1 — hold-out(사후 검증)

법원의 결론: 과세되는 재화의 공급이다
[s12] 원문: "원심의 위와 같은 사실인정과 판단은 정당한 것으로 수긍이 가고"

**미증명** (rule_gap): 다툼은 원고가 시설물을 원시취득해 국가에 이전했는지(재화), 국가에 원시 귀속되어 건설용역만 공급했는지다. '기부'를 인도·양도 원인으로 적으면 소유권 귀속이라는 다툼의 판단이 원인 값에 숨고, 귀속을 사실에서 정하는 규칙이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "양회저장시설을 지어" -/
  f1 : w.object = some .building
  /-- [s10] 원문: "시설물 일체를 국가에 기부한다는 의사를 표시" -/
  f2 : w.date = 19890831

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    object := some .building
    date := 19890831 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.Supply.Cases.C94Nu15752
