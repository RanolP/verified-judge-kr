import VerifiedJudgeKr.Property.StateUse.Rules

/-!
# 대법원 1995-02-14 선고 94누5830 (도로점용료부과처분취소)

원문: precedent-kr `일반행정/대법원/대법원_1995-02-14_94누5830.md` (sha256 `467e5abfe76bf1f7…`).
문장 대장: `docs/stateprop72/ledger/94누5830.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Property.StateUse.Cases.C94Nu5830

namespace I1

/-!
## 쟁점 94누5830-1 — 검증용(사후 검증)

법원의 결론: 규칙이 다루지 않는 결론
[s10] 원문: "도로법 소정의 도로점용료 내지 도로점용료 상당 부당이득금의 징수대상이 된다는 취지로 판단한 조치는 정당한 것으로 수긍이 되고"

**미증명** (vocab_gap): 순환: 다툰 점이 지하연결통로가 일반사용인지 원고의 특별사용(점용)인지이다. fixedUse를 법원 판단으로 받으면 그 답을 전제로 받는 것이 된다. 바탕 사실(주된 용도와 기능이 원고 건물에 출입하는 사람들의 통행로)에서 특별사용을 끌어내는 규칙이 없다. 또 결론은 점용료 내지 점용료 상당 부당이득금의 징수대상이라는 것이어서 변상금 대상(Liable)과 다르다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "도로법 소정의 도로점용료 내지 도로점용료 상당 부당이득금의 징수대상" -/
  f1 : w.regime = .road
  /-- [s14] 원문: "훨씬 많은 일반 통행인들이 이 사건 지하연결통로를 이용하고 있다" -/
  f2 : w.use = some .contested

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    regime := .road
    use := some .contested }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Property.StateUse.Cases.C94Nu5830
