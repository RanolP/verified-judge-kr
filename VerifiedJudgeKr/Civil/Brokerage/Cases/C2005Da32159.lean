import VerifiedJudgeKr.Civil.Brokerage.Rules

/-!
# 대법원 2007-12-20 선고 2005다32159 (약정금)

원문: precedent-kr `민사/대법원/대법원_2007-12-20_2005다32159.md` (sha256 `da205611092070fb…`).
원심: 제주지방법원 2005-05-11 선고 2005나305, precedent-kr `민사/하급심/제주지방법원_2005-05-11_2005나305.md` (sha256 `4532d2275a211214…`).
문장 대장: `docs/broker33/ledger/2005다32159.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Brokerage.Cases.C2005Da32159

namespace I1

/-!
## 쟁점 2005다32159-1 — 보정용

법원의 결론: 보수 약정의 전부 또는 한도를 넘는 부분이 무효다
[s15] 원문: "원고와 피고 사이의 부동산 중개수수료 약정은 부동산중개업법 관련 법령 및 ‘제주도 부동산 중개수수료 및 실비의 기준과 한도 등에 관한 조례’에서 정한 중개수수료의 한도를 초과하는 범위 내에서 무효라는 전제 아래"

이 판결이 스스로 세운 법리로 증명함: excess_void
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "원고와 피고 사이의 부동산 중개수수료 약정" -/
  f1 : w.object = some .realEstate
  /-- [원심 제주지방법원 2005-05-11 선고 2005나305 · a19] 원문: "이 사건 매매계약을 중개하였다"
  상급심이 수긍함: [s15] "원심이 그 채택 증거들을 종합하여 판시 각 사실을 인정한 후" -/
  f2 : w.dealRole = some .intermediary
  /-- [원심 제주지방법원 2005-05-11 선고 2005나305 · a19] 원문: "이 사건 매매계약을 중개하였다"
  상급심이 수긍함: [s15] "원심이 그 채택 증거들을 종합하여 판시 각 사실을 인정한 후" -/
  f3 : w.stage = some .forming
  /-- [원심 제주지방법원 2005-05-11 선고 2005나305 · a44] 원문: "중개수수료로 이 사건 토지의 소유권을 이전받은 2003. 4. 8. 당시의 이 사건 토지의 시가는 합계 34,840,000원"
  상급심이 수긍함: [s15] "원심이 그 채택 증거들을 종합하여 판시 각 사실을 인정한 후" -/
  f4 : w.feeReceived = some 34840000

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [원심 제주지방법원 2005-05-11 선고 2005나305 · a44] 원문: "이 사건 매매의 중개수수료의 최고한도액은 8,388,000원"
  상급심이 수긍함: [s15] "한도를 초과하는 범위 내에서 무효라는 전제 아래" -/
  a1 : w.capStated = some 8388000

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ExcessVoid w := by
  exact ⟨objectOk_of w hf.f1 (by simp [Obj.Covered]), Or.inl (brokerageAct_of_forming w (objectOk_of w hf.f1 (by simp [Obj.Covered])) hf.f2 hf.f3), 34840000, Or.inr hf.f4, Or.inl ⟨8388000, ha.a1, by decide⟩⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    object := some .realEstate
    dealRole := some .intermediary
    stage := some .forming
    feeReceived := some 34840000
    capStated := some 8388000 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Brokerage.Cases.C2005Da32159
