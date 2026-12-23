import VerifiedJudgeKr.Gift.NomineeTrust.Rules

/-!
# 대법원 2006-06-09 선고 2005두14714 (증여세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2006-06-09_2005두14714.md` (sha256 `b08f3dbab3cd9b53…`).
문장 대장: `docs/gift45/ledger/2005두14714.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.NomineeTrust.Cases.C2005Du14714

namespace I1

/-!
## 쟁점 2005두14714-1 — 보정용

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s50] 원문: "이 사건 명의신탁은 조세회피의 목적이 없었다고 단정할 수 없다고 한 원심의 판단에는 심리를 다하지 아니하고 채증법칙에 위배하여 사실을 오인하거나 조세회피목적에 관한 법리를 오해하여 판결 결과에 영향을 미친 위법이 있다고 할 것이고"

**미증명** (court_undetermined): 대법원은 과점주주로서의 제2차 납세의무·간주취득세를 회피할 목적이 있었다고 볼 수 없고(s47) 배당소득 누진세율 적용을 회피할 목적이 있었다고 보기도 어렵다(s48)고 했으나, 조세회피 목적이 없다고 스스로 결론 내지 않고 원심의 심리미진·채증법칙 위배를 이유로 파기환송했다(s50, s51). 조세회피 목적 일반이 없다(¬ w.avoidance)고 말한 구절이 없어 Excepted w를 끌어낼 전제도 없다. 명의개서 사실과 그 날짜를 말하는 구절도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [m2] 원문: "구 상속세 및 증여세법(2002. 12. 18. 법률 제6780호로 개정되기 전의 것) 제41조의2 제1항" -/
  f1 : w.lawBefore = some 6780
  /-- [s27] 원문: "이 사건 주식 48,381주는" -/
  f2 : w.asset = .share

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s28] 원문: "소외 3이 원고 이름으로 취득한 사실" -/
  a1 : w.ownerDiffers

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 6780
    asset := .share
    ownerDiffers := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.NomineeTrust.Cases.C2005Du14714
