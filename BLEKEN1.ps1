Clear-Host
Write-Host "=====================" -ForegroundColor White
Write-Host "🥊      BLEKEN 1       🥊" -ForegroundColor Red   # Centralizado
Write-Host "=====================" -ForegroundColor White
Write-Host "Pressione ENTER para começar..." -ForegroundColor Yellow
Read-Host   # Aguarda ENTER sem prompt
Clear-Host


# =========================
# VARIÁVEIS DO JOGO
# =========================
$vidaJogador = 80
$vidaInimigo = 100
$energiaJogador = 0
$energiaNecessaria = 50

# =========================
# FUNÇÕES
# =========================

# Barra de energia
function Barra-Energia {
    param($energia, $maxEnergia)
    $blocos = [math]::Floor(($energia / $maxEnergia) * 10)
    $barra = ("🔋" * $blocos) + ("▫️" * (10 - $blocos))
    return "$barra ($energia/$maxEnergia)"
}

# Mostrar bonecos e status
function Mostrar-Bonecos {
    param($vidaJogador, $vidaInimigo, $energiaJogador)
    Write-Host ""
    Write-Host ("Você (HP: $vidaJogador | Energia: " + (Barra-Energia $energiaJogador $energiaNecessaria) + ")     Inimigo (HP: $vidaInimigo)") -ForegroundColor White
    Write-Host "   O                               O" -ForegroundColor Green
    Write-Host "  /|\                             /|\\" -ForegroundColor Green
    Write-Host "  / \                             / \\" -ForegroundColor Green
    Write-Host ""
}

# Animação de ataque corpo a corpo
function Animar-Ataque {
    param($frames, $delay)
    foreach ($frame in $frames) {
        Clear-Host
        Write-Host $frame
        Start-Sleep -Milliseconds $delay
    }
}

# Animação de tiro
function Animar-TiroComArma {
    param($delay)
    for ($i = 0; $i -le 25; $i += 3) {
        Clear-Host
        Write-Host "   O                               O" -ForegroundColor Green
        Write-Host "  /|>""""""$(" " * $i)═╦════════>" -ForegroundColor Yellow
        Write-Host "  / \                             / \\" -ForegroundColor Green
        Start-Sleep -Milliseconds $delay
    }
}

# Fatal Blow final (boneco no chão e canhão mais à frente)
function Animar-FatalBlow {
    Clear-Host
    Write-Host "`n💥 FATAL BLOW! 💥" -ForegroundColor Red
    Start-Sleep -Milliseconds 500

    Write-Host "   O                            _______________________" -ForegroundColor Yellow
    Write-Host "  /|\           ___________/                  \____" -ForegroundColor Yellow
    Write-Host "  / \          /                                  /" -ForegroundColor Yellow
    Write-Host "               |__________________________________/" -ForegroundColor Yellow
    Write-Host "                       \________________" -ForegroundColor Yellow
    Write-Host "                        \              /" -ForegroundColor Yellow
    Write-Host "                         \____________/" -ForegroundColor Yellow
    Write-Host "                              ||" -ForegroundColor Yellow
    Write-Host "                              ||" -ForegroundColor Yellow
    Write-Host "                              ||" -ForegroundColor Yellow
    Write-Host "                              ||" -ForegroundColor Yellow

    Start-Sleep -Seconds 2
}

# =========================
# LOOP PRINCIPAL DO JOGO
# =========================
while ($vidaJogador -gt 0 -and $vidaInimigo -gt 0) {
    Clear-Host
    Mostrar-Bonecos $vidaJogador $vidaInimigo $energiaJogador

    Write-Host "1 - Ataque normal" -ForegroundColor Cyan
    Write-Host "2 - Ataque de tiro" -ForegroundColor Yellow
    Write-Host "3 - Fatal Blow" -ForegroundColor Red
    $acao = Read-Host "Escolha sua ação (1/2/3)"

    switch ($acao) {
        "1" {
            $frames = @(
                "   O                               O`n  /|\                             /|\`n  / \                             / \\",
                "    O                              O`n   /|\                            /|\`n   / \                            / \\",
                "     O                             O`n    /|\                           /|\`n    / \                           / \\",
                "    O                              O`n   /|\                            /|\`n   / \                            / \\",
                "   O                               O`n  /|\                             /|\`n  / \                             / \\"
            )
            Animar-Ataque $frames 100
            $dano = Get-Random -Minimum 5 -Maximum 15
            $vidaInimigo -= $dano
            if ($vidaInimigo -lt 0) { $vidaInimigo = 0 }
            $energiaJogador += 10
            if ($energiaJogador -gt $energiaNecessaria) { $energiaJogador = $energiaNecessaria }
            Write-Host "Você causou $dano de dano no inimigo! (+10 energia)" -ForegroundColor Cyan
            Start-Sleep -Seconds 1
        }
        "2" {
            Animar-TiroComArma 80
            $vidaInimigo -= 20
            if ($vidaInimigo -lt 0) { $vidaInimigo = 0 }
            Write-Host "Você causou 20 de dano no inimigo!" -ForegroundColor Yellow
            Start-Sleep -Seconds 1
        }
        "3" {
            if ($energiaJogador -ge $energiaNecessaria) {
                Animar-FatalBlow
                $vidaInimigo -= 50
                $energiaJogador = 0
            } else {
                Write-Host "⚠️ Energia insuficiente para Fatal Blow!" -ForegroundColor DarkYellow
                Start-Sleep -Seconds 1
            }
        }
        Default {
            Write-Host "Opção inválida!" -ForegroundColor DarkRed
            Start-Sleep -Seconds 1
        }
    }

    if ($vidaInimigo -le 0) { break }

    # Turno do inimigo
    $danoInimigo = Get-Random -Minimum 5 -Maximum 15
    $vidaJogador -= $danoInimigo
    if ($vidaJogador -lt 0) { $vidaJogador = 0 }
    Write-Host "⚠️  O inimigo causou $danoInimigo de dano em você!" -ForegroundColor Red
    Start-Sleep -Seconds 1
}

# =========================
# RESULTADO FINAL
# =========================
Clear-Host
if ($vidaInimigo -le 0) {
    Write-Host "🎉 Você venceu!" -ForegroundColor Green
} elseif ($vidaJogador -le 0) {
    Write-Host "💀 Você perdeu!" -ForegroundColor Red
}
