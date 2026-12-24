import VerifiedJudgeKr.LocalTax.PropertyClass.Rules

/-!
# 대법원 1993-07-27 선고 91누10985 (종합토지세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1993-07-27_91누10985.md` (sha256 `97fe1409fae2966b…`).
문장 대장: `docs/ltx106/ledger/91누10985.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.PropertyClass.Cases.C91Nu10985

namespace I1

/-!
## 쟁점 91누10985-1 — hold-out(사후 검증)

법원의 결론: 과세관청이 적용한 구분이 적법하다(파기환송은 그 방향)
[s8] 원문: "662㎡를 초과하는 부분에 관하여 분리과세표준으로 분리과세한 이 사건 처분을 적법하다고 판단하였는 바, 원심의 사실인정과 판단은 기록과 관계법령에 비추어 정당"

**미증명** (no_facts): 영 제13033호(1990. 6. 29., 1990. 6. 1.부터 적용)부터 고율 분리과세 주택 부속토지에서 내무부령이 정하는 농가를 뺀다. 이 과세기준일(1990. 6. 1.)에 적용되는데 농가가 아니라는 사실이나 판단 문장이 판결에 없다. 당사자가 다툰 요건은 아니다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "종합토지세 과세기준일인 1990. 6. 1.현재" -/
  f1 : w.taxDate = 19900601
  /-- [s8] 원문: "서울 도봉구" -/
  f2 : w.inSpecialCity = true
  /-- [s8] 원문: "위 3필지의 주위에 담장을 설치하여 이를 위 주택의 편의를 위하여 사실상 사용하고 있다" -/
  f3 : w.enclosedWithHouse = true
  /-- [s8] 원문: "대 350㎡, (주소 2 생략) 대 350㎡, (주소 3 생략) 대 291㎡" -/
  f4 : w.areaM2 = some 991

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.farmHouse = some false → SepHouseExcess w := by
  intro hn
  exact ⟨by rw [hf.f1]; decide, hf.f2, hf.f3, ⟨991, hf.f4, by omega⟩, Or.inr hn⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    taxDate := 19900601
    inSpecialCity := true
    enclosedWithHouse := true
    areaM2 := some 991 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.PropertyClass.Cases.C91Nu10985
