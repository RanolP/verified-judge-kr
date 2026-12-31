import VerifiedJudgeKr.Property.StateUse.Rules

/-!
# 대법원 2014-09-04 선고 2012두5688 (채무부존재확인)

원문: precedent-kr `일반행정/대법원/대법원_2014-09-04_2012두5688.md` (sha256 `ae809b24060ffff7…`).
문장 대장: `docs/stateprop72/ledger/2012두5688.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Property.StateUse.Cases.C2012Du5688

namespace I1

/-!
## 쟁점 2012두5688-1 — 검증용(사후 검증)

법원의 결론: 부당이득금으로 변제된 금액만큼만 변상금이 소멸하여 나머지를 독촉할 수 있다
[s18] 원문: "나머지 변상금 및 연체료에 관하여 내린 이 사건 처분은 위법하지 않다고 할 것이다"

이 판결이 스스로 세운 법리로 증명함: concurrent_claims
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "국유재산법" -/
  f1 : w.regime = .state
  /-- [s15] 원문: "종래의 부과처분에 의한 전체 변상금 중 나머지 원금 7,868,825원과 연체료 4,800,311원 합계 12,669,136원을 2011. 12. 26.까지 납부하라는 내용의 독촉처분" -/
  f2 : w.demandsRemainder = true
  /-- [s13] 원문: "부당이득금 및 변제일까지의 지연손해금으로 24,419,417원(이하 ‘이 사건 변제금’이라 한다)을 지급하였다" -/
  f3 : w.civilPaid = some 24419417
  /-- [s18] 원문: "이를 원래의 변상금 액수에서 공제하였으나" -/
  f4 : w.surchargeCredited = some 24419417

theorem holding (w : World) (hf : Findings w) : RemainderDue w := by
  exact ⟨hf.f1, hf.f2, 24419417, 24419417, hf.f3, hf.f4, by decide⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    regime := .state
    demandsRemainder := true
    civilPaid := some 24419417
    surchargeCredited := some 24419417 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Property.StateUse.Cases.C2012Du5688
