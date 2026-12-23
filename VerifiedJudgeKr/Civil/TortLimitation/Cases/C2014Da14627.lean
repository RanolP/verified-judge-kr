import VerifiedJudgeKr.Civil.TortLimitation.Rules

/-!
# 대법원 2015-12-23 선고 2014다14627 (손해배상(기))

원문: precedent-kr `민사/대법원/대법원_2015-12-23_2014다14627.md` (sha256 `90d324f5e06a60f0…`).
문장 대장: `docs/tort766/ledger/2014다14627.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.TortLimitation.Cases.C2014Da14627

namespace I1

/-!
## 쟁점 2014다14627-1 — 검증용(사후 검증)

법원의 결론: 시효가 완성되어 청구권이 소멸했다
[s16] 원문: "이 사건에서 원고들의 권리행사가 6월 이상 지연될 수밖에 없는 특별한 사정이 있었다고 보기는 어렵고"

**미증명** (no_facts): Lapsed w에는 불법행위를 한 날(또는 안 날)과 소 제기일이 필요한데 이 법원은 사고일도 소 제기일도 적지 않았다(원심 사정 소개 s12에 '사고일로부터 50여 년', '통보를 받은 때로부터 1년 4개월 정도 지난 시점'이라는 어림만 있고, 기산점을 사고일로 본다는 판단 구절도 없다. 시효 완성은 s7 법리 문장의 전제로만 나온다). LateAfterRelief w는 신뢰 부여일부터 3년을 넘긴 행사여야 하는데 이 사건은 통보 뒤 6개월은 넘겼으나 3년 안이다. 법원이 실제로 판단한 것(6개월을 넘겼고 연장할 특수한 사정이 없어 상당한 기간 내 행사가 아니다)을 나타내는 허용 목표가 없다. 신뢰 부여(w.trustGivenOn)는 원심 판단(s11)일 뿐이고 이 법원이 수긍하는 구절이 없어 옮기지 않았다. 피고가 국가라는 점도 당사자 표시(s2) 말고는 인정사실 구절이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "원고들은 망인의 사망원인을 통보받은 날로부터 민법상 시효정지의 경우에 준하는 6월 내에 손해배상청구권을 행사하지 않았는데, 이와 관련하여 망인의 군복무 중 사망 피해의 보상을 위한 특별법의 제정이나 기타 개별 조치가 이루어질 것이라고 기대할 만한 사정이 없었을 뿐 아니라, 피고 측 담당자가 2009. 12.경 원고들에게 망인의 사망원인을 알려줄 당시" -/
  f1 : ∀ c, w.claimDate = some c → 20100601 < c

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s16] 원문: "이 사건에서 원고들의 권리행사가 6월 이상 지연될 수밖에 없는 특별한 사정이 있었다고 보기는 어렵고" -/
  a1 : ¬ w.specialDelay

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  World.base

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.TortLimitation.Cases.C2014Da14627
