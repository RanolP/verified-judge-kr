import VerifiedJudgeKr.Basic

/-!
# 명예훼손·모욕 (형법 제307조, 제309조, 제310조, 제311조)

조문 원문은 `data/statutes/형법/법률/` 아래 버전별 파일에 있다. 1953년 제정 이후 구성요건 문언은 그대로이고
법정형(벌금액)만 바뀌었으므로(1995. 12. 29. 법률 제5057호 등) 유무죄 판단에는 버전 선택이 필요 없다.

`literal`은 조문 문언만 읽은 규칙, `calibrated`는 보정용 판례(2000~2014년 선고 대법원)로 요건을 채운 규칙이다.
보정 근거 판례는 각 정의의 주석과 `docs/defamation/README.md`에 적는다.
-/

namespace VJK.Crim.Defamation

/-- 공소사실의 죄명. 정보통신망법 제70조(구 제61조)는 제309조와 같은 구조(비방 목적 + 정보통신망)라 함께 둔다. -/
inductive Charge
  | fact        -- 형법 제307조 제1항
  | falseFact   -- 형법 제307조 제2항
  | pressFact   -- 형법 제309조 제1항
  | pressFalse  -- 형법 제309조 제2항
  | netFact     -- 정보통신망법 제70조 제1항
  | netFalse    -- 정보통신망법 제70조 제2항
  | insult      -- 형법 제311조
  deriving DecidableEq, Repr

def Charge.needsFalsity : Charge → Bool
  | .falseFact | .pressFalse | .netFalse => true
  | _ => false

def Charge.needsPurpose : Charge → Bool
  | .pressFact | .pressFalse | .netFact | .netFalse => true
  | _ => false

/-- 표현을 인식한 사람의 범위(공연성 판단의 사실). -/
inductive Audience
  /-- 불특정 또는 다수가 직접 인식할 수 있는 상태(게시판, 다수 앞 발언, 배포). -/
  | many
  /-- 특정 소수. `spreads`: 불특정 다수에게 전파될 가능성(사실심 판단). 비밀을 지키겠다는 약속만으로
  전파가능성이 없어지지는 않는다(2007도8155). -/
  | few (spreads : Option Bool)
  deriving Repr

/-- 적시 사실의 진위. `mainlyTrue`는 중요한 부분이 객관적 사실과 합치하고 세부에 과장이 있는 경우. -/
inductive Truth
  | falsehood | truth | mainlyTrue | unproven
  deriving DecidableEq, Repr

/-- 제310조 진실성 판단. -/
inductive Belief
  /-- 진실(중요 부분 진실 포함) 증명. -/
  | proven
  /-- 진실이라고 믿을 상당한 이유. -/
  | reasonable
  | no
  deriving DecidableEq, Repr

/-- 사실관계. 구성요건 요소는 법원이 부정하지 않았으면(다툼 없음) 기본값 `true`로 둔다.
허위성은 검사가 증명해야 하므로 기본값이 없다(`none`이면 유보). 위법성조각 사유는 피고인이 증명해야 하므로
판단이 없으면 성립하지 않은 것으로 본다. -/
structure Facts where
  charge : Charge
  audience : Audience := .many
  /-- 사실 적시인가(의견·가치판단이면 false). -/
  isFact : Bool := true
  identified : Bool := true
  /-- 사회적 평가를 저하시킬 만한 내용. -/
  defamatory : Bool := true
  /-- 명예훼손 고의. -/
  intent : Bool := true
  /-- 경멸적 감정 표현(모욕). -/
  contemptuous : Bool := true
  truth : Option Truth := none
  knewFalsity : Bool := true
  /-- 신문·잡지·라디오 기타 출판물(정보통신망법은 정보통신망)을 이용했는가. -/
  press : Bool := true
  slanderPurpose : Bool := true
  /-- 공공의 이익에 관한 것인가(사실심 판단). -/
  publicInterest : Option Bool := none
  belief : Option Belief := none
  /-- 형법 제20조 사회상규에 위배되지 않는 행위. -/
  socialNorm : Bool := false
  deriving Repr

inductive Verdict | guilty | notGuilty | undetermined
  deriving DecidableEq, Repr

/-- 세값 논리곱. -/
def and2 : Option Bool → Option Bool → Option Bool
  | some false, _ => some false
  | _, some false => some false
  | some true, some true => some true
  | _, _ => none

def andAll : List (Option Bool) → Option Bool
  | [] => some true
  | x :: xs => and2 x (andAll xs)

def toVerdict : Option Bool → Verdict
  | some true => .guilty
  | some false => .notGuilty
  | none => .undetermined

/-! ## 문언 규칙 -/

namespace Literal

/-- "공연히": 불특정 또는 다수가 직접 인식할 수 있어야 한다. -/
def publicity : Audience → Option Bool
  | .many => some true
  | .few _ => some false

/-- "허위의 사실": 객관적 사실과 다르면 허위. 세부 과장도 허위다. 증명 부족이면 판단하지 않는다. -/
def falsity : Option Truth → Option Bool
  | some .falsehood | some .mainlyTrue => some true
  | some .truth => some false
  | _ => none

/-- 제310조 "진실한 사실로서 오로지 공공의 이익에 관한 때": 엄밀한 진실 증명과 공익. -/
def art310 (f : Facts) : Bool :=
  f.charge == .fact && f.truth == some .truth && f.belief == some .proven && f.publicInterest == some true

end Literal

def literal (f : Facts) : Verdict :=
  toVerdict <|
  if f.charge == .insult then
    andAll [Literal.publicity f.audience, some f.identified, some f.contemptuous, some !f.socialNorm]
  else
    andAll [Literal.publicity f.audience, some f.isFact, some f.identified, some f.defamatory, some f.intent,
      (if f.charge.needsFalsity then and2 (Literal.falsity f.truth) (some f.knewFalsity) else some true),
      (if f.charge.needsPurpose then some (f.press && f.slanderPurpose) else some true),
      some !(Literal.art310 f), some !f.socialNorm]

/-! ## 판례 보정 규칙 -/

namespace Cal

/-- 공연성: 특정 소수에게 말했어도 불특정 다수에게 전파될 가능성이 있으면 공연성이 있다
(2004도340, 2008도6515). 전파가능성이 없으면 공연성이 없다(2004도2880, 2006도4407, 2010도8265).
전파가능성을 심리하지 않았으면 유보한다(2007도8155). -/
def publicity : Audience → Option Bool
  | .many => some true
  | .few spreads => spreads

/-- 허위성: 중요 부분이 진실이면 세부 과장이 있어도 허위가 아니다(2004도1632, 2003도6675, 2012도13718).
허위 증명책임은 검사에게 있어 증명 부족이면 허위가 아니다(99도4757, 2008도1421, 2007도1220). -/
def falsity : Option Truth → Option Bool
  | some .falsehood => some true
  | some .truth | some .mainlyTrue | some .unproven => some false
  | none => none

/-- 비방 목적: 적시 사실이 공공의 이익에 관한 것이면 특별한 사정이 없는 한 비방 목적은 부정된다
(2003도2137, 2005도5068, 2003도6036, 98도2188, 2006도7915, 2006도648). -/
def purpose (f : Facts) : Bool :=
  f.press && f.slanderPurpose && f.publicInterest != some true

/-- 제310조: 진실이거나 진실이라고 믿을 상당한 이유가 있고(2006도2074, 98도2188), 주로 공공의 이익을 위한 것이면
사익 동기가 섞여도 된다(2003도3606, 2007도9885, 2004도1388). 제307조 제1항에만 적용된다
(제307조 제2항·제309조는 각각 허위성·비방 목적 단계에서 걸러진다). -/
def art310 (f : Facts) : Bool :=
  f.charge == .fact && f.publicInterest == some true &&
    (f.belief == some .proven || f.belief == some .reasonable)

end Cal

def calibrated (f : Facts) : Verdict :=
  toVerdict <|
  if f.charge == .insult then
    andAll [Cal.publicity f.audience, some f.identified, some f.contemptuous, some !f.socialNorm]
  else
    andAll [Cal.publicity f.audience, some f.isFact, some f.identified, some f.defamatory, some f.intent,
      (if f.charge.needsFalsity then and2 (Cal.falsity f.truth) (some f.knewFalsity) else some true),
      (if f.charge.needsPurpose then some (Cal.purpose f) else some true),
      some !(Cal.art310 f), some !f.socialNorm]

end VJK.Crim.Defamation
