import VerifiedJudgeKr.LocalTax.Acquisition.Rules

/-!
# 대법원 2011-01-27 선고 2008두19468 (취득세등 부과처분 취소)

원문: precedent-kr `세무/대법원/대법원_2011-01-27_2008두19468.md` (sha256 `ece34842711860e9…`).
문장 대장: `docs/acq7/ledger/2008두19468.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Acquisition.Cases.C2008Du19468

namespace I1

/-!
## 쟁점 2008두19468-1 — 보정용

법원의 결론: 다툼이 된 행위로 취득세 납세의무가 성립한다
[s16] 원문: "이와 같은 원심의 판단은 정당하고"

**미증명** (rule_gap): 다툼은 도급으로 신축한 건물의 조합원 분양분을 조합과 조합원 중 누가 원시취득했는지이다. 도급 신축의 원시취득자 귀속 법리(재료 제공, 규약·공사계약)가 규칙에 없고 builder는 곧 결론이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "이 사건 건물’이라 한다)에 대하여 사용승인을 받은 사실" -/
  f1 : w.subject = .newBuilding
  /-- [s14] 원문: "사용승인을 받은 사실" -/
  f2 : w.usable

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    subject := .newBuilding
    usable := True }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.Acquisition.Cases.C2008Du19468
