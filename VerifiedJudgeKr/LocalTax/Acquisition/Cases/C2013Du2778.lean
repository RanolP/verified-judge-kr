import VerifiedJudgeKr.LocalTax.Acquisition.Rules

/-!
# 대법원 2013-06-28 선고 2013두2778 (취득세등 부과처분 취소)

원문: precedent-kr `세무/대법원/대법원_2013-06-28_2013두2778.md` (sha256 `902ca8431884e049…`).
문장 대장: `docs/acq7/ledger/2013두2778.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Acquisition.Cases.C2013Du2778

namespace I1

/-!
## 쟁점 2013두2778-1 — 보정용

법원의 결론: 다툼이 된 행위로 취득세 납세의무가 성립한다
[s17] 원문: "이미 성립한 취득세 납세의무에 미치는 영향 등에 관한 법리를 오해하여 판단을 그르친 것이다"

**미증명** (other): 다툼은 처분 뒤의 착오 취소가 실질상 합의해제인지(계약 취소의 소급효 배제)이다. 그 판단(¬contractVoid)은 곧 결론이고, 이를 빼고 증명하면 다툼 없이 성립한다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "이 사건 토지를 증여받아" -/
  f1 : w.subject = .property
  /-- [s10] 원문: "증여를 원인으로 한 소유권이전등기를 마친" -/
  f2 : w.registeredOwn

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    subject := .property
    registeredOwn := True }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.Acquisition.Cases.C2013Du2778
