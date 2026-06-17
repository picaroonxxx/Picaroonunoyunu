<!DOCTYPE html>
<html lang="tr" class="scroll-smooth">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Picaroon Software | 3D Outbreak: Zombie Wars</title>
    
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@400;600;800&display=swap" rel="stylesheet">
    <script src="https://cdn.jsdelivr.net/npm/@tailwindcss/browser@4"></script>
    
    <script src="https://cdnjs.cloudflare.com/ajax/libs/three.js/r128/three.min.js"></script>

    <style>
        body { font-family: 'Plus Jakarta Sans', sans-serif; }
        #game-canvas { width: 100%; height: 500px; display: block; border-radius: 1rem; }
    </style>
</head>
<body class="bg-gray-950 text-gray-100 antialiased">

    <nav class="bg-gray-950/80 backdrop-blur-lg fixed w-full z-50 top-0 border-b border-gray-800/60">
        <div class="max-w-6xl mx-auto px-6 py-4 flex justify-between items-center">
            <a href="#" class="text-2xl font-extrabold tracking-wider text-transparent bg-clip-text bg-gradient-to-r from-red-500 to-indigo-400">PICAROON GAME STUDIO</a>
            <a href="https://wa.me/905432556547" target="_blank" class="bg-green-600 hover:bg-green-500 text-white font-semibold px-4 py-2 rounded-xl text-xs md:text-sm flex items-center gap-2 transition-all">
                💬 WhatsApp İletişim
            </a>
        </div>
    </nav>

    <header class="pt-32 pb-12 text-center px-6 max-w-3xl mx-auto">
        <span class="px-3 py-1 text-xs font-semibold tracking-wider text-red-400 uppercase bg-red-500/10 rounded-full border border-red-500/20 mb-4 inline-block">
            Picaroon Gururla Sunar
        </span>
        <h1 class="text-4xl md:text-6xl font-extrabold text-white mb-4">
            ZOMBIE WARS <span class="text-transparent bg-clip-text bg-gradient-to-r from-red-500 to-orange-500">3D</span>
        </h1>
        <p class="text-gray-400 text-sm md:text-base">
            Arkadaşlarınla birlikte istilaya karşı savaş! Toplam <strong>30 Seviye</strong>, her seviyede açılan yeni ölümcül silahlar ve özel yetenekler. Hemen aşağıdan tarayıcı üzerinden oyna!
        </p>
    </header>

    <main class="max-w-4xl mx-auto px-6 pb-24">
        <div class="bg-gray-900 p-4 rounded-2xl border border-gray-800 shadow-2xl relative overflow-hidden">
            
            <div class="absolute top-8 left-8 z-10 bg-black/70 backdrop-blur-md px-4 py-2 rounded-xl border border-gray-800 text-xs md:text-sm space-y-1">
                <div>🎯 <span class="text-gray-400">Seviye:</span> <span id="ui-level" class="font-bold text-red-400">1 / 30</span></div>
                <div>🔫 <span class="text-gray-400">Silah:</span> <span id="ui-weapon" class="font-bold text-indigo-400">Başlangıç Tabancası</span></div>
                <div>💀 <span class="text-gray-400">Skor:</span> <span id="ui-score" class="font-bold text-green-400">0</span></div>
            </div>

            <div class="absolute bottom-8 right-8 z-10 flex gap-2">
                <button onclick="shoot()" class="bg-red-600 active:bg-red-800 text-white font-extrabold px-6 py-4 rounded-2xl shadow-lg shadow-red-600/30 cursor-pointer touch-none">
                    💥 ATEŞ ET
                </button>
            </div>

            

