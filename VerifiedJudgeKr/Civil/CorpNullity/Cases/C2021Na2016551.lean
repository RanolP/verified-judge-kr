import VerifiedJudgeKr.Civil.CorpNullity.Rules

/-!
# 서울고등법원 2021-11-26 선고 2021나2016551 (주식명의개서)

원문: precedent-kr `민사/하급심/서울고등법원_2021-11-26_2021나2016551.md` (sha256 `58f5bc4f2e91fe29…`).
문장 대장: `docs/corpnull429/ledger/2021나2016551.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.CorpNullity.Cases.C2021Na2016551

namespace I1

/-!
## 쟁점 2021나2016551-1 — hold-out(사후 검증)

법원의 결론: 회사에 대한 관계에서 주식 양수인이 주주다
[s72] 원문: "원고는 2014. 6. 2.부터 이 사건 주식의 주주였다고 할 것이다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "2009. 7. 1. 설립된 주식회사" -/
  f1 : w.baseOn = some 20090701
  /-- [s14] 원문: "그 주식에 관하여는 주권이 발행되지 않았다" -/
  f2 : w.certIssued = some false
  /-- [s15] 원문: "2014. 6. 2. 별지 목록 기재 주식" -/
  f3 : w.transferOn = some 20140602
  /-- [s15] 원문: "2014. 6. 2. 별지 목록 기재 주식(이하 ‘이 사건 주식’이라 한다)에 관하여 매매대금을 3억 원으로 정한 ‘주식매매계약서’가 작성되었고" -/
  f4 : w.transferMade = some true

theorem holding (w : World) (hf : Findings w) : HoldsShares w := by
  exact ⟨hf.f4, Or.inl ⟨hf.f2, Or.inl ⟨_, hf.f3, by decide⟩, Or.inl (Or.inr ⟨_, _, hf.f1, hf.f3, by decide⟩)⟩⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    baseOn := some 20090701
    certIssued := some false
    transferOn := some 20140602
    transferMade := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.CorpNullity.Cases.C2021Na2016551
