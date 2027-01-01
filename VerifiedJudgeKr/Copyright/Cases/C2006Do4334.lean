import VerifiedJudgeKr.Copyright.Rules

/-!
# 대법원 2008-10-09 선고 2006도4334 (저작권법위반)

원문: precedent-kr `형사/대법원/대법원_2008-10-09_2006도4334.md` (sha256 `81e83f9eb69b5a07…`).
문장 대장: `docs/copyright/ledger/2006도4334.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Copyright.Ledger.Cases.C2006Do4334

namespace I1

/-!
## 쟁점 2006도4334-1 — 보정용

법원의 결론: 침해(유죄·책임 인정 방향)
[s14] 원문: "미필적 인식이 있었다고 봄이 상당하고"

**미증명** (rule_gap): 다툼은 침해의 고의와 위법성 인식이다. [s10]의 법리는 "침해 사실의 인식(미필적 포함)으로 충분"까지이고, 저작권자가 있음을 알았다는 것과 면책 문구가 있었다는 것에서 그 인식을 끌어내는 일반 법리는 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "저작권자가 누구인지는 구체적으로 몰랐다 하더라도 적어도 위 사진의 저작권자가 있다는 사실은 알고 있었고" -/
  f1 : w.knewRightHolderExists
  /-- [s14] 원문: "포털사이트인 네이버(www.naver.com) 포토앨범에 전송함" -/
  f2 : w.postedOnline

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    knewRightHolderExists := True
    postedOnline := True }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2006도4334-2 — 보정용

법원의 결론: 비영리 공연·방송 면책 대상이 아님
[s20] 원문: "‘공연 또는 방송’에 포함된다고 할 수도 없다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "포털사이트인 네이버(www.naver.com) 포토앨범에 전송함" -/
  f1 : w.postedOnline
  /-- [s19] 원문: "제9호의2에서, ‘공연’이라 함은" -/
  f2 : w.transmissionDefined

theorem holding (w : World) (hf : Findings w) : NonProfitExemptionInapplicable w := by
  exact .transmission hf.f1 hf.f2

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    postedOnline := True
    transmissionDefined := True }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Copyright.Ledger.Cases.C2006Do4334
