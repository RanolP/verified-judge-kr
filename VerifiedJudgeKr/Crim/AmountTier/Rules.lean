import VerifiedJudgeKr.Basic

/-!
# 이득액·수뢰액·연간 포탈세액에 따른 가중처벌 (명제 규칙)

특정경제범죄 가중처벌 등에 관한 법률 제3조, 특정범죄 가중처벌 등에 관한 법률 제2조·제8조.
조문 원문은 싣지 않는다. 참조는 `docs/agg3/rules.json`, 판별 근거는 `docs/agg3/versions.md`.

1. **원자 사실**(`World`의 값 필드): 판결문의 인정사실이 직접 말하는 것(행위별 액수, 날짜, 피해자가 여럿인지 등).
2. **평가적 원시 술어**(`World`의 `Prop` 필드): 본죄의 성립, 범의의 단일성처럼 원자 사실로 풀지 못한 판단.
   판례 파일에서는 `Assessments`에만 쓴다. 그 판결에서 다툰 점이면 쓰지 않는다(순환).
3. **규칙**(`def`): 조문을 옮긴 것과 판례 법리(`[법리]`).

적극 결론은 `Aggravated w n`(제n호로 가중처벌), 소극 결론은 `Excluded w`(가중처벌 조항에 해당하지 않음)다.
소극 결론은 `¬ Aggravated`가 아니라 **알려진 사실에서만 서는** 술어로 따로 두었다. 날짜나 액수를 모르면(`none`)
어느 쪽도 서지 않는다. `excluded_sound`가 둘이 함께 서지 않음을 보인다.

다루지 않는 것: 추징·몰수, 과세처분의 적법성, 도주차량, 형의 양정, 미수, 신분(공무원·의제공무원) 요건,
특정경제범죄법 제4조·제5조, 특정범죄가중법 제8조의2.
-/

namespace VJK.Crim.AmountTier

/-! ## 조문의 기준액과 시행본 -/

/-- 가중처벌 조항. -/
inductive Law
  /-- 특정경제범죄법 제3조 제1항(이득액). -/
  | property
  /-- 특정범죄가중법 제2조 제1항(수뢰액). -/
  | bribe
  /-- 특정범죄가중법 제8조 제1항(연간 포탈세액등). -/
  | tax
  deriving Repr, DecidableEq

/-- 한 호: 액수 하한(이상)과 법정형. `kind`는 법정형 가운데 가장 무거운 것(3 사형, 2 무기, 1 유기),
`least`는 유기징역의 하한(년). -/
structure Bracket where
  num : Nat
  floor : Won
  kind : Nat
  least : Nat
  deriving Repr, DecidableEq

/-- 한 시행본: 시행일과 호(액수가 큰 것부터). -/
structure Version where
  from_ : Date
  brackets : List Bracket
  deriving Repr, DecidableEq

/-- 기준액이 바뀐 시행본만 시행일 순서로 둔다.
* 특정경제범죄법 제3조: 1984. 1. 1. 법률 제3693호 제정, 1990. 12. 31. 법률 제4292호. 그 뒤 기준액은 같다.
* 특정범죄가중법 제2조: 1966. 3. 26. 제1744호, 1980. 12. 18. 제3280호, 1990. 12. 31. 제4291호, 2006. 3. 30. 제7767호.
  1990. 12. 31. 전 제2항(공여자가 외국인인 때의 낮은 기준액)은 `foreignGiver`로만 가린다.
* 특정범죄가중법 제8조: 같은 네 시행본. -/
def versions : Law → List Version
  | .property =>
    [⟨19840101, [⟨1, 5000000000, 3, 7⟩, ⟨2, 1000000000, 2, 5⟩, ⟨3, 100000000, 1, 3⟩]⟩,
     ⟨19901231, [⟨1, 5000000000, 2, 5⟩, ⟨2, 500000000, 1, 3⟩]⟩]
  | .bribe =>
    [⟨19660326, [⟨1, 5000000, 3, 10⟩, ⟨2, 500000, 1, 5⟩]⟩,
     ⟨19801218, [⟨1, 20000000, 3, 10⟩, ⟨2, 2000000, 1, 5⟩]⟩,
     ⟨19901231, [⟨1, 50000000, 2, 10⟩, ⟨2, 10000000, 1, 5⟩]⟩,
     ⟨20060330, [⟨1, 100000000, 2, 10⟩, ⟨2, 50000000, 1, 7⟩, ⟨3, 30000000, 1, 5⟩]⟩]
  | .tax =>
    [⟨19660326, [⟨1, 10000000, 2, 5⟩, ⟨2, 5000000, 2, 3⟩]⟩,
     ⟨19801218, [⟨1, 50000000, 2, 5⟩, ⟨2, 20000000, 2, 3⟩]⟩,
     ⟨19901231, [⟨1, 500000000, 2, 5⟩, ⟨2, 200000000, 1, 3⟩]⟩,
     ⟨20060330, [⟨1, 1000000000, 2, 5⟩, ⟨2, 500000000, 1, 3⟩]⟩]

/-- 조항이 처음 시행된 날. -/
def created : Law → Date
  | .property => 19840101
  | .bribe => 19660326
  | .tax => 19660326

/-- 날짜 `d`에 시행 중인 시행본. 조항이 생기기 전이면 `none`. -/
def versionAt (l : Law) (d : Date) : Option Version :=
  ((versions l).filter (fun v => decide (v.from_ ≤ d))).getLast?

/-- 시행본에서 액수 `a`가 드는 호. 어느 호의 하한에도 못 미치면 `none`(본죄로만 처벌). "이상"이므로 하한과 같으면 든다. -/
def Version.bracket (v : Version) (a : Won) : Option Bracket :=
  v.brackets.find? (fun b => decide (b.floor ≤ a))

/-- 법정형의 무게(형법 제50조: 형의 종류를 먼저, 다음에 하한을 본다). 가중 조항에 들지 않으면 0. -/
def weight : Option Bracket → Nat
  | none => 0
  | some b => b.kind * 100 + b.least

/-- 행위시(`e`)부터 재판시(`j`)까지 시행된 시행본 가운데 액수 `a`에 가장 가벼운 것의 호.
형법 제1조 제1항(행위시법)·제2항(범죄 뒤 법률이 바뀌어 형이 구법보다 가벼워지면 신법).
[법리] 형의 경중이 같으면 행위시법이다(91도1911). -/
def lightest (l : Law) (e j : Date) (a : Won) : Option Bracket :=
  match versionAt l e with
  | none => none
  | some v0 =>
    ((versions l).filter (fun v => decide (e < v.from_) && decide (v.from_ ≤ j))).foldl
      (fun best v => if weight (v.bracket a) < weight best then v.bracket a else best) (v0.bracket a)

/-! ## 원자 사실의 어휘 -/

/-- 본죄(사실: 판결문이 적은 죄명·적용 법조). -/
inductive Base
  /-- 형법 제347조. -/
  | fraud
  /-- 형법 제347조의2. 특정경제범죄법에는 2018. 3. 20. 시행 법률 제15256호부터 든다. -/
  | computerFraud
  /-- 형법 제350조. -/
  | extortion
  /-- 형법 제350조의2. 2016. 1. 6. 시행 법률 제13719호부터 든다. -/
  | specialExtortion
  /-- 형법 제351조 가운데 제347조·제350조의 상습범. 컴퓨터등 사용사기·특수공갈의 상습범은 여기에 적지 않는다. -/
  | habitual
  /-- 형법 제355조 제1항·제356조(횡령). -/
  | embezzlement
  /-- 형법 제355조 제2항·제356조(배임). -/
  | breach
  /-- 형법 제129조·제130조·제132조(그 죄를 포함하는 제131조의 죄도 같다). [법리 deemed_official] 도시정비법 제84조의 조합 임원처럼
  이 조항들의 적용에서 공무원으로 보는 사람의 죄를 포함한다(2010도13584, 2016도9954). -/
  | bribery
  /-- 조세범 처벌법의 조세포탈(2010. 1. 1. 전 제9조 제1항, 그 뒤 제3조 제1항). 제8조가 함께 드는 조세범 처벌법 제4조·제5조의 죄는 다루지 않는다. -/
  | taxEvasion
  /-- 지방세 포탈. 2012. 4. 1. 시행 법률 제11136호부터 든다(그 전에는 들지 않는다, 2007도7561). -/
  | localTax
  deriving Repr, DecidableEq

/-- 취득한 것(사실). 가액은 `Gain.value`가 정한다. -/
inductive Gain
  /-- 금전(교부받은 돈, 수수·요구·약속한 돈, 횡령한 돈, 대출·외상거래로 내준 돈, 포탈세액). -/
  | cash (amount : Won)
  /-- 편취·갈취한 유가증권(어음·수표 등)의 액면가액. 어음을 할인받아 돈을 받은 것은 `cash`다(98도3282). -/
  | note (face : Won)
  /-- 그 밖의 재물·이익으로서 법원이 인정한 취득 당시의 시가(교환가치). -/
  | asset (market : Won)
  /-- 담보권 등의 부담이 있는 부동산: 시가와 그 부담(채권최고액 범위의 피담보채권액, 압류·가압류
  집행채권액. 대항력 있는 임대차 보증금은 2005도7288의 보충의견에만 나온다). 이미 실행될 수 없게 된 근저당권처럼
  특별한 사정이 있는 부담은 적지 않는다(2005도7288의 "특별한 사정이 없는 한"). -/
  | encumbered (market burden : Won)
  /-- 기망하여 타인의 부동산에 설정하게 한 근저당권: 부동산 시가, 선순위 부담, 채권최고액. 선순위 부담은 원칙적으로
  선순위 채권최고액이고, 특별한 사정이 있으면 실제 피담보채권액이다(2000도137). 횡령에는 `pledge`를 쓴다. -/
  | mortgage (market prior maxClaim : Won)
  /-- 기망하여 받은 보증(선급금보증서 등): 보증한도액. 배임으로 남의 채무를 보증하게 한 경우에는 쓰지 않는다. 그때는 주채무자에게
  변제능력이 있으면 가액을 산정할 수 없다(2014도12619). -/
  | guarantee (limit : Won)
  /-- 보관하던 타인의 재물을 담보로 내놓은 횡령: 담보한 채무액(채권최고액 범위의 피담보채권액). -/
  | pledge (secured : Won)
  /-- 포탈한 증여세: 수증자 한 사람의 과세표준(원심이 공제 없이 과세가액으로 계산했으면 그 과세가액). 세액은 `Gain.value`가 계산한다.
  과세가액을 쓰면 재차증여의 합산과 증여재산공제가 빠진 값이다. -/
  | giftTax (base : Won)
  deriving Repr, DecidableEq

/-- 증여세 산출세액. [법리 gift_tax_rate] 상속세 및 증여세법 제56조·제26조의 세율(법률 제6048호, 2000. 1. 1.~):
1억원 이하 10%, 5억원 이하 1천만원 + 초과액의 20%, 10억원 이하 9천만원 + 30%, 30억원 이하 2억4천만원 + 40%, 그 위 10억4천만원 + 50%. -/
def giftTaxOf (b : Won) : Won :=
  if b ≤ 100000000 then b * 10 / 100
  else if b ≤ 500000000 then 10000000 + (b - 100000000) * 20 / 100
  else if b ≤ 1000000000 then 90000000 + (b - 500000000) * 30 / 100
  else if b ≤ 3000000000 then 240000000 + (b - 1000000000) * 40 / 100
  else 1040000000 + (b - 3000000000) * 50 / 100

/-- 취득한 것의 가액.
* 금전은 받은 전액. 유가증권은 액면(92도1983, 94도2032). 보증은 보증한도액(2005도5567).
* [법리] 부담이 있는 부동산은 시가에서 부담을 뺀다(2005도7288).
* [법리] 근저당권은 부동산의 시가에서 선순위 부담을 뺀 범위 안의 채권최고액이다(2000도137, 2010도12928).
* [법리] 보관하던 재물을 담보로 내놓은 횡령은 재물의 시가가 아니라 담보한 채무액이다(2013도2857, 2009노86). -/
def Gain.value : Gain → Won
  | .cash a => a
  | .note f => f
  | .asset m => m
  | .encumbered m b => max 0 (m - b)
  | .mortgage m p c => max 0 (min (m - p) c)
  | .guarantee l => l
  | .pledge s => s
  | .giftTax b => giftTaxOf b

/-- 그 액수를 실제로 받은 사람(사실). 가액 합산에는 영향이 없다. -/
inductive Taker | self | accomplice
  deriving Repr, DecidableEq

/-- 포탈한 세목과 기간(사실). 기수일이 속한 연도를 정하는 데 쓴다. -/
inductive TaxPeriod
  /-- 부가가치세 `y`년 제1기분. -/
  | vat1 (y : Nat)
  /-- 부가가치세 `y`년 제2기분. -/
  | vat2 (y : Nat)
  /-- 사업연도가 역년(1. 1.~12. 31.)인 내국법인의 `y`년도분 법인세. -/
  | cit (y : Nat)
  /-- `y`년 귀속 종합소득세(확정신고). -/
  | pit (y : Nat)
  /-- 포탈할 목적으로 신고하지 않은 증여세: 증여받은 날 `y`년 `m`월 `d`일. -/
  | giftUnfiled (y m d : Nat)
  /-- 판결문이 기수일(신고·납부기한 등)을 직접 적었다. -/
  | on (d : Date)
  deriving Repr, DecidableEq

/-- 기수에 이르게 하는 신고·납부기한. [법리] 신고·납부기한이 지난 때 기수가 되고, 부가가치세 제1기분은 그해 7. 25.,
제2기분은 이듬해 1. 25., 법인세는 사업연도 종료일부터 3월이다(2000도746). 정부가 결정하여 부과하는 세목·시기에는
결정 뒤 그 납부기한이 지난 때이므로(83도362) `.on`만 쓴다. 종합소득세는 이듬해 5. 31.이다
(소득세법 제70조). 이 기한들은 연말이 아니므로 "지난 때"로 하루를 더해도 연도는 같다.
증여세는 [법리 unfiled_completion] 포탈할 목적으로 신고하지 않아 정부가 결정할 수 없으면 신고기한이 지난 때 기수가 되고
(구 조세범처벌법 제9조의3 제1호 단서, 2010도10968), [법리 gift_filing_term] 신고기한은 증여받은 날부터 3월이다
(상속세 및 증여세법 제68조 제1항). 석 달 뒤의 같은 날로 적는다(달의 마지막 날이나 공휴일에 따른 차이는 보지 않는다. 9월 30일 증여처럼
기한이 연말이 되는 날에는 쓰지 않는다). -/
def TaxPeriod.due : TaxPeriod → Date
  | .vat1 y => y * 10000 + 725
  | .vat2 y => (y + 1) * 10000 + 125
  | .cit y => (y + 1) * 10000 + 331
  | .pit y => (y + 1) * 10000 + 531
  | .giftUnfiled y m d => if m ≤ 9 then y * 10000 + (m + 3) * 100 + d else (y + 1) * 10000 + (m - 9) * 100 + d
  | .on d => d

/-- 한 행위(피해자별·수수별·세목별 한 줄). 판결문이 합계만 적었으면 그 합계를 한 줄로 적고 `multi`로 행위의 수를 가린다. -/
structure Act where
  gain : Gain
  by_ : Taker := .self
  /-- 행위일. 모르면 `none`. -/
  on : Option Date := none
  /-- 나중에 돌려주거나 대가로 준 액수(사실). [법리 no_deduction] 가액에서 빼지 않는다(2006도1614, 2000도1899).
  [법리 tax_no_deduction] 기수에 이른 뒤 납부한 세액도 포탈세액에서 빼지 않는다(83도2540, 2010도10968). -/
  repaid : Option Won := none
  /-- 조세포탈이면 세목과 기간. -/
  period : Option TaxPeriod := none
  deriving Repr, DecidableEq

/-- 포탈한 조세에 대한 피고인의 지위(사실: 판결문이 적은 세법상 지위). -/
inductive TaxRole
  /-- 그 조세의 납세의무자. -/
  | taxpayer
  /-- 납세의무자인 법인의 대표자, 법인·개인의 대리인·사용인·종업원(조세범처벌법 제3조의 행위자). -/
  | actor
  /-- 다른 사람(납세의무자)에게 소득을 지급하면서 그 사람의 조세를 원천징수할 의무를 지는 자. 납세의무자의 대표자·대리인·사용인·종업원으로 적히지 않은 경우다. -/
  | withholder
  deriving Repr, DecidableEq

/-- 한 쟁점(피고인 한 사람, 하나의 죄로 묶을 수 있는지 묻는 행위들)의 세계. -/
structure World where
  /-- 적용이 문제된 가중처벌 조항. -/
  law : Law
  /-- 본죄. 판결문에 없으면 `none`. -/
  base : Option Base
  /-- 문제된 행위들. -/
  acts : List Act
  /-- 판결문이 그 행위들과 액수를 빠짐없이 적었다(합계액을 말했거나 하나뿐인 행위의 액수를 말했다). -/
  exhaustive : Bool
  /-- 행위가 여럿인지. `some false`는 하나(단순일죄)다. 한 행위로 받은 돈을 공범별로 나눠 적었으면 줄이 여럿이어도 하나다. -/
  multi : Option Bool
  /-- 피해자가 여럿인지(재산범죄). -/
  victimsDiffer : Option Bool
  /-- 뇌물죄에서 공여자가 여럿인지. -/
  giversDiffer : Option Bool
  /-- 피해자마다 따로 기망·임무위배 등을 했는지. -/
  separateActs : Option Bool
  /-- 별개의 죄로 나눈 **죄별** 액수가 모두 이 액수에 미치지 못한다. 같은 피해자에 대한 여러 행위가 한 죄이면 그 합계로 본다. -/
  eachBelow : Option Won
  /-- 조세포탈에서 문제된 연도(1. 1.~12. 31.). -/
  year : Option Nat
  /-- 조세포탈에서 피고인이 납세의무자도, 법인의 대표자·대리인·사용인·종업원 등 행위자도 아니어서 여러 납세의무자의
  포탈에 공범으로만 가담했는지. -/
  outsider : Option Bool
  /-- 조세포탈에서 문제된 조세에 대한 피고인의 지위. `none`은 모름. -/
  taxRole : Option TaxRole := none
  /-- 공여자가 외국인(외국법인)인지(1990. 12. 31. 전 특정범죄가중법 제2조 제2항). -/
  foreignGiver : Option Bool
  /-- 범행이 시작된 날. -/
  startedOn : Option Date
  /-- 시작한 날은 모르지만 첫 행위가 이날 이후인 것은 인정된다("1986. 12. 중순"이면 그 달 1일). -/
  startedNotBefore : Option Date
  /-- 범행이 끝난 날(포괄일죄는 마지막 행위일). -/
  endedOn : Option Date
  /-- 끝난 날은 모르지만 마지막 행위가 이날 이후인 것은 인정된다. -/
  endedNotBefore : Option Date
  /-- 【원심판결】 줄의 선고일. 재판시법을 고르는 기준으로 쓴다. 이 판결이 항소심이면 제1심 선고일이어서 실제 재판시보다
  이르다. 그 사이에 기준액이 바뀌었으면 `none`으로 둔다. -/
  lowerOn : Option Date
  /-- 판결문(참조조문 포함)이 그 행위에 적용한 법을 "개정되기 전의 것"이라고 적은 그 개정법의 시행일. 판결문은 공포일을 적으므로
  공포일과 시행일이 다른 개정이면 시행일로 바꿔 적는다. -/
  citedOldBefore : Option Date
  /-- 뇌물 가운데 2008. 12. 26. 이후에 받은 액수(특정범죄가중법 제2조 제2항 시행일). -/
  bribeSinceFine : Option Won
  /-- [평가] 본죄가 성립한다(액수와 죄수 말고는 유죄). -/
  baseCrime : Prop
  /-- [평가] 단일하고 계속된 범의 아래 한 것이다. -/
  singleIntent : Prop
  /-- [평가] 같은 종류의 범행을 같은(비슷한) 방법으로 되풀이했다. -/
  sameMethod : Prop
  /-- [평가] 피해자가 여럿이어도 피해법익이 동일하다고 볼 사정이 있다(부부의 공동재산 등, 2023도13514). -/
  sharedInterest : Prop
  /-- [평가] 재산상 이익은 있으나 문제된 이익 **전부**의 가액을 구체적으로 산정할 수 없다. 일부만이면 그 행위를 `acts`에서 뺀다(98도3282). -/
  unascertainable : Prop

/-! ## 본죄의 범위 -/

/-- 그 본죄가 조항에 들기 시작한 날. -/
def coveredFrom (w : World) : Date :=
  match w.law, w.base with
  | .property, some .computerFraud => 20180320
  | .property, some .specialExtortion => 20160106
  | .tax, some .localTax => 20120401
  | l, _ => created l

/-- 본죄가 그 조항이 가중하는 죄다. 새로 들어간 죄는 그 시행일 이후의 행위에만 든다. -/
def Covered (w : World) : Prop :=
  match w.law, w.base with
  | .property, some .fraud | .property, some .extortion | .property, some .habitual
  | .property, some .embezzlement | .property, some .breach => True
  | .property, some .computerFraud => ∃ e, w.endedOn = some e ∧ 20180320 ≤ e
  | .property, some .specialExtortion => ∃ e, w.endedOn = some e ∧ 20160106 ≤ e
  | .bribe, some .bribery => True
  | .tax, some .taxEvasion => True
  | .tax, some .localTax => ∃ e, w.endedOn = some e ∧ 20120401 ≤ e ∧
      ∀ x ∈ w.acts, ∃ p, x.period = some p ∧ 20120401 ≤ p.due
  | _, _ => False

/-! ## 죄수 -/

/-- 피해법익이 같다: 피해자가 하나이거나(재산범죄), 피해법익이 동일하다고 볼 사정이 있다.
뇌물죄에서 공여자가 여럿임이 알려졌으면
`sharedInterest`를 요구한다. 2011도4260·74노205는 공여자별로 죄를 나눴고, 공여자가 다른 수수를 하나로 묶은 판시는 찾지 못했다. -/
def SameInterest (w : World) : Prop :=
  (w.law = .bribe ∧ w.giversDiffer ≠ some true) ∨ w.victimsDiffer = some false ∨ w.sharedInterest

/-- 여러 행위가 포괄일죄다.
* [법리] 상습범은 전체가 포괄일죄다(86도1012, 2001도3206). 상습범으로 처단된 확정판결로 끊긴 부분은 `acts`에 넣지 않는다.
* [법리] 단일하고 계속된 범의 아래 동종의 범행을 일정 기간 되풀이하고 피해법익도 같으면 포괄일죄다
  (90도1588, 2009도8265, 89도582). -/
def Merged (w : World) : Prop :=
  w.base = some .habitual ∨ (w.singleIntent ∧ w.sameMethod ∧ SameInterest w)

/-- 하나의 죄다: 행위가 하나이거나 포괄일죄다. 재산범죄에서 한 행위로 여러 피해자를 해쳤으면 피해자별로 죄가 서므로
(상상적 경합, 2014도16980) 피해법익이 같다고 볼 사정이 있거나 상습범이어야 한다. -/
def OneCrime (w : World) : Prop :=
  (w.multi = some false ∧ (w.law = .property → w.victimsDiffer = some true → w.sharedInterest ∨ w.base = some .habitual)) ∨
  (w.multi = some true ∧ Merged w)

/-- 여러 행위가 각각 별개의 죄다(실체적 경합이든 상상적 경합이든). 상습범이 아님이 알려져야 한다.
* [법리] 여러 피해자에게 따로 기망(임무위배)했으면 범의가 단일하고 방법이 같아도 피해자별로 죄가 선다
  (89도582, 93도743). 다만 피해법익이 동일하다고 볼 사정이 없어야 한다(2011도769, 2023도13514).
* [법리] 한 행위로 여러 피해자를 해쳐도 피해자별로 죄가 서고 상상적 경합이 된다(2014도16980).
* 범의가 단일하지 않거나 범행방법이 같지 않으면 별개의 죄다.
* 공여자가 여럿인 뇌물은 피해법익이 같다고 볼 사정이 없으면 공여자별로 죄가 선다(하급심 71노176, 74노205).
* [법리] 조세포탈의 신분이 없는 공범은 납세의무자별로 죄가 선다(97도2429). 행위자로서 포탈한 경우와 다르다(2004도7141, 2017도21429). -/
def Separate (w : World) : Prop :=
  (w.law = .property ∧ (∃ b, w.base = some b ∧ b ≠ .habitual) ∧ w.victimsDiffer = some true ∧
    (w.separateActs = some true ∨ w.multi = some false) ∧ ¬ w.sharedInterest) ∨
  (w.law ≠ .tax ∧ (∃ b, w.base = some b ∧ b ≠ .habitual) ∧ w.multi = some true ∧ (¬ w.singleIntent ∨ ¬ w.sameMethod)) ∨
  (w.law = .tax ∧ w.outsider = some true) ∨
  (w.law = .bribe ∧ w.base = some .bribery ∧ w.multi = some true ∧ w.giversDiffer = some true ∧
    w.victimsDiffer ≠ some false ∧ ¬ w.sharedInterest)

theorem not_oneCrime_of_separate (w : World) (hl : w.law ≠ .tax) (h : Separate w) : ¬ OneCrime w := by
  have hh : ∀ {b}, w.base = some b → b ≠ .habitual → w.base ≠ some .habitual := by
    intro b hb hne h2; rw [hb] at h2; exact hne (Option.some.inj h2)
  rcases h with ⟨hp, ⟨b, hb, hne⟩, hv, _, hn⟩ | ⟨_, ⟨b, hb, hne⟩, hm, hs⟩ | ⟨ht, _⟩ |
    ⟨_, hb, hm, hg, hv, hn⟩
  · rintro (⟨_, h1⟩ | ⟨_, h2 | ⟨_, _, ⟨h5, _⟩ | h5 | h5⟩⟩)
    · rcases h1 hp hv with h | h
      · exact hn h
      · exact hh hb hne h
    · exact hh hb hne h2
    · rw [hp] at h5; cases h5
    · rw [hv] at h5; cases h5
    · exact hn h5
  · rintro (⟨h1, _⟩ | ⟨_, h2 | ⟨h3, h4, _⟩⟩)
    · rw [hm] at h1; cases h1
    · exact hh hb hne h2
    · rcases hs with hs | hs
      · exact hs h3
      · exact hs h4
  · exact absurd ht hl
  · rintro (⟨h1, _⟩ | ⟨_, h2 | ⟨_, _, ⟨_, h5⟩ | h5 | h5⟩⟩)
    · rw [hm] at h1; cases h1
    · exact hh hb (by decide) h2
    · exact h5 hg
    · exact hv h5
    · exact hn h5

/-! ## 액수의 합산 -/

/-- 행위들의 가액 합계.
[법리] 공범 전원이 받은 것을 합한다. 실제로 나누어 가진 몫을 보지 않는다(91도1911, 99도1557).
[법리 no_deduction] 돌려준 돈이나 지급한 대가(`repaid`)를 빼지 않는다(2006도1614, 2000도1899, `sumActs_ignores`). -/
def sumActs (as : List Act) : Won := (as.map (fun a => a.gain.value)).sum

/-- 조항이 시행된 뒤의 행위들. 날짜를 모르는 행위는 여기에 남기되 `DatesOk`가 따로 막는다.
[법리] 조항 시행 전후에 걸친 포괄일죄는 시행 뒤의 가액만으로 가중 요건을 본다(86도1012. 2011도4260은 제2조 제2항 벌금에 관한 같은 취지). -/
def countedActs (w : World) : List Act :=
  w.acts.filter (fun a => match a.on with
    | some d => decide (coveredFrom w ≤ d)
    | none => true)

/-- 조항 시행 전의 행위가 섞였는지 가릴 수 있다: 모든 행위의 날짜를 알거나, 행위가 하나뿐이거나(그때는 `Applies`가
그 날짜로 가린다), 범행을 시작한 날이 조항 시행일 이후로 알려져 있다. -/
def DatesOk (w : World) : Prop :=
  (∀ a ∈ w.acts, a.on ≠ none) ∨ w.multi = some false ∨
  (∃ s, (w.startedOn = some s ∨ w.startedNotBefore = some s) ∧ coveredFrom w ≤ s)

/-- 연도 `y`에 기수가 된 포탈세액의 합계. 세목·과세기간·납세의무자를 가리지 않는다. 기수일을 모르는 행위가
있으면 `none`.
[법리] "연간"은 1. 1.부터 12. 31.까지이고 각 세목의 과세기간과 관계없이 그 연도에 포탈한 모든 세액을 합한다
(99도3822, 2000도4880, 2000도746). 납세의무자로서 포탈한 것과 행위자로서 포탈한 것도 합한다(2004도7141, 2017도21429).
[법리 tax_no_deduction] 기수에 이른 뒤 납부한 세액(`repaid`)은 빼지 않는다(83도2540, 2010도10968). -/
def yearSum (y : Nat) : List Act → Option Won
  | [] => some 0
  | a :: as =>
    match a.period, yearSum y as with
    | some p, some s => some (if Date.year p.due = y then a.gain.value + s else s)
    | _, _ => none

/-- 하나의 죄의 액수가 `a`다. 판결문이 액수를 빠짐없이 적었을 때(`exhaustive`)만 선다.
조세포탈은 연도마다 하나의 죄다(2000도4880). 신분이 없는 공범에게는 이 합산을 쓰지 않는다(97도2429). 원천징수의무자이고
행위자의 신분이 있다는 것(`outsider = some false`)이 알려지지 않았으면 신분 없는 공범과 같이 본다.
그 연도에 기수가 된 세액이 없으면(합계 0) 서지 않는다. -/
def AmountIs (w : World) (a : Won) : Prop :=
  w.exhaustive = true ∧
  match w.law with
  | .tax => ¬ (w.outsider = some true ∨ (w.outsider = none ∧ w.taxRole = some .withholder)) ∧ ∃ y, w.year = some y ∧ yearSum y w.acts = some a ∧ 0 < a
  | _ => OneCrime w ∧ DatesOk w ∧ sumActs (countedActs w) = a

/-- 행위가 셋이고 그 셋을 알면 목록이 정해진다. -/
theorem acts_eq_three (l : List Act) (x y z : Act) (h0 : l[0]? = some x) (h1 : l[1]? = some y)
    (h2 : l[2]? = some z) (h3 : l.length = 3) : l = [x, y, z] := by
  rcases l with _ | ⟨a, _ | ⟨b, _ | ⟨c, _ | ⟨d, l⟩⟩⟩⟩
  · cases h3
  · cases h3
  · cases h3
  · simp at h0 h1 h2; simp [h0, h1, h2]
  · simp at h3

/-- 행위가 셋이고 가액만 알 때. -/
theorem acts_gains_three (l : List Act) (x y z : Gain) (h0 : (l[0]?).map (·.gain) = some x)
    (h1 : (l[1]?).map (·.gain) = some y) (h2 : (l[2]?).map (·.gain) = some z) (h3 : l.length = 3) :
    ∃ a b c, l = [a, b, c] ∧ a.gain = x ∧ b.gain = y ∧ c.gain = z := by
  rcases l with _ | ⟨a, _ | ⟨b, _ | ⟨c, _ | ⟨d, l⟩⟩⟩⟩
  · cases h3
  · cases h3
  · cases h3
  · simp at h0 h1 h2; exact ⟨a, b, c, rfl, h0, h1, h2⟩
  · simp at h3

/-! ## 적용할 시행본 -/

/-- 액수 `a`에 적용되는 호가 `r`이다(`none`이면 가중처벌 조항에 들지 않는다).
* 끝난 날과 원심 선고일을 알면 형법 제1조에 따라 고른다. 포괄일죄는 끝난 날의 법을 행위시법으로 본다.
* 원심 선고일을 모르고 판결문이 `d`에 개정되기 전의 것을 적용했다고 적었으면, 행위시부터 그 개정 직전까지에서 고른다.
* 그런 표기도 없으면 뒤의 어느 시행본도 더 가볍지 않을 때에만 행위시법으로 선다.
* 끝난 날의 하한만 알면, 하한부터 원심 선고일까지 어느 날에 끝났더라도 같은 호일 때에만 선다(시행본이 바뀌는 날마다 확인한다).
* 끝난 날의 하한만 알고 원심 선고일도 모르면, 하한 뒤 어느 날에 끝나 언제 재판받았어도 같은 호일 때에만 선다.
* 날짜가 없고 판결문이 "~ 개정되기 전의 것"을 적용했다고 적었으면 그 직전 시행본이다.
원심 선고 뒤 상고심 선고 전의 개정은 보지 않는다(이 영역의 판결에 그런 것이 있는지는 `docs/agg3/rules_notes.md`). -/
def Applies (w : World) (a : Won) (r : Option Bracket) : Prop :=
  match w.endedOn, w.endedNotBefore, w.lowerOn, w.citedOldBefore with
  | some e, _, some j, _ => e ≤ j ∧ r = lightest w.law e j a
  | some e, _, none, some d => e < d ∧ r = lightest w.law e (d - 1) a
  | some e, _, none, none => lightest w.law e 99991231 a = lightest w.law e e a ∧ r = lightest w.law e e a
  | none, some n, some j, _ => n ≤ j ∧ r = lightest w.law n j a ∧
      ∀ v ∈ (versions w.law).filter (fun v => decide (n < v.from_) && decide (v.from_ ≤ j)),
        lightest w.law v.from_ j a = r
  | none, _, _, some d => r = lightest w.law (d - 1) (d - 1) a
  | none, some n, none, none => r = lightest w.law n 99991231 a ∧
      ∀ v ∈ (versions w.law).filter (fun v => decide (n < v.from_)), lightest w.law v.from_ 99991231 a = r
  | _, _, _, _ => False

/-- 외국인 공여자의 낮은 기준액(1990. 12. 31. 전 특정범죄가중법 제2조 제2항)이 걸리지 않는다. -/
def DomesticOk (w : World) : Prop :=
  w.law = .bribe → w.foreignGiver = some false ∨
    (∃ e, w.endedOn = some e ∧ 19901231 ≤ e) ∨ (∃ e, w.endedNotBefore = some e ∧ 19901231 ≤ e) ∨
    (w.endedOn = none ∧ ∃ d, w.citedOldBefore = some d ∧ 19901231 < d)

/-! ## 결론 -/

/-- 액수 요건: 하나의 죄의 액수가 제`n`호에 든다. 외국인 공여자임이 알려졌으면 낮은 기준액이 걸리지 않아야 한다. -/
def Meets (w : World) (n : Nat) : Prop :=
  Covered w ∧ (w.law = .bribe → w.foreignGiver = some true → DomesticOk w) ∧ ∃ a b, AmountIs w a ∧ Applies w a (some b) ∧ b.num = n

/-- 제`n`호로 가중처벌된다. -/
def Aggravated (w : World) (n : Nat) : Prop := w.baseCrime ∧ Meets w n

/-- 별개의 죄 각각의 액수가 모두 가장 낮은 기준액에 못 미친다. -/
def EachUnder (w : World) : Prop :=
  ∃ b, w.eachBelow = some b ∧ Applies w (b - 1) none

/-- 문제된 행위 전부의 가액을 합해도 기준액에 못 미친다. 가액이 음수가 아니면 어느 묶음도 이 합계를 넘지 않는다. -/
def AllUnder (w : World) : Prop :=
  w.law ≠ .tax ∧ w.exhaustive = true ∧ (∀ x ∈ w.acts, 0 ≤ x.gain.value) ∧ Applies w (sumActs (countedActs w)) none

/-- 그 본죄가 조항에 들기 전에 원심판결이 선고됐거나 범행이 끝났다(2007도7561). 형벌 규정은 소급하지 않는다(형법 제1조 제1항). -/
def BeforeCoverage (w : World) : Prop :=
  ((w.law = .property ∧ (w.base = some .computerFraud ∨ w.base = some .specialExtortion)) ∨
    (w.law = .tax ∧ w.base = some .localTax)) ∧
  ((∃ e, w.endedOn = some e ∧ e < coveredFrom w) ∨ (∃ j, w.lowerOn = some j ∧ j < coveredFrom w))

/-- 가중처벌 조항에 해당하지 않는다(본죄로만 처벌할 수 있다). 다음 가운데 하나가 알려진 경우다.
1. 하나의 죄의 액수가 정해졌고 어느 호의 기준액에도 못 미친다.
2. 별개의 죄들이고 각 액수가 모두 기준액에 못 미친다. [법리] 경합범의 액수는 합하지 않는다(89도582, 93도743).
3. [법리] 문제된 이익 전부의 가액을 구체적으로 산정할 수 없다(2001도3531, 2012도5220, 2022도3771). 일부만 산정할 수 없으면
   그 부분을 합계에서 뺄 뿐이다(98도3282).
4. 죄수가 어떻든 모두 합한 액수가 기준액에 못 미친다.
5. 그 본죄가 조항에 들기 전의 행위다(2012. 4. 1. 전 지방세 포탈 등). -/
def Excluded (w : World) : Prop :=
  DomesticOk w ∧
  ((∃ a, AmountIs w a ∧ Applies w a none) ∨ (Separate w ∧ EachUnder w) ∨ (w.exhaustive = false ∧ w.unascertainable) ∨ AllUnder w ∨ BeforeCoverage w)

/-- 여러 납세의무자의 조세포탈에 가담한 원천징수의무자가 제8조의 가중처벌에서 벗어난다.
[법리] 원천징수의무자는 납세의무자도 조세범처벌법 제3조의 행위자도 아니어서 조세포탈의 독자적 주체가 될 수 없고 공범이 될
수 있을 뿐이다(2004도5818, 97도2429). 그래서 죄는 납세의무자별로 서고 연간 포탈세액도 납세의무자별로 나누어 본다(97도2429).
`outsider`를 사실로 받지 않고 지위에서 끌어내는 갈래다. 납세의무자별 액수(`eachBelow`)가 모두 기준액에 못 미쳐야 한다. -/
def WithholderExcluded (w : World) : Prop :=
  w.law = .tax ∧ w.taxRole = some .withholder ∧ EachUnder w

/-- 특정범죄가중법 제2조 제2항(2008. 12. 26. 시행 법률 제9169호) 벌금의 기준 수뢰액.
[법리] 시행 전후에 걸친 포괄일죄는 시행 뒤에 받은 액수만 기준이 된다(2011도4260). 벌금은 그 2배 이상 5배 이하다. -/
def FineBasis (w : World) (a : Won) : Prop :=
  w.law = .bribe ∧ w.base = some .bribery ∧ w.baseCrime ∧ w.bribeSinceFine = some a ∧ 0 < a

/-- 벌금 `f`가 병과할 수 있는 범위 안이다(감경 전). -/
def FineInRange (w : World) (f : Won) : Prop := ∃ a, FineBasis w a ∧ 2 * a ≤ f ∧ f ≤ 5 * a

/-! ## 일반 정리 -/

theorem amountIs_unique (w : World) {a b : Won} (ha : AmountIs w a) (hb : AmountIs w b) : a = b := by
  obtain ⟨_, ha⟩ := ha
  obtain ⟨_, hb⟩ := hb
  cases h : w.law <;> simp only [h] at ha hb
  · exact ha.2.2.symm.trans hb.2.2
  · exact ha.2.2.symm.trans hb.2.2
  · obtain ⟨_, y, hy, h1, _⟩ := ha
    obtain ⟨_, z, hz, h2, _⟩ := hb
    rw [hy] at hz; cases hz
    rw [h1] at h2; exact Option.some.inj h2

theorem applies_unique (w : World) {a : Won} {r s : Option Bracket} (hr : Applies w a r) (hs : Applies w a s) :
    r = s := by
  unfold Applies at hr hs
  split at hr <;> simp_all

/-- 적극 결론과 소극 결론은 함께 서지 않는다. -/
theorem excluded_sound (w : World) (n : Nat) (h : Excluded w) : ¬ Aggravated w n := by
  rintro ⟨_, hcov, _, a, b, ha, hb, _⟩
  obtain ⟨_, ⟨a', ha', h0⟩ | ⟨hs, _⟩ | ⟨h, _⟩ | ⟨hl, _, _, h0⟩ | hbc⟩ := h
  · cases amountIs_unique w ha ha'
    cases applies_unique w hb h0
  · obtain ⟨_, ha⟩ := ha
    cases h : w.law <;> simp only [h] at ha
    · exact not_oneCrime_of_separate w (by rw [h]; decide) hs ha.1
    · exact not_oneCrime_of_separate w (by rw [h]; decide) hs ha.1
    · rcases hs with ⟨h', _⟩ | ⟨h', _⟩ | ⟨_, h'⟩ | ⟨h', _⟩
      · rw [h] at h'; cases h'
      · exact h' h
      · exact ha.1 (Or.inl h')
      · rw [h] at h'; cases h'
  · rw [ha.1] at h; cases h
  · obtain ⟨_, ha⟩ := ha
    cases h : w.law <;> simp only [h] at ha
    · rw [ha.2.2] at h0; cases applies_unique w hb h0
    · rw [ha.2.2] at h0; cases applies_unique w hb h0
    · exact hl h
  · obtain ⟨hk, hd⟩ := hbc
    have key : ∃ e, w.endedOn = some e ∧ coveredFrom w ≤ e := by
      rcases hk with ⟨hl, hs | hs⟩ | ⟨hl, hs⟩ <;> simp only [Covered, hl, hs] at hcov
      · obtain ⟨e, he, h1⟩ := hcov; exact ⟨e, he, by simpa [coveredFrom, hl, hs] using h1⟩
      · obtain ⟨e, he, h1⟩ := hcov; exact ⟨e, he, by simpa [coveredFrom, hl, hs] using h1⟩
      · obtain ⟨e, he, h1, _⟩ := hcov; exact ⟨e, he, by simpa [coveredFrom, hl, hs] using h1⟩
    obtain ⟨e, he, h1⟩ := key
    rcases hd with ⟨e', he', h2⟩ | ⟨j, hj, h2⟩
    · rw [he] at he'; cases he'; exact Nat.lt_irrefl _ (Nat.lt_of_lt_of_le h2 h1)
    · simp only [Applies, he, hj] at hb
      exact Nat.lt_irrefl _ (Nat.lt_of_lt_of_le h2 (Nat.le_trans h1 hb.1))

/-- 원천징수의무자의 갈래와 적극 결론도 함께 서지 않는다(행위자의 신분이 따로 알려진 경우는 말하지 않는다). -/
theorem withholderExcluded_sound (w : World) (n : Nat) (h : WithholderExcluded w) (ho : w.outsider ≠ some false) :
    ¬ Aggravated w n := by
  rintro ⟨_, _, _, a, b, ⟨_, ha⟩, _⟩
  simp only [h.1] at ha
  refine ha.1 ?_
  match hw : w.outsider with
  | some true => exact Or.inl rfl
  | some false => exact absurd hw ho
  | none => exact Or.inr ⟨rfl, h.2.1⟩

/-- 돌려준 액수나 누가 받았는지는 합계에 영향이 없다. -/
theorem sumActs_ignores (a : Act) (t : Taker) (r : Option Won) (as : List Act) :
    sumActs ({ a with by_ := t, repaid := r } :: as) = sumActs (a :: as) := rfl

/-- 모델을 적을 때 쓰는 기본값. -/
def World.base0 : World where
  law := .property
  base := none
  acts := []
  exhaustive := false
  multi := none
  victimsDiffer := none
  separateActs := none
  giversDiffer := none
  eachBelow := none
  year := none
  outsider := none
  foreignGiver := none
  startedOn := none
  startedNotBefore := none
  endedOn := none
  endedNotBefore := none
  lowerOn := none
  citedOldBefore := none
  bribeSinceFine := none
  baseCrime := False
  singleIntent := False
  sameMethod := False
  sharedInterest := False
  unascertainable := False

/-- 아무것도 모르는 세계에서는 어느 결론도 서지 않는다. -/
theorem base0_silent : ¬ Excluded World.base0 ∧ ∀ n, ¬ Aggravated World.base0 n := by
  refine ⟨?_, fun n h => h.1⟩
  rintro ⟨_, ⟨a, ⟨h, _⟩, _⟩ | ⟨_, b, hb, _⟩ | ⟨_, h⟩ | ⟨_, h, _⟩ | ⟨h, _⟩⟩
  · exact absurd h (by decide)
  · cases hb
  · exact h
  · exact absurd h (by decide)
  · simp [World.base0] at h

#assert_no_extra_axioms excluded_sound
#assert_no_extra_axioms base0_silent
#assert_no_extra_axioms withholderExcluded_sound

/-! ## 경계와 반례의 확인 -/

section Tests

private def n (l : Law) (e j : Date) (a : Won) : Option Nat := (lightest l e j a).map (·.num)

-- 기준액의 경계: "이상"은 같은 액수를 넣고 1원 모자라면 뺀다.
example : n .property 20200101 20210101 500000000 = some 2 := by decide
example : n .property 20200101 20210101 499999999 = none := by decide
example : n .property 20200101 20210101 5000000000 = some 1 := by decide
example : n .property 20200101 20210101 4999999999 = some 2 := by decide
example : n .bribe 20200101 20210101 30000000 = some 3 := by decide
example : n .bribe 20200101 20210101 29999999 = none := by decide
example : n .bribe 20200101 20210101 50000000 = some 2 := by decide
example : n .bribe 20200101 20210101 100000000 = some 1 := by decide
example : n .tax 20200101 20210101 500000000 = some 2 := by decide
example : n .tax 20200101 20210101 499999999 = none := by decide
example : n .tax 20200101 20210101 1000000000 = some 1 := by decide
-- 시행일의 경계.
example : n .property 19831231 19831231 9000000000 = none := by decide
example : n .property 19840101 19840101 100000000 = some 3 := by decide
example : n .property 19901230 19901230 100000000 = some 3 := by decide
example : n .property 19901231 19901231 100000000 = none := by decide
example : n .bribe 20060329 20060329 10000000 = some 2 := by decide
example : n .bribe 20060330 20060330 10000000 = none := by decide
example : n .bribe 19801217 19801217 500000 = some 2 := by decide
example : n .bribe 19801218 19801218 500000 = none := by decide
-- 형법 제1조 제2항: 기준액이 오르기 전의 행위도 재판 전에 바뀌면 가벼운 새 법.
example : n .bribe 20050101 20070101 10000000 = none := by decide
example : n .bribe 20050101 20060329 10000000 = some 2 := by decide
example : n .bribe 20050101 20070101 50000000 = some 2 := by decide
-- 4천만 원은 두 시행본 모두 5년 이상이어서 행위시법(제2호) 그대로다.
example : n .bribe 20050101 20070101 40000000 = some 2 := by decide
-- 91도1911: 5억 원은 개정 전후로 형의 경중이 없어 행위시법(개정 전 제3호)이다.
example : n .property 19900601 19910627 500000000 = some 3 := by decide
-- 개정 전 50억 원은 새 법 제1호(무기 또는 5년 이상)가 가볍다.
example : (lightest .property 19900601 19910627 5000000000).map (·.least) = some 5 := by decide
-- 기수 연도: 1996년 제1기 부가가치세는 1996년, 제2기분과 1996년도 법인세는 1997년이다(2000도746).
example : Date.year (TaxPeriod.due (.vat1 1996)) = 1996 := by decide
example : Date.year (TaxPeriod.due (.vat2 1996)) = 1997 := by decide
example : Date.year (TaxPeriod.due (.cit 1996)) = 1997 := by decide
example : yearSum 1997 [⟨.cash 3, .self, none, none, some (.vat1 1996)⟩, ⟨.cash 5, .self, none, none, some (.cit 1996)⟩]
    = some 5 := by decide
example : yearSum 1997 [⟨.cash 3, .self, none, none, none⟩] = none := by decide
-- 가액.
example : (Gain.encumbered 700000000 250000000).value = 450000000 := by decide
example : (Gain.encumbered 100 250).value = 0 := by decide
example : (Gain.mortgage 1000 300 900).value = 700 := by decide
example : (Gain.mortgage 1000 300 600).value = 600 := by decide
-- 증여세: 2010도10968 원심의 계산과 같다.
example : (Gain.giftTax 1287540000).value = 355016000 := by decide
example : (Gain.giftTax 1888392000).value = 595356800 := by decide
example : (Gain.giftTax 1476379200).value = 430551680 := by decide
example : Date.year (TaxPeriod.due (.giftUnfiled 2003 12 26)) = 2004 := by decide
example : Date.year (TaxPeriod.due (.giftUnfiled 2003 9 15)) = 2003 := by decide

-- 검토에서 찾은 반례의 회귀 시험.
-- 컴퓨터등 사용사기: 시행 전 9억 원은 세지 않고 시행 뒤 100만 원만 센다.
example : sumActs (countedActs { World.base0 with
    base := some .computerFraud
    acts := [⟨.cash 900000000, .self, some 20170101, none, none⟩, ⟨.cash 1000000, .self, some 20180401, none, none⟩] })
    = 1000000 := by decide
-- 2012. 4. 1. 전에 기수가 된 지방세 포탈은 제8조에 들지 않는다.
example : ¬ Covered { World.base0 with law := .tax, base := some .localTax, endedOn := some 20120331 } := by
  simp [Covered, World.base0]
-- 외국인 공여자임이 알려진 1985년의 뇌물은 제1항의 호로 서지 않는다.
example (n : Nat) (a : List Act) : ¬ Meets { World.base0 with
    law := .bribe, base := some .bribery, acts := a, foreignGiver := some true, endedOn := some 19850101 } n := by
  rintro ⟨_, h, _⟩
  have := h rfl rfl
  simp [DomesticOk, World.base0] at this
-- 한 행위로 여러 피해자를 해쳤으면(상습범이 아니고 법익이 같다고 볼 사정이 없으면) 하나의 죄가 아니다.
example : ¬ OneCrime { World.base0 with base := some .fraud, multi := some false, victimsDiffer := some true } := by
  simp [OneCrime, World.base0]
-- 산정할 수 없는 이익이 있어도 액수를 빠짐없이 적은 판결에는 산정 불능 갈래가 서지 않는다.
example : ¬ Excluded { World.base0 with
    base := some .habitual, acts := [⟨.cash 1000000000, .self, none, none, none⟩], exhaustive := true
    multi := some true, startedOn := some 20000101, endedOn := some 20010101, lowerOn := some 20020101
    unascertainable := True } := by
  intro h
  refine excluded_sound { World.base0 with
    base := some .habitual, acts := [⟨.cash 1000000000, .self, none, none, none⟩], exhaustive := true
    multi := some true, startedOn := some 20000101, endedOn := some 20010101, lowerOn := some 20020101
    unascertainable := True, baseCrime := True } 2 h ⟨trivial, trivial, fun h => Law.noConfusion (show Law.property = Law.bribe from h), 1000000000, ⟨2, 500000000, 1, 3⟩, ⟨rfl, ?_⟩, ?_, rfl⟩
  · exact ⟨Or.inr ⟨rfl, Or.inl rfl⟩, Or.inr (Or.inr ⟨20000101, Or.inl rfl, by decide⟩), by decide⟩
  · exact ⟨by decide, by decide⟩
-- 납세의무자나 행위자에게는 원천징수의무자의 갈래가 서지 않고, 한 납세의무자분이라도 기준액 이상이면 서지 않는다.
example (w : World) (h : w.taxRole = some .actor) : ¬ WithholderExcluded w := by
  rintro ⟨_, h1, _⟩
  rw [h] at h1; cases h1
example : ¬ WithholderExcluded { World.base0 with
    law := .tax, taxRole := some .withholder, eachBelow := some 200000001, endedOn := some 19920630, lowerOn := some 19970909 } := by
  rintro ⟨_, _, b, hb, ha⟩
  cases hb
  exact absurd ha.2 (by decide)
-- 연도에 든 세액이 없으면 액수가 서지 않는다.
example (a : Won) : ¬ AmountIs { World.base0 with law := .tax, exhaustive := true, year := some 2020, acts := [] } a := by
  rintro ⟨_, _, y, _, h, h0⟩
  have h1 : (0 : Won) = a := Option.some.inj h
  rw [← h1] at h0
  exact absurd h0 (by decide)

end Tests

end VJK.Crim.AmountTier
