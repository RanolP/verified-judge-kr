import VerifiedJudgeKr.Labor.CollectiveAgreement.Rules

/-!
# 대법원 2018-09-13 선고 2017두40655 (교섭대표노동조합공정대표의무위반시정재심신청판정취소)

원문: precedent-kr `일반행정/대법원/대법원_2018-09-13_2017두40655.md` (sha256 `3196678ce203a446…`).
문장 대장: `docs/cba32/ledger/2017두40655.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.CollectiveAgreement.Cases.C2017Du40655

namespace I1

/-!
## 쟁점 2017두40655-1 — 검증용(사후 검증)

법원의 결론: 공정대표의무를 위반했다
[s15] 원문: "공정대표의무 위반이라고 판단하였다"

**미증명** (other): 순환: 다르게 대한 데에 합리적 이유가 있는지(justified)가 바로 다툰 점이고, 법원의 "합리적 이유 없이 차별" 판단을 전제로 받으면 결론을 되풀이하게 된다. 사무실 법리(OfficeDenied)로도 끌어낼 수 없다: 다른 노동조합에 주지 않은 까닭으로 사용자 쪽이 든 사정(물리적 한계·비용 부담·일시적 이용 기회)을 말하는 인정 구절이 없고, 그런 말은 일반 법리 문장에만 있다. 또 이 판결문의 인정·판단 구절은 그 다른 노동조합이 교섭창구 단일화 절차에 참여했다고 직접 말하지 않는다(participated 없음).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "교섭대표노동조합에만 노동조합 사무실을 제공하는 것을 내용으로 하여 체결한 단체협약 조항" -/
  f1 : w.treatment = some .office
  /-- [s15] 원문: "교섭대표노동조합에만 노동조합 사무실을 제공하는 것을 내용으로 하여 체결한 단체협약 조항" -/
  f2 : w.differed = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    treatment := some .office
    differed := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Labor.CollectiveAgreement.Cases.C2017Du40655
