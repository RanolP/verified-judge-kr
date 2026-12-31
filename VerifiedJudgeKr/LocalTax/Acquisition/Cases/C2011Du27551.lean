import VerifiedJudgeKr.LocalTax.Acquisition.Rules

/-!
# 대법원 2013-11-28 선고 2011두27551 (취득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2013-11-28_2011두27551.md` (sha256 `a7c586767725b248…`).
원심: 서울고등법원 2011-10-05 선고 2011누7511, precedent-kr `세무/하급심/서울고등법원_2011-10-05_2011누7511.md` (sha256 `db096c13faae89ce…`).
제1심: 수원지방법원 2010-12-30 선고 2010구합13297, precedent-kr `세무/하급심/수원지방법원_2010-12-30_2010구합13297.md` (sha256 `2eeae19c79b56be3…`).
문장 대장: `docs/acq7/ledger/2011두27551.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Acquisition.Cases.C2011Du27551

namespace I1

/-!
## 쟁점 2011두27551-1 — 보정용

법원의 결론: 다툼이 된 행위로 취득세 납세의무가 성립한다
[s15] 원문: "이미 성립한 조세채권의 행사에 영향을 줄 수 없다고 판단한 것은 위 법리에 따른 것으로서 정당하고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "이 사건 토지에 대한 매매대금의 지급을 완료하여" -/
  f1 : w.paidInFull
  /-- [제1심 수원지방법원 2010-12-30 선고 2010구합13297 · b14] 원문: "이 사건 부동산에 대한 위 매매계약의 해제를 요청하였고"
  상급심에서 파기·배척되지 않음: 제1심의 처분 경위(다툼 없는 사실)를 원심이 그대로 인용했고(a11) 대법원도 같은 사실을 전제로 판단했다(s15). -/
  f2 : w.cause = .sale
  /-- [제1심 수원지방법원 2010-12-30 선고 2010구합13297 · b9] 원문: "매매대금은 별지 1. 부과내역 기재 매매대금(이하 ‘이 사건 매매대금’이라 한다)과 같이 정하였다"
  상급심에서 파기·배척되지 않음: 제1심의 처분 경위(다툼 없는 사실)를 원심이 그대로 인용했고(a11) 대법원도 같은 사실을 전제로 판단했다(s15). -/
  f3 : w.buyerParty
  /-- [제1심 수원지방법원 2010-12-30 선고 2010구합13297 · b10] 원문: "원고들은 2008. 9. 10.까지 경기도에 이 사건 매매대금을 전부 지급하였다"
  상급심에서 파기·배척되지 않음: 제1심의 처분 경위(다툼 없는 사실)를 원심이 그대로 인용했고(a11) 대법원도 같은 사실을 전제로 판단했다(s15). -/
  f4 : w.acqDay = some 20080910
  /-- [제1심 수원지방법원 2010-12-30 선고 2010구합13297 · b14] 원문: "원고들과 경기도는 2009. 5. 27."
  상급심에서 파기·배척되지 않음: 제1심의 처분 경위(다툼 없는 사실)를 원심이 그대로 인용했고(a11) 대법원도 같은 사실을 전제로 판단했다(s15). -/
  f5 : w.postDay = some 20090527
  /-- [제1심 수원지방법원 2010-12-30 선고 2010구합13297 · b14] 원문: "위 매매계약을 합의해제하였다"
  상급심에서 파기·배척되지 않음: 제1심의 처분 경위(다툼 없는 사실)를 원심이 그대로 인용했고(a11) 대법원도 같은 사실을 전제로 판단했다(s15). -/
  f6 : w.postEvent = some .agreedRescission
  /-- [s15] 원문: "그 후 원고들이 경기도와의 합의에 의하여 이 사건 토지에 대한 매매계약을 해제하였다고 하더라도" -/
  f7 : w.postAfter = some true

theorem holding (w : World) (hf : Findings w) : Acquired w ∧ ClaimStands w := by
  refine ⟨?_, hf.f7, ?_⟩
  · simp only [Acquired, hf.f2]
    exact Or.inr (Or.inl ⟨hf.f3, Or.inl hf.f1⟩)
  · simp only [hf.f6]
    exact Or.inr (Or.inr ⟨20080910, 20090527, hf.f4, hf.f5, by decide⟩)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    cause := .sale
    buyerParty := True
    paidInFull := True
    acqDay := some 20080910
    postDay := some 20090527
    postEvent := some .agreedRescission
    postAfter := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.Acquisition.Cases.C2011Du27551
