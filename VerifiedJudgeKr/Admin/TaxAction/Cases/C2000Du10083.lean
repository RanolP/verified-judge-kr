import VerifiedJudgeKr.Admin.TaxAction.Rules

/-!
# 대법원 2001-12-27 선고 2000두10083 (양도소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2001-12-27_2000두10083.md` (sha256 `f5c2515e5f429131…`).
문장 대장: `docs/adm19/ledger/2000두10083.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.TaxAction.Ledger.Cases.C2000Du10083

namespace I1

/-!
## 쟁점 2000두10083-1 — 보정용

법원의 결론: 대상이 될 수 없어 소가 부적법하다
[s11] 원문: "원고의 이 사건 소 중 양도차익예정결정의 취소를 구하는 부분은 위 1998. 1. 4. 자 증액경정처분에 흡수되어 소멸된 처분을 쟁송의 대상으로 삼은 것으로 부적법하다"

이 판결이 스스로 세운 법리로 증명함: absorb, whole_year
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "원고의 이 사건 소 중 양도차익예정결정의 취소를 구하는 부분" -/
  f1 : w.act = some (.determination .first)
  /-- [s11] 원문: "피고는 1996. 12. 16. 이 사건 양도차익예정결정을 한 사실" -/
  f2 : w.firstProvisional = some true
  /-- [s11] 원문: "원고가 1996. 4. 4. 부산 강서구 (주소 1 생략) 제방 331㎡ 등 10필지 토지(이하 '이 사건 토지'라 한다)를 부산광역시에 양도한 것" -/
  f3 : w.first.objects = [1]
  /-- [s11] 원문: "위 토지 모두에 대한 양도소득세의 과세표준 및 세액을 산출하여 1996년 귀속 양도소득세를 증액결정하여 부과·고지" -/
  f4 : w.second.objects = [1, 2]
  /-- [s11] 원문: "원고가 1996. 4. 4. 부산 강서구" -/
  f5 : w.first.year = some 1996
  /-- [s11] 원문: "1996년 귀속 양도소득세를 증액결정" -/
  f6 : w.second.year = some 1996

theorem holding (w : World) (hf : Findings w) : Barred w := by
  exact .absorbed hf.f1 (.wholeYear 1996 hf.f2 hf.f5 hf.f6 (by simp [hf.f3]) (by simp [hf.f3, hf.f4]))

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some (.determination .first)
    firstProvisional := some true
    first := { objects := [1], year := some 1996 }
    second := { objects := [1, 2], year := some 1996 } }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.TaxAction.Ledger.Cases.C2000Du10083
