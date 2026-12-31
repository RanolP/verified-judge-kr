import VerifiedJudgeKr.Civil.TortLimitation.Rules

/-!
# 대법원 2010-04-29 선고 2009다99105 (손해배상(자))

원문: precedent-kr `민사/대법원/대법원_2010-04-29_2009다99105.md` (sha256 `c4c595ccc9f1787c…`).
원심: 서울고등법원 2009-10-23 선고 2009나6303, precedent-kr `민사/하급심/서울고등법원_2009-10-23_2009나6303.md` (sha256 `e5215c3acfe44a30…`).
문장 대장: `docs/tort766/ledger/2009다99105.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.TortLimitation.Cases.C2009Da99105

namespace I1

/-!
## 쟁점 2009다99105-1 — 보정용

법원의 결론: 시효가 완성되지 않았거나 시효 항변이 받아들여지지 않는다
[s16] 원문: "이러한 원심의 판단에는 채무의 승인으로 인한 소멸시효의 중단에 관한 법리를 오해하여 판결에 영향을 미친 위법이 있다"

**미증명** (other): 순환: 상고심에서 다툰 핵심은 치료비 지급이 일실수입·위자료를 포함한 손해배상채무 전체의 승인인가이고(s12, s14~s16), 원심과 대법원이 이 점에서 갈렸다. acknowledged를 s15의 평가로 받으면 결론(Interrupted w)을 전제로 받는 것이다. 치료비를 의료기관에 직접 지급한 사실에서 채무 전체의 승인을 끌어내는 규칙이 없다. 소 제기일(2006. 12. 18.)은 원심 a34에서 옮겼다. '불법행위를 한 날'에 관한 판단 구절도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [원심 서울고등법원 2009-10-23 선고 2009나6303 · a34] 원문: "원고가 이 사건 사고로 인한 손해배상금의 지급을 구하는 이 사건 소를 2006. 12. 18. 제기한 사실은 기록상 명백하고"
  상급심에서 파기·배척되지 않음: 대법원은 치료비 지급의 승인 효력에 관한 법리만 이유로 파기했고(s15, s16), 소 제기일은 원심이 기록상 명백하다고 인정한 사실로 상고이유에서 다투어지지 않았다. -/
  f1 : w.claimDate = some 20061218

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "이 사건 손해배상청구권의 소멸시효가 2002. 9. 4.부터 진행된다고 판단하였다" -/
  a1 : w.knewOn 20020904
  /-- [s14] 원문: "2003. 1. 25.과 같은 해 2. 28.에 치료비를 지급하였고, 다시 그로부터 3년 이내인 2005. 9. 23.과 같은 해 9. 26.에 치료비를 지급하는 등 소멸시효 완성 전에 원고에 대한 치료비를 지급한 사실" -/
  a2 : w.acknowledged 20030125 ∧ w.acknowledged 20030228 ∧ w.acknowledged 20050923 ∧ w.acknowledged 20050926

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    knewOn := fun d => d = 20020904
    acknowledged := fun d => d = 20030125 ∨ d = 20030228 ∨ d = 20050923 ∨ d = 20050926
    claimDate := some 20061218 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.TortLimitation.Cases.C2009Da99105
