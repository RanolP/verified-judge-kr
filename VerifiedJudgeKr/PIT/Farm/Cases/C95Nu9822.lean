import VerifiedJudgeKr.PIT.Farm.Rules

/-!
# 대법원 1997-07-08 선고 95누9822 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1997-07-08_95누9822.md` (sha256 `ff0e42c875e0df35…`).
문장 대장: `docs/farm69/ledger/95누9822.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Farm.Cases.C95Nu9822

namespace I1

/-!
## 쟁점 95누9822-1 — hold-out(사후 검증)

법원의 결론: 비과세·감면 요건을 갖추지 못했다(제외 사유 해당 포함)
[s10] 원문: "영 제14조 제3항 제1호가 헌법상의 평등원칙과 소득세법상의 8년 이상 자경농지 비과세제도의 취지에 반하는 무효의 것이라고 볼 수는 없다"

**미증명** (no_facts): 법원은 편입 제외 조항(시행령 제14조 제3항 제1호)이 무효가 아니라는 법률 판단만 했다. 판결문에 이 사건 토지가 주거지역 등에 편입된 날, 양도일을 인정한 구절이 없어 ZoneExcluded w(편입일부터 1년 경과, 1990. 1. 1. 이후 양도)를 끌어낼 수 없다. 원고가 조항의 무효를 다투었다는 데서 그 적용 사실을 미루어 짐작하지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 소득세법(1990. 12. 31. 법률 제4281호로 개정되기 전의 것) 제5조 제6호 (라)목" -/
  f1 : w.basis = .pit5d
  /-- [m1] 원문: "구 소득세법시행령(1990. 5. 1. 대통령령 제12994호로 개정되기 전의 것) 제14조 제3항 제1호" -/
  f2 : w.decreeBefore = some 12994

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := .pit5d
    decreeBefore := some 12994 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Farm.Cases.C95Nu9822
