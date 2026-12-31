import VerifiedJudgeKr.CIT.Donation.Rules

/-!
# 대법원 2019-12-27 선고 2018두37472 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2019-12-27_2018두37472.md` (sha256 `c1ec4b4e839da3f7…`).
원심: 서울고등법원 2018-01-25 선고 2017누75967, precedent-kr `세무/하급심/서울고등법원_2018-01-25_2017누75967.md` (sha256 `4c15801b1f588acd…`).
제1심: 서울행정법원 2017-09-15 선고 2016구합85040, precedent-kr `세무/하급심/서울행정법원_2017-09-15_2016구합85040.md` (sha256 `7ab755f46887c9f7…`).
문장 대장: `docs/cit25/ledger/2018두37472.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Donation.Cases.C2018Du37472

namespace I2

/-!
## 쟁점 2018두37472-2 — 검증용(사후 검증)

법원의 결론: 처분이 옳다(쟁점 부분)
[s22] 원문: "원심의 이러한 판단에 상고이유 주장과 같이 해당 사업연도의 소득금액의 해석 등에 관한 법리를 오해한 잘못이 있다고 할 수 없다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [제1심 서울행정법원 2017-09-15 선고 2016구합85040 · b28] 원문: "원고에게 2012사업연도 법인세 450,814,070원, 2013사업연도 법인세 428,763,970원, 2014사업연도 법인세 407,501,670원을 각 경정·부과"
  상급심에서 파기·배척되지 않음: 제1심이 다툼 없는 사실로 적은 처분의 전제(b32)이고 원심이 제1심 이유를 인용했다(a15). 상고이유는 그 해석이 옳은가만 다투었다(s20-s22). -/
  f1 : w.limitYears = [2012, 2013, 2014]
  /-- [제1심 서울행정법원 2017-09-15 선고 2016구합85040 · b30] 원문: "그 문언에 맞게 법정기부금과 지정기부금을 손금에 산입하기 전의 소득금액을 의미하는 것"
  상급심에서 파기·배척되지 않음: 제1심이 다툼 없는 사실로 적은 처분의 전제(b32)이고 원심이 제1심 이유를 인용했다(a15). 상고이유는 그 해석이 옳은가만 다투었다(s20-s22). -/
  f2 : w.limitAddBack = some [.statutoryDonation, .designatedDonation]

theorem holding (w : World) (hf : Findings w) : LimitBaseRight w := by
  refine ⟨by simp [hf.f1], by simp [hf.f1], _, hf.f2, fun a => ?_⟩
  cases a <;> simp

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    limitYears := [2012, 2013, 2014]
    limitAddBack := some [.statutoryDonation, .designatedDonation] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.CIT.Donation.Cases.C2018Du37472
