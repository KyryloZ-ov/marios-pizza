<?php
declare(strict_types=1);

class Lieferant
{
    private string $name;
    private string $telefon;

    public function __construct(string $name, string $telefon)
    {
        $this->name = $name;
        $this->telefon = $telefon;
    }

    public function setTelefon(string $t): void
    {
        $this->telefon = $t;
    }

    public function getName(): string
    {
        return $this->name;
    }
}

class Ware
{
    private string $bezeichnung;
    private string $einheit;
    private float $preis;

    public function __construct(
        string $bezeichnung,
        string $einheit,
        float $preis
    ){
        $this->bezeichnung = $bezeichnung;
        $this->einheit = $einheit;
        $this->preis = $preis;
    }

    public function getPreis(): float
    {
        return $this->preis;
    }
}

Class Einkaufsposition
{
    private float $menge;
    private Ware $ware;

    public function __construct(
        Ware $ware,
        float $menge,
    ){
        $this->ware = $ware;
        $this->menge = $menge;
    }

    public function getSumme(): float
    {
        return $this->menge * $this->ware->getPreis();
    }
}

Class Einkauf
{
    private static int $anzahl = 0;
    private string $einkaufNr;
    private string $datum;
    private Lieferant $lieferant;
    private array $positionen = [];

    public function __construct(
        Lieferant $lieferant,
        string $datum
    ){
        $this->lieferant = $lieferant;
        $this->datum = $datum;
        self::$anzahl ++;
        $this->einkaufNr = "E" . self::$anzahl;
    }

    public static function getAnzahl(): int
    {
        return self::$anzahl;
    }

    public function positionHinzufuegen(
        Ware $ware,
        float $menge
    ): void {
        $this->positionen[] = new Einkaufsposition($ware, $menge);
    }

    public function berechneSumme(): float
    {
        $summe = 0.0;

        foreach ($this->positionen as $position){
            $summe += $position->getSumme();
        }

        return $summe;
    }

    public function getEinkaufNr(): string
    {
        return $this->einkaufNr;
    }
}

// Test
$bella = new Lieferant('Bella Farina', '+1 718 555 0301');
$mehl = new Ware('Mehl Tipo 00', 'kg', 1.20);
$hefe = new Ware('Hefe', 'kg', 4.50);

$e1 = new Einkauf($bella, '2026-09-01');
$e1->positionHinzufuegen($mehl, 25);
$e1->positionHinzufuegen($hefe, 2);

echo $e1->getEinkaufNr() . ' bei '. $bella->getName() .': '. number_format($e1->berechneSumme(), 2) . " Dollar\n";
