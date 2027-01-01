import VerifiedJudgeKr.Admin.DevCharge.Rules

/-!
# 대법원 1999-12-16 선고 98두18619 (개발부담금부과처분취소)

원문: precedent-kr `일반행정/대법원/대법원_1999-12-16_98두18619.md` (sha256 `abe6b011f98599d3…`).
문장 대장: `docs/devcharge5/ledger/98두18619.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.DevCharge.Cases.C98Du18619

namespace I1

/-!
## 쟁점 98두18619-1 — 보정용

법원의 결론: 개발부담금 부과 대상 사업의 요건을 갖췄다(또는 다툰 요건을 갖췄다)
[s11] 원문: "그로써 개발부담금의 부과대상인 법 제5조 제1항 제10호 소정의 개발사업은 이미 시행된 것이라고 보아야 할 것이다"

이 판결이 스스로 세운 법리로 증명함: no_physical_work
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "제5조 제1항 제10호, 법시행령(1993. 8. 12. 대통령령 제13956호로 개정되어" -/
  f1 : w.kind = some .landCategory
  /-- [s8] 원문: "원고가 1995. 7. 10. 그 소유의" -/
  f2 : w.permitDate = some 19950710
  /-- [s8] 원문: "1996. 7. 5. 이를 완공한 후" -/
  f3 : w.built = some true
  /-- [s11] 원문: "근린생활시설 건물인 이 사건 건물의 건축으로 공부상 지목이 '대'로 변경되었다는 것이므로" -/
  f4 : w.categoryChanged = some true
  /-- [s11] 원문: "근린생활시설 건물인 이 사건 건물의 건축으로" -/
  f6 : w.buildingUse = some .neighborhood

theorem holding (w : World) (hf : Findings w) : KindMet w := by
  simp [KindMet, ListedBuilding, hf.f1, hf.f2, hf.f3, hf.f4, hf.f6]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    kind := some .landCategory
    permitDate := some 19950710
    built := some true
    categoryChanged := some true
    buildingUse := some .neighborhood }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.DevCharge.Cases.C98Du18619
