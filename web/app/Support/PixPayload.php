<?php

namespace App\Support;

use Illuminate\Support\Str;

/**
 * Texto "PIX copia e cola" (BR Code estatico, sem valor): o mesmo que vai dentro do QR Code.
 */
class PixPayload
{
    public static function make(string $key, string $name, string $city): string
    {
        $payload = self::field('00', '01')
            . self::field('26', self::field('00', 'br.gov.bcb.pix') . self::field('01', $key))
            . self::field('52', '0000')
            . self::field('53', '986')
            . self::field('58', 'BR')
            . self::field('59', self::text($name, 25))
            . self::field('60', self::text($city, 15))
            . self::field('62', self::field('05', '***'))
            . '6304';

        return $payload . self::crc16($payload);
    }

    private static function field(string $id, string $value): string
    {
        return $id . str_pad((string) strlen($value), 2, '0', STR_PAD_LEFT) . $value;
    }

    /** Os bancos esperam maiusculas sem acentos e com tamanho limitado. */
    private static function text(string $value, int $max): string
    {
        return substr(Str::upper(Str::ascii(trim($value))), 0, $max);
    }

    /** CRC16-CCITT (polinomio 0x1021, inicio 0xFFFF). */
    public static function crc16(string $data): string
    {
        $crc = 0xFFFF;
        foreach (str_split($data) as $char) {
            $crc ^= ord($char) << 8;
            for ($bit = 0; $bit < 8; $bit++) {
                $crc = ($crc & 0x8000) ? (($crc << 1) ^ 0x1021) : ($crc << 1);
                $crc &= 0xFFFF;
            }
        }

        return strtoupper(str_pad(dechex($crc), 4, '0', STR_PAD_LEFT));
    }
}
