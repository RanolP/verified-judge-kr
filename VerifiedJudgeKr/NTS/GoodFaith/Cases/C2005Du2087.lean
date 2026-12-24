import VerifiedJudgeKr.NTS.GoodFaith.Rules

/-!
# 대법원 2007-06-28 선고 2005두2087 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2007-06-28_2005두2087.md` (sha256 `487ae675244ded66…`).
문장 대장: `docs/nts15/ledger/2005두2087.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.GoodFaith.Cases.C2005Du2087

namespace I1

/-!
## 쟁점 2005두2087-1 — 보정용

법원의 결론: 원칙 위반이 아니다
[s16] 원문: "신의성실의 원칙에 관한 법리오해 등의 위법이 있다고 할 수 없다"

**미증명** (other): [순환-B] 법령상 제한 때문에 명의만 원고로 등기한 것(s9)과 뒤늦은 명의신탁 주장이 함께 살펴졌다. 뒤늦은 다툼은 법리로 배제되지만 제한을 피한 등기를 다루는 규칙이 없어 판단에 기댄다(95누18383과 같은 처리).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s16] 원문: "소유명의만을 자신에게 등기해 놓고 법인세 및 부가가치세를 신고·납부하여 오다가" -/
  f1 : w.betrayalGrounds = [.evasiveRegistration, .laterContest]

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s16] 원문: "이를 신의성실의 원칙이나 조세정의에 어긋나는 것이라고 보기 어렵다" -/
  a1 : ¬ w.severe .evasiveRegistration

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    betrayalGrounds := [.evasiveRegistration, .laterContest] }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.GoodFaith.Cases.C2005Du2087
