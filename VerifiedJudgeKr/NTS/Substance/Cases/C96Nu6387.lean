import VerifiedJudgeKr.NTS.Substance.Rules

/-!
# 대법원 1997-10-10 선고 96누6387 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1997-10-10_96누6387.md` (sha256 `923cb2ac25de971a…`).
문장 대장: `docs/nts14/ledger/96누6387.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Substance.Cases.C96Nu6387

namespace I1

/-!
## 쟁점 96누6387-1 — hold-out(사후 검증)

법원의 결론: 과세처분(또는 과세관청의 처리)이 적법하다
[s10] 원문: "원심의 위와 같은 판단은 정당"

이 판결이 스스로 세운 법리로 증명함: trustee_filing, truster_own_sale
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "소외 1에게 등기명의를 신탁하였다" -/
  f1 : w.nameAgreement
  /-- [s10] 원문: "1/3 지분은 소외 1 명의로 이전등기를 마침" -/
  f2 : .holder ∈ w.titled
  /-- [s10] 원문: "이 사건 토지의 2/3 지분을 모두 양도하고" -/
  f3 : .behind ∈ w.disposed
  /-- [s10] 원문: "산출한 양도소득세 금 279,574,296원씩을 각자 명의로 납부" -/
  f4 : w.filedInHolderName
  /-- [s10] 원문: "1992. 11. 30." -/
  f5 : w.date = some 19921130
  /-- [s10] 원문: "신고·납부불성실가산세를 부과한 이 사건 부과처분" -/
  f6 : w.taxed = some .behind

theorem holding (w : World) (hf : Findings w) : TrusteeFilingNotCounted w := by
  exact ⟨⟨hf.f1, hf.f2, hf.f3, hf.f6⟩, hf.f4⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    titled := [.holder],
    disposed := [.behind],
    nameAgreement := True,
    filedInHolderName := True,
    date := some 19921130,
    taxed := some .behind }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Substance.Cases.C96Nu6387
