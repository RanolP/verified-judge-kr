import VerifiedJudgeKr.PIT.Rate.Rules

/-!
# 대법원 2010-05-13 선고 2009두23747 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2010-05-13_2009두23747.md` (sha256 `0d1809f5e4036f60…`).
문장 대장: `docs/pit104/ledger/2009두23747.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Rate.Cases.C2009Du23747

namespace I1

/-!
## 쟁점 2009두23747-1 — 보정용

법원의 결론: 처분이 적용한 세율 구분을 적용할 수 없다(위법)
[s27] 원문: "원심의 위와 같은 사실인정과 판단은 정당한 것으로 수긍할 수 있고"

**미증명** (vocab_gap): 법원이 인정한 사실은 부영이 2000. 12. 31. 현재 건물종합 건설업을 하면서 상시근로자 387.2명을 고용하고 있었다는 것이고(s21), 기준은 건물종합 건설업 400명 이내다(s15). 업종과 상시근로자 수를 담는 어휘가 없고 중소기업 해당(sme)을 사실에서 끌어내는 규칙도 없다. '부영이 중소기업에 해당한다'고 직접 말하는 판단 구절도 없어 sme를 판단 전제로 받지 않았다. 또 처분이 주식 일반세율을 적용했다는 것(applied = .shareGeneral)을 말하는 구절도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s32] 원문: "이 사건 주식의 양도는 2001. 12. 27. 1회 있었고" -/
  f1 : w.transferDate = some 20011227
  /-- [m4] 원문: "구 소득세법(2001. 12. 31. 법률 제6557호로 개정되기 전의 것) 제104조 제1항 제4호 (나)목" -/
  f2 : w.lawBefore = some 6557

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Since w 19910101 ∧ Before w 20160101 13558 := by
  constructor <;> simp [Since, Before, hf.f1]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    transferDate := some 20011227
    lawBefore := some 6557 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Rate.Cases.C2009Du23747
