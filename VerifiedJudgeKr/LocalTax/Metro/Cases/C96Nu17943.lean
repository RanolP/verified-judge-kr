import VerifiedJudgeKr.LocalTax.Metro.Rules

/-!
# 대법원 1997-03-28 선고 96누17943 (등록세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1997-03-28_96누17943.md` (sha256 `6cea7c9081bd57b4…`).
문장 대장: `docs/metro13/ledger/96누17943.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Metro.Cases.C96Nu17943

namespace I1

/-!
## 쟁점 96누17943-1 — hold-out(사후 검증)

법원의 결론: 중과한다(중과 처분이 적법하다)
[s17] 원문: "이 사건 건물은 등록세의 중과대상에서 제외되는 도·소매업진흥법의 규정에 의한 도·소매업의 하나인 대규모 소매점에 해당한다고 볼 수 없다고 판단하였음은 정당하고"

**미증명** (no_facts): 법원은 중과 제외 업종(대규모 소매점)에 해당하지 않는다는 점만 판단했다. 중과의 본문 요건(설립·지점 설치·전입 사실과 그 날짜, 부동산 소재지, 취득일·등기일, 처분의 근거 호)을 적은 문장이 판결문에 없어 `Heavy w`를 끌어낼 수 없다. 제외 업종 단서가 적용되지 않는다는 것만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [m3] 원문: "구 지방세법시행령(1994. 12. 31. 대통령령 제14481호로 개정되기 전의 것) 제101조 제1항 제8호" -/
  f1 : w.decreeBefore = some 14481
  /-- [s17] 원문: "이 사건 건물은 등록세의 중과대상에서 제외되는" -/
  f2 : w.tax = .registration

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s17] 원문: "이 사건 건물은 등록세의 중과대상에서 제외되는 도·소매업진흥법의 규정에 의한 도·소매업의 하나인 대규모 소매점에 해당한다고 볼 수 없다고 판단하였음은 정당하고" -/
  a1 : ¬ w.exemptIndustry

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ Exempt w := by
  exact fun e => ha.a1 e.1.1

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    decreeBefore := some 14481 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.Metro.Cases.C96Nu17943
