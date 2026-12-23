import VerifiedJudgeKr.PIT.Rate.Rules

/-!
# 대법원 1985-10-22 선고 85누310 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1985-10-22_85누310.md` (sha256 `d757912c611ad7f6…`).
문장 대장: `docs/pit104/ledger/85누310.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Rate.Cases.C85Nu310

namespace I2

/-!
## 쟁점 85누310-2 — hold-out(사후 검증)

법원의 결론: 처분이 적용한 세율 구분을 적용할 수 없다(위법)
[s19] 원문: "이 사건에 있어서와 같이 명의신탁에 의하여 소유권이전등기가 경료된 양도자산은 미등기양도자산으로 중과세율 적용의 대상이 아니라고 풀이할 것이다"

**미증명** (no_facts): 처분이 미등기양도자산의 중과세율을 적용했다는 것(w.applied = .unregistered)을 말하는 구절이 없다. 판결문은 피고의 상고논지(s20, 주장)와 법원의 해석(s19)만 적고 처분 내용을 적지 않았다. 등기(명의수탁자 명의)는 인정사실이 있어 미등기양도자산이 아니라는 부분(¬ Unregistered w)만 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "그 소유권이전등기도 역시 위 이성운 명의로 경료하였다가" -/
  f1 : w.reg = .nominee
  /-- [s9] 원문: "1979.4.4 다시 이를 소외 태양관광여행주식회사에 금 175,000,000원에 매매한 사실" -/
  f2 : w.transferDate = some 19790404
  /-- [s9] 원문: "서울특별시 도봉구 창동 710의 3 대 3507.1평방미터" -/
  f3 : w.asset = .realEstate

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ¬ Unregistered w := by
  exact not_unregistered_of_registered w (Or.inr hf.f1)

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    reg := .nominee
    transferDate := some 19790404
    asset := .realEstate }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.PIT.Rate.Cases.C85Nu310
