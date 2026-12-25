import VerifiedJudgeKr.NTS.GoodFaith.Rules

/-!
# 대법원 1997-03-20 선고 95누18383 (증여세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1997-03-20_95누18383.md` (sha256 `82384d5a3649c266…`).
문장 대장: `docs/nts15/ledger/95누18383.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.GoodFaith.Cases.C95Nu18383

namespace I1

/-!
## 쟁점 95누18383-1 — hold-out(사후 검증)

법원의 결론: 원칙 위반이 아니다
[s22] 원문: "신의성실의 원칙이나 금반언의 원칙에 위반되는 것이라 할 수는 없다"

**미증명** (rule_gap): 모순 행태에는 뒤늦은 다툼 말고 토지거래허가를 잠탈한 등기가 있고, 이것이 심한 배신행위인지가 다수·반대의견의 다툼이다. 잠탈 등기를 다루는 규칙이 없다(다수의견 s21·s25는 원상복구 여부와 벌칙을 말할 뿐이다).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s7] 원문: "증여를 원인으로 한 소유권이전등기를 마친 사실" -/
  f1 : w.betrayalGrounds = [.evasiveRegistration, .laterContest]

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    betrayalGrounds := [.evasiveRegistration, .laterContest] }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.GoodFaith.Cases.C95Nu18383
