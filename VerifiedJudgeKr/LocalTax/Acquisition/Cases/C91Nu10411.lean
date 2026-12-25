import VerifiedJudgeKr.LocalTax.Acquisition.Rules

/-!
# 대법원 1992-05-12 선고 91누10411 (취득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1992-05-12_91누10411.md` (sha256 `b406306ddf33239c…`).
문장 대장: `docs/acq7/ledger/91누10411.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Acquisition.Cases.C91Nu10411

namespace I1

/-!
## 쟁점 91누10411-1 — hold-out(사후 검증)

법원의 결론: 다툼이 된 행위로 취득세 납세의무가 성립한다
[s15] 원문: "법리를 오해한 위법이 있다고 할 것이고"

**미증명** (other): 다툼은 명의신탁해지를 원인으로 한 지분이전이 공유물분할(비과세)인지이다. 원인을 nomineeRecovery로 두는 것이 곧 그 판단이라 전제로 받지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "1990.9.14. 각 지분이전등기를 마침으로써" -/
  f1 : w.subject = .property
  /-- [s10] 원문: "1990.9.14. 각 지분이전등기를 마침으로써" -/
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

end VJK.LocalTax.Acquisition.Cases.C91Nu10411
