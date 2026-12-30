import VerifiedJudgeKr.Civil.Brokerage.Rules

/-!
# 대법원 2012-11-15 선고 2012도4542 (공인중개사의업무및부동산거래신고에관한법률위반)

원문: precedent-kr `형사/대법원/대법원_2012-11-15_2012도4542.md` (sha256 `aa12a4708c939383…`).
문장 대장: `docs/broker33/ledger/2012도4542.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Brokerage.Cases.C2012Do4542

namespace I1

/-!
## 쟁점 2012도4542-1 — 보정용

법원의 결론: 금지행위에 해당하지 않는다(죄가 성립하지 않는다)
[s35] 원문: "‘중개사무소등록증의 대여행위’를 한 것으로 볼 수 없다"

**미증명** (vocab_gap): 순환: 무자격자가 한 일이 공인중개사의 업무인지가 다투어진 점이어서 그 부정(outsiderWorked, 중개행위 아님)을 전제로 받을 수 없다. 법원이 든 사정(손실 보장 약정, 수수료 약정이 없음, 분양권 전매 사업에 투자)을 옮길 어휘가 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s36] 원문: "중개사무소등록증을 대여하였다고 판단하여 이 사건 공소사실을 유죄로 인정한 제1심판결" -/
  f1 : w.charge = some .lending

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    charge := some .lending }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Brokerage.Cases.C2012Do4542
