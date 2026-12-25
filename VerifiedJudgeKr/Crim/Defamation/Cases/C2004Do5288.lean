import VerifiedJudgeKr.Crim.Defamation.Rules

/-!
# 대법원 2006-10-26 선고 2004도5288 (정보통신망이용촉진및정보보호등에관한법률위반(명예훼손))

원문: precedent-kr `형사/대법원/대법원_2006-10-26_2004도5288.md` (sha256 `e4833e719388e806…`).
문장 대장: `docs/defamation/ledger/2004도5288.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.DefamationLedger.Cases.C2004Do5288

namespace I1

/-!
## 쟁점 2004도5288-1 — 보정용

법원의 결론: 그 죄가 성립하지 않는다
[s33] 원문: "정보통신망 이용촉진 및 정보보호 등에 관한 법률 제61조 제1항 소정의 ‘사람을 비방할 목적’에 관한 법리를 오해하였거나 채증법칙에 위반하여 사실을 오인함으로써 판결 결과에 영향을 미친 위법을 저질렀다고 할 것이다."

**미증명** (rule_gap): [판단만으로 닫힘] 비방 목적 부인은 공공의 이익 판단에 달려 있고 '특별한 사정 없음'을 따로 말하지 않는다. '비방 목적 없음'은 다툼인 요건 이름 그대로다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s23] 원문: "카페 게시판에 게재" -/
  f1 : w.medium = some .internet

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s31] 원문: "공공의 이익을 위하여 한 것으로 보이므로" -/
  a1 : w.publicInterest
  /-- [s31] 원문: "비방할 목적이 있다고 단정할 수는 없다" -/
  a2 : ¬ w.slanderPurpose

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    medium := some .internet
    publicInterest := True
    slanderPurpose := False }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.DefamationLedger.Cases.C2004Do5288
