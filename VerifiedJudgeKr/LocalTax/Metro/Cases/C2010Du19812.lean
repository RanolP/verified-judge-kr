import VerifiedJudgeKr.LocalTax.Metro.Rules

/-!
# 대법원 2012-03-29 선고 2010두19812 (등록세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2012-03-29_2010두19812.md` (sha256 `e3ad75942fc649a3…`).
문장 대장: `docs/metro13/ledger/2010두19812.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Metro.Cases.C2010Du19812

namespace I1

/-!
## 쟁점 2010두19812-1 — 보정용

법원의 결론: 중과하지 않는다
[s10] 원문: "이 사건 공유물 분할등기는 이 사건 법령에 따른 등록세 중과대상이 아니라고 보아"

이 판결이 스스로 세운 법리로 증명함: partition_registration
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (10개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 지방세법(2010. 1. 1. 법률 제9924호로 개정되기 전의 것) 제131조 제1항" -/
  f1 : w.lawBefore = some 9924
  /-- [m1] 원문: "구 지방세법 시행령(2010. 9. 20. 대통령령 제22395호로 전부 개정되기 전의 것) 제102조 제2항" -/
  f2 : w.decreeBefore = some 22395
  /-- [판결문 전체] 해당 표기가 없다. -/
  f3 : w.decreeAsOf = none
  /-- [s10] 원문: "등록세율의 100분의 300을 적용하여 등록세 7,472,100원과 그에 관한 지방교육세 1,1494,420원을 부과하는 이 사건 처분을 한 사실" -/
  f4 : w.tax = .registration
  /-- [s10] 원문: "이 사건 공유물 분할등기는 이 사건 법령에 따른 등록세 중과대상에 해당한다는 이유로" -/
  f5 : w.basis = .metroCorp
  /-- [s10] 원문: "원고는 2006. 4. 27. 부천시 원미구 약대동 (지번 1 생략)에서 전기공사업 등을 목적으로 설립된 법인으로서" -/
  f6 : w.eventKind = .establishment
  /-- [s10] 원문: "원고는 2006. 4. 27. 부천시 원미구 약대동 (지번 1 생략)에서 전기공사업 등을 목적으로 설립된 법인으로서" -/
  f7 : w.eventDate = some 20060427
  /-- [s10] 원문: "원고가 2009. 6. 4. 이 사건 토지 중 다른 공유자들의 지분에 관하여 원고 명의로 소유권이전등기(이하 ‘이 사건 공유물 분할등기’라 한다)를 마친 사실" -/
  f8 : w.regDate = some 20090604
  /-- [s10] 원문: "서울 강북구 미아동 (지번 2 생략) 임야 1,142㎡(이하 ‘이 사건 토지’라 한다)" -/
  f9 : w.propPlace = some .seoul
  /-- [s10] 원문: "위 토지의 공유자들이 법원의 화해권고결정에 따라 이를 분할하여 그 중 서울 강북구 미아동 (지번 2 생략) 임야 1,142㎡(이하 ‘이 사건 토지’라 한다)를 원고의 단독소유로 하기로 하고" -/
  f10 : w.coOwnerPartition = some true

theorem holding (w : World) (hf : Findings w) : Removed w := by
  exact Or.inr (Or.inr (Or.inl ⟨⟨hf.f5, hf.f4⟩,
    ⟨by simp [decreeHas, hf.f2], Or.inl ⟨20090604, by simp [taxDate, hf.f4, hf.f8], by decide⟩⟩, hf.f6,
    ⟨20060427, 20090604, hf.f7, hf.f8, by decide, by decide⟩, ⟨.seoul, hf.f9, trivial⟩, hf.f10⟩))

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 9924
    decreeBefore := some 22395
    eventDate := some 20060427
    regDate := some 20090604
    propPlace := some .seoul
    coOwnerPartition := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.Metro.Cases.C2010Du19812
