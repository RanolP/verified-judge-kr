import VerifiedJudgeKr.VAT.Supply.Rules

/-!
# 대법원 1995-11-07 선고 95누92 (종합소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1995-11-07_95누92.md` (sha256 `17c6f5361a019b47…`).
문장 대장: `docs/vat6/ledger/95누92.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.Supply.Cases.C95Nu92

namespace I1

/-!
## 쟁점 95누92-1 — hold-out(사후 검증)

법원의 결론: 과세되는 재화의 공급이다
[s11] 원문: "원심의 위와 같은 사실 인정과 판단은 수긍이 되고"

**미증명** (rule_gap): 다툼은 부동산매매업인지다. 여러 해에 걸친 92회 취득·67회 양도는 인정되지만 법원은 사회통념상 계속·반복성으로 판단했고, 과세기간별 횟수가 없어 횟수 기준에 넣을 수 없다. 계속·반복성을 끌어내는 기준이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "대지 및 건물을 4회 양도" -/
  f1 : w.object = some .building

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    object := some .building }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I5

/-!
## 쟁점 95누92-5 — hold-out(사후 검증)

법원의 결론: 과세되는 재화의 공급이다
[s29] 원문: "이 사건 제2 건물이 부가가치세의 부과대상에 해당한다고 한 판단은 정당"

**미증명** (no_facts): 제2 건물의 신축·임대·양도 경위와 양수인·양도 내용이 판결문에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s29] 원문: "이 사건 제2 건물" -/
  f1 : w.object = some .building

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    object := some .building }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I5

end VJK.VAT.Supply.Cases.C95Nu92
