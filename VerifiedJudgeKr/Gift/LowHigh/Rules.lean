import VerifiedJudgeKr.Basic

/-!
# 저가양수·고가양도에 따른 이익의 증여 (명제 규칙)

상속세 및 증여세법 제35조, 같은 법 시행령 제26조, 그리고 1996. 12. 31.까지의 구 상속세법 제34조의2,
같은 법 시행령 제41조.

조문 원문은 싣지 않는다. 참조(경로·조문·sha256·시행일)는 `data/statutes/상속세및증여세법/`의 `index.tsv`와
`docs/gift35/rules.json`, 버전표는 `docs/gift35/versions.md`에 있다.
**구 상속세법(제34조의2)과 그 시행령·시행규칙의 원문은 저장소에 없다.** 그 부분 규칙은 이 영역 판결문이
조문 내용을 인용한 문장만을 근거로 삼았고, 정의마다 `[판결문 인용]`과 사건번호를 적었다.

이 파일은 세 가지를 구분한다.

1. **원자 사실**(`World`의 값 필드): 날짜, 대가, 수량, 지분율, 누가 누구의 무엇인지, 판결문이 든 법조 표기 등.
2. **평가적 원시 술어**(`World`의 `Prop` 필드와 `docs/gift35/rules.json`의 `evaluative` 목록):
   원자 사실로 풀지 못한 판단. 판례 파일에서는 `Assessments`(법원의 판단을 전제로 받음)에만 쓸 수 있다.
3. **규칙**(이 파일의 `def`·`inductive`): 조문을 옮긴 명제. 판례 법리에서 온 것은 `[법리]`와 출처 사건번호를 적고
   `docs/gift35/rules.json`의 `doctrines`에 모았다.

결론 술어는 `Taxable w`(과세요건 본문을 갖춤), `Excepted w`(제외·배제 사유)다. 법원이 요건 하나만 판단한 쟁점에는
`Related w`, `GroundsFail w` 같은 요건 술어를 약한 목표로 쓴다(`rules.json`의 `weak_goals`). 사람 검토 전이다.
-/

namespace VJK.Gift.LowHigh

/-! ## 원자 사실의 어휘 -/

/-- 판결문이 적용 법조로 든 조문(사실: 판결문의 표기). -/
inductive Article
  /-- (구) 상속세법 제34조의2. 1996. 12. 31.까지 증여분. -/
  | ita34_2
  /-- 상속세 및 증여세법 제35조. 1997. 1. 1.부터(법률 제5193호 부칙 제1조·제2조). -/
  | itgta35
  deriving Repr, DecidableEq

/-- 납세의무자(이익을 얻었다고 과세된 자)가 거래에서 선 자리. -/
inductive Direction
  /-- 납세의무자가 재산을 양수했다(저가양수). -/
  | lowPurchase
  /-- 납세의무자가 재산을 양도했다(고가양도). -/
  | highSale
  deriving Repr, DecidableEq

/-- 납세의무자 본인을 기준으로 본 거래상대방의 지위. 지분율은 만분율(1% = 100)이다. -/
inductive Tie
  /-- 상대방이 납세의무자의 친족이다. -/
  | relative
  /-- 상대방이 납세의무자와 동향·동창·동일직장 관계에 있다(사실). "친한 사실이 객관적으로 명백"한지는
  평가적 원시 술어 `closeFriend`가 따로 말한다. -/
  | acquaintance
  /-- 상대방이 납세의무자의 사용인(임원·상업사용인·그 밖에 고용계약관계에 있는 자)이다. -/
  | employee
  /-- 상대방이 납세의무자의 재산으로 생계를 유지한다. -/
  | dependent
  /-- 상대방이 어느 법인의 임원이고, 그 법인에 납세의무자 본인이 `own`, 본인과 그 친족 등(구 시행령 제19조 제2항
  제1호~제5호의 자)이 합쳐 `total`을 출자한다. 판결문에 비율이 없으면 `none`. 본인이 주주가 아니면 `own = some 0`. -/
  | officerOfInvestee (own total : Option Nat)
  /-- 상대방이 법인이고, 그 법인에 납세의무자 본인이 `own`, 본인과 그 친족 등이 합쳐 `total`을 출자한다. -/
  | investee (own total : Option Nat)
  deriving Repr, DecidableEq

/-- 법원이 판단 대상으로 삼은 특수관계의 근거(사실: 과세관청이 처분사유로 들었거나 원심이 인정한 근거가 무엇인지).
근거가 서지 않는지는 `GroundRefuted`가 정한다. -/
inductive Ground
  /-- 납세의무자 본인을 기준으로 상대방이 `t`의 지위에 있다는 근거. 비율 등은 법원이 인정한 값을 적는다. -/
  | direct (t : Tie)
  /-- 거꾸로 상대방을 기준으로 납세의무자가 `t`의 지위에 있다는 근거(예: 납세의무자가 상대방의 사용인).
  출자비율은 상대방 본인과 그 친족 등의 것이다. -/
  | reverse (t : Tie)
  /-- 납세의무자의 법정대리인과 상대방 사이에 `t`의 관계가 있다는 근거. -/
  | viaAgent (t : Tie)
  deriving Repr, DecidableEq

/-- 친지인지를 보이는 자료로 법원이 인정한 사정. -/
inductive Bond
  /-- 양도 당시 같은 직장에 있었다. -/
  | workplace
  /-- 동향이다. -/
  | hometown
  /-- 동창이다. -/
  | school
  /-- 그런 관계 밖의 사정(잦은 왕래, 금전 거래 등 친분을 보이는 것). -/
  | other
  deriving Repr, DecidableEq

/-- 한 쟁점의 세계. 값 필드는 원자 사실, `Prop` 필드는 평가적 원시 술어다.
판례 파일의 `Findings`는 값 필드만, `Assessments`는 `Prop` 필드와 이 파일의 규칙 술어를 말한다. -/
structure World where
  -- 적용 법조와 조문 버전을 정하는 사실
  /-- 판결문이 적용 법조로 든 조문. -/
  article : Article
  /-- 판결문이 "구 상속세 및 증여세법(… 법률 제n호로 개정되기 전의 것)"이라고 적은 n. 표기가 없으면 `none`. -/
  lawBefore : Option Nat
  /-- 판결문이 "구 … 시행령(… 대통령령 제n호로 개정되기 전의 것)"이라고 적은 n. 표기가 없으면 `none`. -/
  decreeBefore : Option Nat
  /-- 양수일 또는 양도일. 판결문에 없으면 `none`. -/
  dealDate : Option Date
  -- 거래
  direction : Direction
  /-- 대가. 단가일 수 있다(그때 수량은 `qty`). 시가 자료와 같은 단위로 적는다. -/
  price : Int
  /-- 수량(단가가 아니면 1). -/
  qty : Nat
  /-- 대가에 금전이 아닌 급부(다른 재산의 이전, 소송·고소의 취하 등)가 들어 있다. -/
  nonCashConsideration : Bool
  /-- 상법 제360조의2에 따른 주식의 포괄적 교환으로 주식을 이전하고 신주를 배정받았다. -/
  shareSwap : Bool
  -- 특수관계의 사실
  /-- 납세의무자 본인을 기준으로 본 상대방의 지위(법원이 인정한 것). -/
  ties : List Tie
  /-- 과세관청이 처분사유로 들었거나 원심이 인정해, 이 법원이 판단 대상으로 삼은 특수관계의 근거 전부. -/
  grounds : List Ground
  -- 시가의 근거 자료(대가와 같은 단위)
  /-- 같은 재산의 매매사례가액. -/
  comparables : List Int
  /-- 감정가액. -/
  appraisals : List Int
  /-- 보충적 평가방법(법 제61조~제65조, 구 상속세법 시행령 제5조 제2항 이하)으로 평가한 가액. -/
  supplementary : Option Int
  -- 제외 재산·거래의 사실
  /-- 재산이 법 제40조 제1항의 전환사채등(전환사채, 신주인수권부사채, 분리된 신주인수권증권 등)이다. -/
  convertible : Bool
  /-- 재산이 상장(코스닥 포함) 법인의 주식이다. -/
  listedShare : Bool
  /-- 증권시장(거래소)에서 거래했다. -/
  onExchange : Bool
  /-- 시간외시장(시간외대량매매)에서 매매했다. -/
  afterHours : Bool
  /-- 개인과 법인 사이의 거래다. -/
  individualCorporate : Bool
  -- 평가적 원시 술어
  /-- [평가] 동향·동창·동일직장 관계 등으로 친한 사실이 객관적으로 명백하다(구 상속세법 시행규칙 제11조,
  [판결문 인용] 86누318). 증명책임은 과세관청에 있다(86누318, 88누2861, 90누837, 91누7088, 92누5546). -/
  closeFriend : Prop
  /-- [평가] 그 매매사례가액이 객관적 교환가치를 적정하게 반영한 정상적인 거래의 가격이다
  (법 제60조 제2항, [법리] 86누318, 2003두4447). -/
  comparableFit : Int → Prop
  /-- [평가][법리] 그 감정가액이 공신력 있는 감정기관이 객관적이고 합리적인 방법으로 평가한 가액이다(2001두6906). -/
  appraisalFit : Int → Prop
  /-- [평가] 시가를 산정하기 어렵다(법 제60조 제3항, 구 상속세법 시행령 제5조 제1항). 보충적 평가를 쓸 요건이고
  증명책임은 과세관청에 있다(88누2861, 2011두22075). -/
  hardToValue : Prop
  /-- [평가] 수치 기준 없이 판단할 때의 "현저히 저렴한 가액"이다. 1976. 12. 31.까지의 거래(77누223)와,
  대가에 금전으로 환산하기 어려운 부분이 있어 경위 등 제반 사정을 참작하는 경우([법리] 2004두9494)에 쓴다. -/
  grosslyLow : Prop
  /-- [평가] 거래의 관행상 정당한 사유가 없다(법 제35조 제2항). 증명책임은 과세관청에 있다([법리] 2011두22075). -/
  noJustification : Prop
  /-- [평가][법리] 거래 당사자들이 거래가격을 객관적 교환가치가 적절히 반영된 정상적인 가격으로 믿을 만한
  합리적인 사유가 있었다(2013두5081). -/
  believedFair : Prop
  /-- [평가][법리] 상대방이 그 가격으로 거래하는 것이 합리적인 경제인의 관점에서 비정상적이었다고 볼 수 없는
  객관적인 사유가 있었다(2013두5081, 2017두61089). -/
  counterpartyRational : Prop
  /-- [평가] 대가가 법인세법 제52조 제2항의 시가에 해당하여 그 거래에 같은 조 제1항(2022년부터는 소득세법
  제101조 제1항 포함)이 적용되지 않는다(법 제35조 제3항, 2004~2015년 시행령 제26조 제9항). -/
  citArmsLength : Prop
  /-- [평가] 거짓이나 그 밖의 부정한 방법으로 상속세·증여세를 감소시킨 것으로 인정된다(같은 항 단서). -/
  fraud : Prop
  /-- [평가] 양도 당시 양도자와 양수자가 친하다는 자료로 법원이 인정한 사정 전부. `none`은 판결문에 없음이다. "그 밖의 증거가 없다"는
  증거판단이 들어 있어 판례 파일에서는 `Assessments`로만 받는다. -/
  friendShown : Option (List Bond) := none

/-! ## 조문 버전

판결문에 "제n호로 개정되기 전의 것" 표기가 있으면 그 공포번호로, 없으면 양수·양도일과 부칙 적용례로 고른다
(cit52와 같은 결정). 선고일은 쓰지 않는다. 표기도 날짜도 없으면 어느 쪽도 성립하지 않는다. -/

/-- 양수·양도일이 `d` 전이다. -/
def dateBefore (w : World) (d : Date) : Prop :=
  match w.dealDate with
  | some x => x < d
  | none => False

/-- 양수·양도일이 `d` 이후다. -/
def dateFrom (w : World) (d : Date) : Prop :=
  match w.dealDate with
  | some x => d ≤ x
  | none => False

/-- 구 상속세법 제34조의2가 적용된다. -/
def OldAct (w : World) : Prop := w.article = .ita34_2

/-- 상속세 및 증여세법 제35조가 적용된다. -/
def NewAct (w : World) : Prop := w.article = .itgta35

/-- [판결문 인용] 구 상속세법 시행령 제41조 제1항의 수치 기준(1976. 12. 31. 공포, 1977. 1. 1. 시행 — 77누223)이
시행되기 전의 거래다. -/
def Pre1977 (w : World) : Prop := dateBefore w 19770101

def From1977 (w : World) : Prop := dateFrom w 19770101

/-- 법률 제7010호 개정 전(특수관계 필수). 부칙 제4조: 2004. 1. 1. 이후 양수·양도분부터 새 규정. -/
def Pre2004 (w : World) : Prop :=
  match w.lawBefore with
  | some n => n ≤ 7010
  | none => dateBefore w 20040101

/-- 법률 제7010호 개정 후(특수관계 없는 자 사이의 거래에 제2항 신설). -/
def From2004 (w : World) : Prop :=
  match w.lawBefore with
  | some n => 7010 < n
  | none => dateFrom w 20040101

/-- 고가양도의 30% 기준이 대가를 분모로 한다(대통령령 제15193호, 1997. 1. 1. ~ 1997. 11. 9.). -/
def HighOnPrice (w : World) : Prop :=
  match w.decreeBefore with
  | some n => n ≤ 15509
  | none => dateBefore w 19971110

/-- 고가양도의 30% 기준이 시가를 분모로 한다(대통령령 제15509호 부칙: 1997. 11. 10. 이후 증여분). -/
def HighOnMarket (w : World) : Prop :=
  match w.decreeBefore with
  | some n => 15509 < n
  | none => dateFrom w 19971110

/-- 금액 기준이 1억원이다(대통령령 제18177호 개정 전). -/
def Amount1 (w : World) : Prop :=
  match w.decreeBefore with
  | some n => n ≤ 18177
  | none => dateBefore w 20040101

/-- 금액 기준이 3억원이다(대통령령 제18177호, 2004. 1. 1. 이후). -/
def Amount3 (w : World) : Prop :=
  match w.decreeBefore with
  | some n => 18177 < n
  | none => dateFrom w 20040101

/-- 전환사채등이 제외 재산이다(대통령령 제17039호 부칙 제2조: 2001. 1. 1. 이후 증여분). -/
def ConvertibleOut (w : World) : Prop :=
  match w.decreeBefore with
  | some n => 17039 < n
  | none => dateFrom w 20010101

/-- 상장주식의 장내거래가 제외된다(대통령령 제17828호 부칙 제2조: 2003. 1. 1. 이후 증여분). -/
def ListedOut (w : World) : Prop :=
  match w.decreeBefore with
  | some n => 17828 < n
  | none => dateFrom w 20030101

/-- 특수관계인의 범위를 시행령 제26조 제4항·제19조 제2항이 정하는 체계(대통령령 제23591호 개정 전, 2012. 2. 1.까지). -/
def Art19 (w : World) : Prop :=
  match w.decreeBefore with
  | some n => n ≤ 23591
  | none => dateBefore w 20120202

/-- 특수관계인의 범위를 시행령 제12조의2(2016. 2. 5.부터 제2조의2)가 정하는 체계. -/
def Art2_2 (w : World) : Prop :=
  match w.decreeBefore with
  | some n => 23591 < n
  | none => dateFrom w 20120202

/-! ## 특수관계: 법 제35조, 시행령 제26조 제4항·제19조 제2항 (현행 법 제2조 제10호·시행령 제2조의2),
구 상속세법 시행령 제41조 제2항 -/

/-- 출자 요건. `needOwn`이면 본인 출자가 있어야 한다. 기준은 발행주식총수 등의 100분의 30(만분율 3000). -/
def StakeOk (needOwn : Prop) : Option Nat → Option Nat → Prop
  | some o, some t => (needOwn → 0 < o) ∧ 3000 ≤ t
  | none, some t => ¬ needOwn ∧ 3000 ≤ t
  | _, none => False

/-- 납세의무자 기준의 지위 하나가 적용 버전에서 특수관계에 해당한다.

* `relative`: 구 시행령 제19조 제2항 제1호(2015두52241이 인용), 현행 시행령 제2조의2 제1항 제1호.
  구 상속세법 시행령 제41조 제2항에 친족이 든다는 것은 원문도, 그 내용을 인용한 판결문도 없어 규칙에 넣지 않았다
  (2000두4408은 형제 사이 양도를 "특수관계자 사이의 저가양도"라고 부를 뿐 조문을 말하지 않는다).
  구 상속세법 사건에서 친족 관계로 특수관계를 인정한 판결은 `Related w`를 법원의 판단으로 받는다.
* `acquaintance`: [판결문 인용] 구 상속세법 시행령 제41조 제2항 제6호·시행규칙 제11조(86누318, 90누837).
  친한 사실이 객관적으로 명백해야 한다. 1997년 이후 조문에는 없다.
* `employee`, `dependent`: 구 시행령 제19조 제2항 제2호(2011두17226이 인용), 현행 제2조의2 제1항 제2호.
* `officerOfInvestee`: 사용인에는 출자에 의하여 지배하고 있는 법인의 임원이 포함된다(구 시행령 제13조,
  2009두1617·2011두11990이 인용). 2003년부터의 시행령은 그 법인의 "사용인"이라고 적고 [법리 controlled_employee] 제19조 제2항 제2호의
  사용인도 같은 뜻이며(2011두6899, 2015두52241), 사용인에는 임원이 든다(시행규칙 제4조). 그 법인은 제19조 제2항 제6호의 법인이다.
  [법리 own_stake] 본인이 단독으로 또는 친족 등과 함께 30% 이상 출자한 법인만 해당하고, 본인은 출자하지 않고 친족 등만
  출자한 법인은 해당하지 않는다(2009두1617, 2015두52241). 이 법리는 제19조 제2항 체계의 것이다.
  2012. 2. 2. 이후는 현행 제2조의2 제1항 제6호·제3항의 문언("본인, 제1호부터 제5호까지의 자 또는 … 공동으로")에 따랐다.
* `investee`: 구 시행령 제19조 제2항 제6호, 현행 제2조의2 제1항 제6호. 위와 같다. -/
def TieQualifies (w : World) : Tie → Prop
  | .relative => NewAct w
  | .acquaintance => OldAct w ∧ w.closeFriend
  | .employee | .dependent => NewAct w
  | .officerOfInvestee own total | .investee own total =>
    NewAct w ∧ ((Art19 w ∧ StakeOk True own total) ∨ (Art2_2 w ∧ StakeOk False own total))

/-- 거래상대방이 납세의무자의 특수관계자다.
[법리] 특수관계는 증여세 납세의무자(저가양수의 양수자, 고가양도의 양도자) 본인을 기준으로 정한다
(2011두11990, 2011두17226). 그래서 `ties`는 납세의무자 기준의 지위만 담는다.
2012. 2. 2. 이후 체계에서는 본인도 특수관계인의 특수관계인으로 보지만(현행 법 제2조 제10호 후문), 상대방 기준의
지위에서 `Related`를 끌어내는 규칙은 두지 않았다(그런 사건은 `Related w`를 끌어내지 못한다). -/
def Related (w : World) : Prop := ∃ t, t ∈ w.ties ∧ TieQualifies w t

/-- 친하다는 자료로 인정된 것이 동일직장·동향·동창 관계뿐이거나 아무것도 없다. -/
def BareOnly (w : World) : Prop := ∃ l, w.friendShown = some l ∧ ∀ b, b ∈ l → b ≠ .other

/-- 과세관청이 든 근거 하나가 특수관계를 이루지 못한다. 근거가 서지 않는다고 조문·법리로 말할 수 있는 경우만 적는다.
* `direct`: 그 지위가 적용 버전에서 특수관계에 해당하지 않는다. 구 상속세법에서는 내용이 인용된 친지(제6호)만
  판단한다. 나머지 호는 원문이 없어 "해당하지 않는다"고 말할 수 없다.
* 친지(`acquaintance`): [법리 close_friend_burden] 구 상속세법 시행령 제41조 제2항 제6호의 친지는 동일직장관계 등에 있는 것만으로는 부족하고,
  친한 사실이 객관적으로 명백하다는 증명책임은 과세관청에 있다(86누318, 90누837). 그래서 인정된 자료가 그런 관계뿐이면 서지 않는다.
* `reverse`: [법리 taxpayer_basis] 제19조 제2항 체계(2012. 2. 1.까지)에서, 납세의무자가 상대방의 사용인·상대방이 지배하는 법인의
  임원이라는 사정만으로는 상대방이 특수관계자가 되지 않는다(2011두11990, 2011두17226). 친족·친지는 서로 같은
  관계이므로 `direct`와 같이 본다. 구 상속세법(양도자 기준으로 규정, 86누318)과 2012. 2. 2. 이후 체계(본인도
  특수관계인의 특수관계인으로 본다, 현행 법 제2조 제10호 후문)에는 이 법리를 쓰지 않는다.
* `viaAgent`: [법리 principal_only] 양도자와 양수자 본인 사이에 직접 특수관계가 있어야 하고, 법정대리인과의 관계는 본인의
  관계가 아니다(87누513, 구 상속세법). 제35조 사건에는 쓰지 않는다(말한 판결이 없다). -/
def GroundRefuted (w : World) : Ground → Prop
  | .direct .acquaintance | .reverse .acquaintance =>
    ¬ TieQualifies w .acquaintance ∨ (OldAct w ∧ BareOnly w)
  | .direct t => NewAct w ∧ ¬ TieQualifies w t
  | .reverse .relative => NewAct w ∧ ¬ TieQualifies w .relative
  | .reverse _ => NewAct w ∧ Art19 w
  | .viaAgent _ => OldAct w

/-- 법원이 판단 대상으로 삼은 특수관계의 근거가 하나도 서지 않는다. 특수관계의 증명책임이 과세관청에 있으므로
법원은 이것만으로 처분을 위법하다고 본다. `¬ Related w`보다 약하다(다른 관계가 없다고는 말하지 않는다). -/
def GroundsFail (w : World) : Prop := w.grounds ≠ [] ∧ ∀ g, g ∈ w.grounds → GroundRefuted w g

/-- 특수관계가 과세요건인 조문으로 과세한 사건이다: 구 상속세법 제34조의2(특수관계에 있는 자에게 양도한 때, 86누318이 인용),
법률 제7010호 개정 전의 상속세 및 증여세법 제35조 제1항(특수관계에 있는 자와의 양수·양도, 2011두11990이 인용). -/
def NeedsTie (w : World) : Prop := OldAct w ∨ (NewAct w ∧ Pre2004 w)

/-- 그 처분사유로는 증여세를 물릴 수 없다(처분이 위법하다): 특수관계가 과세요건인데 과세관청이 든 근거가 하나도 서지 않는다.
[법리 burden_on_tax_office] 과세처분 취소소송에서 과세요건사실의 증명책임은 과세관청에 있다(2011두22075). 그래서 들지 않은 다른 관계가
있을지 모른다는 것은 처분을 살리지 못한다. 처분사유를 바꾸어 다시 다투는 사건(2009두1617의 예비적 사유)에는 쓰지 않는다. -/
def Unlawful (w : World) : Prop := NeedsTie w ∧ GroundsFail w

/-! ## 시가: 법 제60조, 시행령 제49조 (구 상속세법 제9조, 같은 법 시행령 제5조) -/

/-- `m`이 그 재산의 시가다(대가와 같은 단위).
시행령 제26조는 시가를 법 제60조~제66조에 따라 평가한 가액으로 정한다(대통령령 제15971호부터 명시). -/
inductive Market (w : World) : Int → Prop
  /-- 법 제60조 제2항: 정상적인 거래로 형성된 객관적 교환가격인 매매사례가액.
  [법리] 비상장주식도 객관적 교환가치를 적정하게 반영한 매매 실례가 있으면 그 가격이 시가다(86누318, 88누2861, 2003두4447). -/
  | comparable (c : Int) : c ∈ w.comparables → w.comparableFit c → Market w c
  /-- 법 제60조 제2항, 시행령 제49조: 감정가액.
  [법리] 시가는 객관적이고 합리적인 방법으로 평가한 가액도 포함한다(2001두6906). -/
  | appraisal (v : Int) : v ∈ w.appraisals → w.appraisalFit v → Market w v
  /-- 법 제60조 제3항(구 상속세법 시행령 제5조 제1항): 시가를 산정하기 어려우면 보충적 평가액.
  [법리] 보충적 평가액은 제35조의 저가·고가 여부를 판단하는 시가에도 해당한다(2012두3200). -/
  | supplementary (v : Int) : w.supplementary = some v → w.hardToValue → Market w v

/-- 납세의무자에게 유리한 방향의 차액(저가양수: 시가 − 대가, 고가양도: 대가 − 시가). -/
def Diff (w : World) (m : Int) : Int :=
  match w.direction with
  | .lowPurchase => m - w.price
  | .highSale => w.price - m

/-! ## 구 상속세법 제34조의2, 같은 법 시행령 제41조 (판결문 인용) -/

/-- "현저히 저렴한 가액"(구 상속세법 제34조의2 제1항).
* 1977. 1. 1. 전: 수치 기준이 없다. 법원의 판단을 전제로 받는다(77누223).
* 그 뒤: [판결문 인용] 시행령 제41조 제1항 — 평가한 가액의 100분의 70 이하(85누801, 2004두9494). -/
def OldLowGap (w : World) : Prop :=
  (Pre1977 w ∧ w.grosslyLow) ∨ (From1977 w ∧ ∃ m, Market w m ∧ w.price * 100 ≤ m * 70)

/-- "현저히 높은 가액"(구 상속세법 제34조의2 제2항).
[판결문 인용] 시행령(1994. 12. 31. 대통령령 제14469호 개정 전) 제41조 제4항 — 평가한 가액의 100분의 130 이상(2003두4447).
이 기준이 언제 생겼는지는 확인하지 못했다. -/
def OldHighGap (w : World) : Prop := ∃ m, Market w m ∧ m * 130 ≤ w.price * 100

def OldGap (w : World) : Prop :=
  match w.direction with
  | .lowPurchase => OldLowGap w
  | .highSale => OldHighGap w

/-! ## 법 제35조, 시행령 제26조 -/

/-- 30% 기준(시행령 제26조 제1항·제2항, 2016년부터 제2항 제1호). 저가양수는 시가의 30%.
고가양도는 1997. 11. 9.까지 대가의 30%, 그 뒤 시가의 30%. -/
def RatioGap (w : World) (m : Int) : Prop :=
  match w.direction with
  | .lowPurchase => m * 30 ≤ (m - w.price) * 100
  | .highSale => (HighOnMarket w ∧ m * 30 ≤ (w.price - m) * 100) ∨
      (HighOnPrice w ∧ w.price * 30 ≤ (w.price - m) * 100)

/-- 금액 기준(같은 항). 2003년까지 1억원, 2004년부터 3억원. 차액 총액으로 본다. -/
def AmountGap (w : World) (m : Int) : Prop :=
  (Amount1 w ∧ 100000000 ≤ Diff w m * w.qty) ∨ (Amount3 w ∧ 300000000 ≤ Diff w m * w.qty)

/-- 특수관계자 사이 거래의 차액 기준: 시가와 대가가 유리한 방향으로 다르고, 30% 기준이나 금액 기준을 채운다.
2016년 개정 뒤의 "min(시가의 30%, 3억원) 이상"은 "30% 이상 또는 3억원 이상"과 같은 조건이다. -/
def RelatedGap (w : World) : Prop :=
  ∃ m, Market w m ∧ 0 < Diff w m ∧ (RatioGap w m ∨ AmountGap w m)

/-- 특수관계 없는 자 사이 거래의 "현저히" 기준(2004년부터, 시행령 제26조 제5항·제6항, 2016년부터 제3항):
차액이 시가의 30% 이상. 금액 기준은 없다. -/
def UnrelatedGap (w : World) : Prop :=
  ∃ m, Market w m ∧ 0 < Diff w m ∧ m * 30 ≤ Diff w m * 100

/-- 거래의 관행상 정당한 사유가 없다(법 제35조 제2항).
[법리] 정상적인 가격이라고 믿을 만한 합리적인 사유가 있었거나, 상대방이 그 가격으로 거래하는 것이 합리적인
경제인의 관점에서 비정상적이지 않은 객관적인 사유가 있었으면 정당한 사유가 있다(2013두5081, 2012두20915, 2017두61089).
그래서 정당한 사유가 없으려면 두 사유가 모두 없어야 한다. -/
def Unjustified (w : World) : Prop :=
  w.noJustification ∧ ¬ w.believedFair ∧ ¬ w.counterpartyRational

/-- 과세요건의 본문을 갖췄다.
* 구 상속세법 제34조의2: 특수관계에 있는 자와의 거래이고 현저히 저렴한(높은) 가액이다.
* 법 제35조 제1항(2003년까지): 특수관계에 있는 자와의 거래이고 차액 기준을 채운다. 특수관계가 없으면 과세하지 않는다.
* 법 제35조(2004년부터): 특수관계자 사이면 차액 기준, 특수관계 없는 자 사이면 정당한 사유가 없고 30% 기준(제2항).
  2004~2015년 제1항의 "타인"은 특수관계 없는 자 사이의 거래를 제2항으로만 과세한다고 읽었다(versions.md §3-6).

제외·배제 사유(`Excepted`)는 여기에 넣지 않는다. 사유가 없다는 것은 판결문에 문장이 없는 한 전제할 수 없기 때문이다.
증여재산가액(차액에서 빼는 금액: 시행령 제26조 제3항·제7항, 2016년부터 제2항·제4항)은 다루지 않는다. -/
def Taxable (w : World) : Prop :=
  (OldAct w ∧ Related w ∧ OldGap w) ∨
  (NewAct w ∧ Pre2004 w ∧ Related w ∧ RelatedGap w) ∨
  (NewAct w ∧ From2004 w ∧
    ((Related w ∧ RelatedGap w) ∨ (¬ Related w ∧ Unjustified w ∧ UnrelatedGap w)))

/-- 법령·판례가 정한 제외·배제 사유에 해당한다.
* 시행령 제26조 제1항 제1호: 전환사채등(2001년부터).
* 같은 항 제2호: 상장주식을 증권시장에서 거래한 것(2003년부터). 시간외시장에서 매매한 것은 제외 재산이 아니다.
  대통령령 제18177호 부칙 제4조·제5조(2004. 1. 1. 이후 결정·경정분부터)는 반영하지 않았다.
* 법 제35조 제3항(2004~2015년 시행령 제26조 제9항): 대가가 법인세법상 시가여서 부당행위계산 부인이 적용되지
  않는 거래. 2021년까지는 개인과 법인 사이의 거래만, 법률 제18591호 부칙 제4조로 2021. 2. 17. 이후 거래는 개인 사이도.
  단서(거짓·부정한 방법)에 해당하면 배제하지 않는다.
* [법리 share_swap] 상법상 주식의 포괄적 교환으로 완전자회사 주주가 얻은 이익에는 제35조 제1항 제2호·제2항을 적용할 수 없다(2012두6797, 2011두23047).
* [법리] 구 상속세법: 대가에 금전으로 환산하기 어려운 부분이 있으면 경위 등 제반 사정을 참작해 "현저히 저렴한
  가액"인지 판단한다(2004두9494). 그렇게 판단해 현저히 저렴하지 않으면 70% 기준만으로 과세하지 않는다. -/
def Excepted (w : World) : Prop :=
  (NewAct w ∧ ConvertibleOut w ∧ w.convertible = true) ∨
  (NewAct w ∧ ListedOut w ∧ w.listedShare = true ∧ w.onExchange = true ∧ w.afterHours = false) ∨
  (NewAct w ∧ From2004 w ∧ (w.individualCorporate = true ∨ dateFrom w 20210217) ∧
    w.citArmsLength ∧ ¬ w.fraud) ∨
  (NewAct w ∧ w.shareSwap = true) ∨
  (OldAct w ∧ w.nonCashConsideration = true ∧ ¬ w.grosslyLow)

/-! ## 규칙에 관한 일반 정리 -/

/-- 구 상속세법과 제35조는 함께 적용되지 않는다. -/
theorem not_old_of_new (w : World) (h : w.article = .itgta35) : ¬ OldAct w := by
  simp [OldAct, h]

theorem not_new_of_old (w : World) (h : w.article = .ita34_2) : ¬ NewAct w := by
  simp [NewAct, h]

/-- 2003년까지의 규정과 2004년부터의 규정은 함께 적용되지 않는다. -/
theorem not_pre2004_of_from2004 (w : World) (h : From2004 w) : ¬ Pre2004 w := by
  intro hp
  unfold From2004 at h; unfold Pre2004 at hp
  cases hl : w.lawBefore with
  | some n => rw [hl] at h hp; exact absurd hp (Nat.not_le.mpr h)
  | none =>
    rw [hl] at h hp
    unfold dateFrom at h; unfold dateBefore at hp
    cases hd : w.dealDate with
    | none => rw [hd] at h; exact h
    | some x => rw [hd] at h hp; exact absurd hp (Nat.not_lt.mpr h)

/-- 구 상속세법: 현저히 저렴한(높은) 가액이 아니면 과세요건을 갖추지 못한다. -/
theorem not_taxable_old_of_not_gap (w : World) (ha : w.article = .ita34_2) (hg : ¬ OldGap w) :
    ¬ Taxable w := by
  have hn := not_new_of_old w ha
  rintro (⟨_, _, h⟩ | ⟨h, _⟩ | ⟨h, _⟩)
  · exact hg h
  · exact hn h
  · exact hn h

/-- 구 상속세법: 특수관계가 없으면 과세요건을 갖추지 못한다. -/
theorem not_taxable_old_of_not_related (w : World) (ha : w.article = .ita34_2) (hr : ¬ Related w) :
    ¬ Taxable w := by
  have hn := not_new_of_old w ha
  rintro (⟨_, h, _⟩ | ⟨h, _⟩ | ⟨h, _⟩)
  · exact hr h
  · exact hn h
  · exact hn h

/-- 특수관계가 없고 정당한 사유가 없다고 할 수 없으면 어느 버전에서도 과세요건을 갖추지 못한다. -/
theorem not_taxable_of_unrelated_justified (w : World) (hr : ¬ Related w) (hj : ¬ Unjustified w) :
    ¬ Taxable w := by
  rintro (⟨_, h, _⟩ | ⟨_, _, h, _⟩ | ⟨_, _, (⟨h, _⟩ | ⟨_, h, _⟩)⟩)
  · exact hr h
  · exact hr h
  · exact hr h
  · exact hj h

/-- 정당한 사유를 이루는 두 법리 사유 가운데 하나가 있으면 `Unjustified`가 아니다. -/
theorem not_unjustified_of_believedFair (w : World) (h : w.believedFair) : ¬ Unjustified w :=
  fun u => u.2.1 h

theorem not_unjustified_of_counterpartyRational (w : World) (h : w.counterpartyRational) :
    ¬ Unjustified w :=
  fun u => u.2.2 h

theorem not_unjustified_of_justified (w : World) (h : ¬ w.noJustification) : ¬ Unjustified w :=
  fun u => h u.1

/-- 구 상속세법의 과세요건을 갖춘다. -/
theorem taxable_old (w : World) (ha : w.article = .ita34_2) (hr : Related w) (hg : OldGap w) :
    Taxable w :=
  Or.inl ⟨ha, hr, hg⟩

/-- 모델을 적을 때 쓰는 기본값. 필요한 필드만 `{ World.base with … }`로 바꾼다. -/
def World.base : World where
  article := .itgta35
  lawBefore := none
  decreeBefore := none
  dealDate := none
  direction := .lowPurchase
  price := 0
  qty := 1
  nonCashConsideration := false
  shareSwap := false
  ties := []
  grounds := []
  comparables := []
  appraisals := []
  supplementary := none
  convertible := false
  listedShare := false
  onExchange := false
  afterHours := false
  individualCorporate := false
  closeFriend := False
  comparableFit := fun _ => False
  appraisalFit := fun _ => False
  hardToValue := False
  grosslyLow := False
  noJustification := False
  believedFair := False
  counterpartyRational := False
  citArmsLength := False
  fraud := False

end VJK.Gift.LowHigh
