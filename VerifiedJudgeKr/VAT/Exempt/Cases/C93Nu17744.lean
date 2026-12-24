import VerifiedJudgeKr.VAT.Exempt.Rules

/-!
# 대법원 1993-12-24 선고 93누17744 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1993-12-24_93누17744.md` (sha256 `c18686bbf944723b…`).
문장 대장: `docs/vat26/ledger/93누17744.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.Exempt.Cases.C93Nu17744

namespace I1

/-!
## 쟁점 93누17744-1 — hold-out(사후 검증)

법원의 결론: 면세 대상이 아니다
[s9] 원문: "원고의 위 법조에 의한 면세주장을 받아들일 수 없다고 판단하였음은 모두 정당한 것으로 수긍되고"

**미증명** (rule_gap): 테이프·음반과 해설도서 가운데 어느 것이 주된 재화인지는 거래당사자의 목적·의도로 판단한다는 법리뿐이고, 이 거래에서 도서가 부수라는 판단 하나가 곧 결론이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "원고가 비디오테이프 및 오디오테이프와 각기 그 해설도서를 하나의 단위로 판매한 사실" -/
  f1 : w.activity = .recordingBookSet

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    activity := .recordingBookSet }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.Exempt.Cases.C93Nu17744
