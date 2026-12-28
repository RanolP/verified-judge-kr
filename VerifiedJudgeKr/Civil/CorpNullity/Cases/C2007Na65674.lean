import VerifiedJudgeKr.Civil.CorpNullity.Rules

/-!
# 서울고등법원 2008-08-11 선고 2007나65674 (신주발행무효)

원문: precedent-kr `민사/하급심/서울고등법원_2008-08-11_2007나65674.md` (sha256 `dbb36bbcda7b5b8d…`).
문장 대장: `docs/corpnull429/ledger/2007나65674.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.CorpNullity.Cases.C2007Na65674

namespace I1

/-!
## 쟁점 2007나65674-1 — hold-out(사후 검증)

법원의 결론: 주주의 신주인수권을 침해하지 않았다
[s161] 원문: "제1차 신주발행이 피고 정관에서 정한 제3자 신주발행의 요건에 해당하지 않으므로 무효라는 원고들의 주장은 받아들일 수 없다"

**미증명** (no_facts): 순환: 제1차 신주발행은 제3자배정이고 2001. 7. 24. 뒤의 발행이라, 침해가 아니려면 정관상 사유(articlesBasis)와 경영상 필요(businessNeed)가 모두 있어야 한다. 정관 제19조 제3항 제1호에 해당하는지가 바로 다툰 점이고, 법원도 해당하지 않는다고 단정하기 어렵다고 평가했을 뿐이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s98] 원문: "주당 10,000원에 미국인" -/
  f1 : w.act = some .shares
  /-- [s132] 원문: "외국인 투자자에게 신주 9,170주를 전부 배정하여 발행하는 내용의 증자결의에 기하여 이루어진 사실" -/
  f2 : w.offeredProRata = some false
  /-- [s98] 원문: "보조참가인 1은 2006. 1. 11. 액면 5,000원의 보통주식 9,170주를 주당 10,000원에 미국인" -/
  f3 : w.actOn = some 20060111

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .shares
    offeredProRata := some false
    actOn := some 20060111 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2007나65674-2 — hold-out(사후 검증)

법원의 결론: 무효사유가 없다(본안)
[s218] 원문: "이 사건 제1차 신주발행은 무효로 볼 수 없으므로"

**미증명** (no_facts): 순환: 가처분 회피 목적, 정관상 제3자배정 사유, 발행가액의 현저한 불공정, 이사회 결의의 흠이 모두 원고들이 다툰 점이고, 무효사유가 없다는 결론은 이를 부정한 법원의 평가에서 나온다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s98] 원문: "주당 10,000원에 미국인" -/
  f1 : w.act = some .shares
  /-- [s132] 원문: "외국인 투자자에게 신주 9,170주를 전부 배정하여 발행하는 내용의 증자결의에 기하여 이루어진 사실" -/
  f2 : w.offeredProRata = some false

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .shares
    offeredProRata := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 2007나65674-3 — hold-out(사후 검증)

법원의 결론: 무효사유가 있다(본안)
[s242] 원문: "신주발행금지 가처분결정에 위반한 것으로 무효라 할 것이다"

**미증명** (rule_gap): 법원은 신주발행금지 가처분에 위반한 발행이면 그 자체로 제429조의 무효사유가 되고 뒤에 가처분이 취소되어도 같다고 보았다. 규칙에는 가처분 위반을 무효사유로 삼는 법리가 없다. 이를 otherBreach와 gross로 받으면 다툰 점에 대한 법원의 결론을 전제로 받는 순환이 된다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s115] 원문: "신주발행(이하 ‘제2차 신주발행’이라 한다)을 하였는데" -/
  f1 : w.act = some .shares
  /-- [s115] 원문: "주주명부에 등재되어 있는 주주에게 소유주식 1주당 0.797주의 비율로" -/
  f2 : w.offeredProRata = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .shares
    offeredProRata := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.Civil.CorpNullity.Cases.C2007Na65674
