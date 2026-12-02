Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796196747;
	b=ZBhOtsryl/6iVYg7Cxr+gRJb+TBsSpoqAuDNLQ6L2aRkd1qzUof1a3dEkly++mIRyvj7
	 6+VFPiTrDPgjQcF+w0zguZuuNMA3CKHjqv1hgRYqWMjZwilQS26tZ6H/BdRTYelcaYL2q
	 +Mmvew5D3w5iNt4FYGRyZL6WtLkYG84nZk30SFjbEjV7I8ty/jYTZQoqWhTRvnd4affvP
	 +3cKm0Izn2KofyCXS5Gk3cdg/SDBzNRHyhOylbpuYRusYfiXu1hT3++HI9zkUnoeXnV1R
	 lGRu5dqtqxH/Oya/HTX8ESuVcIdUBIhJp3IzavGYOremhsJRrOe2ohRAIVI0FzwoyLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796196747;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/GM/4TFxy02urJ2Xjd6am6QVUSI6LeeUKzuxqWyuuJE=;
	b=eXRzz12pMzL1lytxydtKeT1rpx+OqctdnjMRSZAi4Jdg5xi7Z77a34M0zWTgyrX2NjAd
	 62NQ5ZTEYy4BRpI23yHQqJL+fcS8HFuIIbUM/P8ZVNM2aTmw36xjfC5qu9IoCr7ThO75J
	 w0jzckSa0TEuR0il5AbW4eOccLEqVqDNP28WC0BV7ZnQeJ7yVsnZVbYXaoGpLDGd/n92/
	 mSX3GkOTQ3AOOZSjUhv4deVqxt5q5xQWl8BVZDDLAETCrKnq50voLOOuCzh9y6/MwR3zC
	 mDTtiV6d5zwOg8L48zPFK//qYLMPsuD9rSzsJjvwf14VVWhSFcdXXMUS/ziEphKaBHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Imj84kxS;
	arc=none smtp.remote-ip=209.85.210.181
Received: from mail-pf1-f181.google.com (mail-pf1-f181.google.com [209.85.210.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEE93606A32E
	for <linux-kselftest@vger.kernel.org>; Wed,  2 Dec 2026 07:32:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EEE93606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Imj84kxS
Received: by mail-pf1-f181.google.com with SMTP id d2e1a72fcca58-8b58d6f67a5so6361109b3a.2
        for <linux-kselftest@vger.kernel.org>; Tue, 01 Dec 2026 23:32:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796196746; x=1796801546; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/GM/4TFxy02urJ2Xjd6am6QVUSI6LeeUKzuxqWyuuJE=;
        b=Imj84kxSLu+/uXPLysLQHENGA8aNPO9aWutQMAPeZg1GMLWeAgI0GnsDLUulL5cSzR
         0L7rAVwmCupTQce0110Bq91iR9pmue+sA61+fMQAz6Ld6Sgav/gMeh1x3W2VwlETouZ4
         Z4ws76RoLy6HCuFzBgc07GYwaElnJQMqTA2lrpqcPlMwXA0fL/HcfRaXzJMH+Mcg0iX7
         8NjsjY88182X3amWO/Ro3sCAt5mAEyhkr0zGwD1o9HgrgSQELuFmXsJviOtjfIMsagdz
         QDj4aTEy6QUFXGpRAAkNs3JBVgyJEZoVcbTlX1Xxf1Go3NwANyDHXIrvdP5Ce6GrQ0T7
         5KcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796196746; x=1796801546;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/GM/4TFxy02urJ2Xjd6am6QVUSI6LeeUKzuxqWyuuJE=;
        b=oHgQMtoohcrDWvg1h3Of3+47W/K0StMvXfJ1lew1skMlhqw2QAWZejgE6mm4wZo5z0
         pggl/JneEcs+IpUZzMzz5+ROtYTag0YCNfB43f0PfzprcqpSDBX5TTI9uRVhNZv2EHlT
         8XP2vFEt7zsmYjxoWD/8ZB+sRd8ihivXDc4ek95ZiyJ7PqA8ork94wxriLBWFURvVuh5
         gtXuO/nT+sSg/2REOiJOZ2/vuBRDF+O30bWP+p4wZfvvYvKDlje/ZyQxtH8aKGeQ0qNO
         +H6UWk6PaOJc83s4r4pNPeZb6sa7LZxJw87HCB9XRUmCsOTW5xY6Feaf+YvZWf/c7J2f
         Jbhw==
X-Forwarded-Encrypted: i=1; AL+hErEgI0KwMDpa4h8ItWISQBddyeeB+kIDsiybqY1eU8GpGu3u/GNiMhsjDJN3I3HGiKAlpUaX6d4UO2pAEdb159c=@vger.kernel.org
X-Gm-Message-State: APuU4Z/LcYkIOK1LpbcVhOQk356owUcIeU1JrMRtY+ePp485nfbGpKvn
	sWdkPhHDJfkIcGadXo0TXOZ/EiWaKLqxa9jhPpFZODUFFJrNJDq42qAP
X-Gm-Gg: AZFdTZe5f26nCsQVG6/8JuQqZB0WuezsXAMjZqwSbTc9kkrPCCht7fd+971I8/laVTm
	l5XtDs+kFiNdGlNl7vCW9JhUbVCuHOlyIvHQIhWr7Ot3bW5SPRNadkPVGqrDz1IGs7lCw9J2PQs
	y3HAs2BNntysXbCBNMQ61dLwXdXXFlHu272zygKMVHu+OyeJaplIp/h0uOsknfGXTLg5LJxel8p
	nc5r2KQFPH5psVaKQSRrRlF4/zb92zhRQ2CcloZWRAurbiKHR1x7ghuCyZwlOtH5A9yd9p12kU3
	eVO499YEVyubfPetCDPN8vNWUVUzp64pPutAINwRT8vYLychlTXULCoyDOOwiA3TEF7W2ekpYCi
	T0iwCSFxr49unabl/z2m5HOs+srQiLM5whVcvJzsNo3Npe2vg+BuOOcHNqWhRk0uKRKEFejbJms
	pFPYsJqoKBSOa4ubrrsfMo1/xtDAr7XJQPLNuBfc2LC+7Y4GMwPAQ1/kVv46bsg2FyJBmyu+Tvh
	Od/Pzv20gc2AeKkxV8HfDhWrqGcpLSmMd55cIyCT7zB9ubkEn8xDTw2Srq6SRBMOyxjd6xJqgbB
	utttC2sWDyYfMItIHqguMcECjV7cyFYnVN65lQU+x9N6iGM3dUtC4pjJDOGBoqZA777Bx1d6ZJh
	wx7p5SUlAikusmG+XzLhfZXM/NyXbm9njV88I0jx2
X-Received: by 2002:a05:6a00:3c88:b0:8c7:c13f:9ad8 with SMTP id d2e1a72fcca58-8c87c85ef62mr35621994b3a.30.1796196745804;
        Tue, 01 Dec 2026 23:32:25 -0800 (PST)
Received: from nugod-NUC15CRHU5.tail9f095a.ts.net ([218.237.104.87])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87392d408sm21170107b3a.44.2026.12.01.23.32.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 23:32:25 -0800 (PST)
From: HyeongJun An <sammiee5311@gmail.com>
To: Takashi Iwai <tiwai@suse.com>
Cc: Jaroslav Kysela <perex@perex.cz>,
	Mark Brown <broonie@kernel.org>,
	Shuah Khan <shuah@kernel.org>,
	linux-sound@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	HyeongJun An <sammiee5311@gmail.com>
Subject: [PATCH 0/4] ALSA: seq: ump: Fix a program change and test more conversions
Date: Wed,  2 Dec 2026 16:32:11 +0900
Message-ID: <20261202073215.2588603-1-sammiee5311@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

While adding tests for the sequencer UMP conversion of program changes,
SysEx and system messages, I found that a MIDI 2.0 program change with
a bank reaches a UMP MIDI 1.0 client with the bank LSB still in its
reserved byte. Patch 1 fixes it.

Patches 2-4 extend seq-ump-test. The tests cover conversions that
earlier commits fixed, and reverting any of the commits they name makes
at least one of them fail. ump_midi2_to_midi1_program in patch 2 also
needs patch 1. All 38 tests pass on sound/for-next with patch 1, run
under QEMU.

Prepared with Claude Code (Claude Opus 5.5).

HyeongJun An (4):
  ALSA: seq: ump: Don't leave the bank LSB in a MIDI 1.0 program change
  selftests/alsa: Test the sequencer UMP bank and program change
    conversion
  selftests/alsa: Test the sequencer UMP SysEx conversion
  selftests/alsa: Test the sequencer UMP system message conversion

 sound/core/seq/seq_ump_convert.c            |   1 +
 tools/testing/selftests/alsa/seq-ump-test.c | 159 +++++++++++++++++++-
 2 files changed, 158 insertions(+), 2 deletions(-)

-- 
2.43.0

